import { genericDataForPeriod } from '../repositories/genericDataRepository';
import { workoutIntervalStats, routineHourlyDensity } from '../repositories/workoutAnalysisRepository';
import { prsUntil, volumeLoadTimePeriod } from '../repositories/strenghtAnalysisRepository';
import { retrieveRawExercises } from '../repositories/retrieves';
import getDb from '../database/db';
import { equipmentExerciseStats, equipmentTrainingStats } from '../repositories/equipmentAnalysisRepository';
import { toSqlDateTime } from '../utils/formatters';

export async function getDashboardStats(startDateObj: Date, endDateExclusiveObj: Date) {
    const startDate = toSqlDateTime(startDateObj);
    const endDate = toSqlDateTime(endDateExclusiveObj);

    // Calculate previous period for comparison
    // If it spans whole calendar month(s), shift by that exact number of calendar months.
    // Otherwise, shift by the exact millisecond duration.
    let prevStartDateObj: Date;
    let prevEndDateObj: Date;

    const isCalendarMonthStart = startDateObj.getDate() === 1 && startDateObj.getHours() === 0 && startDateObj.getMinutes() === 0;
    const isCalendarMonthEnd = endDateExclusiveObj.getDate() === 1 && endDateExclusiveObj.getHours() === 0 && endDateExclusiveObj.getMinutes() === 0;
    const monthsDiff = (endDateExclusiveObj.getFullYear() - startDateObj.getFullYear()) * 12 + (endDateExclusiveObj.getMonth() - startDateObj.getMonth());

    if (isCalendarMonthStart && isCalendarMonthEnd && monthsDiff > 0) {
        prevStartDateObj = new Date(startDateObj.getFullYear(), startDateObj.getMonth() - monthsDiff, 1, 0, 0, 0, 0);
        prevEndDateObj = new Date(startDateObj.getFullYear(), startDateObj.getMonth(), 1, 0, 0, 0, 0);
    } else {
        const durationMs = endDateExclusiveObj.getTime() - startDateObj.getTime();
        prevEndDateObj = new Date(startDateObj.getTime());
        prevStartDateObj = new Date(startDateObj.getTime() - durationMs);
    }

    const prevStartDate = toSqlDateTime(prevStartDateObj);
    const prevEndDate = toSqlDateTime(prevEndDateObj);

    // Sequential DB queries (do not use Promise.all per AGENTS.md)
    const genericData = await genericDataForPeriod(startDate, endDate);
    const intervalStats = await workoutIntervalStats(startDate, endDate);
    const prevGenericData = await genericDataForPeriod(prevStartDate, prevEndDate);
    const heatmapData = await routineHourlyDensity(undefined, startDate, endDate);

    const equipmentStats = await equipmentTrainingStats(startDate, endDate);
    const equipmentStatsWithExercises = [];
    for (const equipmentStat of equipmentStats) {
        equipmentStatsWithExercises.push({
            ...equipmentStat,
            exercises: await equipmentExerciseStats(startDate, endDate, equipmentStat.equipment),
        });
    }

    const db = await getDb();
    const workoutCountRes = await db.select(
        `SELECT COUNT(id) as count FROM workouts WHERE start_time >= $1 AND start_time < $2`,
        [startDate, endDate]
    );
    const prevWorkoutCountRes = await db.select(
        `SELECT COUNT(id) as count FROM workouts WHERE start_time >= $1 AND start_time < $2`,
        [prevStartDate, prevEndDate]
    );
    const totalWorkouts = Number((workoutCountRes as any)[0]?.count || 0);
    const prevTotalWorkouts = Number((prevWorkoutCountRes as any)[0]?.count || 0);

    const allExercises = await retrieveRawExercises();
    const allExerciseIds = allExercises.map((e: any) => e.id);
    let recentPRs: any[] = [];
    if (allExerciseIds.length > 0) {
        const prs = await prsUntil(allExerciseIds, endDate);
        prs.sort((a, b) => new Date(b.achieved_at).getTime() - new Date(a.achieved_at).getTime());
        // Filter PRs achieved within the period
        const periodPrs = prs.filter(pr => pr.achieved_at >= startDate && pr.achieved_at < endDate);

        recentPRs = periodPrs.slice(0, 5).map(pr => {
            const ex = allExercises.find((e: any) => e.id === pr.exercise_id);
            const exName = ex?.currentAlias?.trim() || ex?.name || 'Sconosciuto';
            return {
                exercise: exName,
                exerciseType: ex?.exerciseType,
                type: pr.pr_type,
                value: pr.pr_type === 'weight' ? `${pr.pr_value} kg` : (pr.pr_type === 'volume' ? `${pr.pr_value} kg` : `${pr.pr_value} reps`),
                date: new Date(pr.achieved_at.replace(' ', 'T')).toLocaleDateString('it-IT', { day: 'numeric', month: 'short' })
            };
        });
    }

    // Trend chart: always the last 12 months of available data
    // Find the latest workout date to anchor the 12-month window
    const latestWorkoutRes = await db.select(
        `SELECT MAX(start_time) as latest_time FROM workouts WHERE start_time IS NOT NULL`
    );
    const latestTime = (latestWorkoutRes as any)[0]?.latest_time;

    const now = new Date();
    const trendData: { label: string; value: number; inProgress: boolean }[] = [];
    if (latestTime) {
        const latestDate = new Date(latestTime.replace(' ', 'T'));
        const endYear = latestDate.getFullYear();
        const endMonth = latestDate.getMonth() + 1; // 1-12

        // Loop sequentially through each of the 12 months (oldest to newest)
        for (let i = 11; i >= 0; i--) {
            const mStart = new Date(endYear, endMonth - 1 - i, 1, 0, 0, 0, 0);
            const mEnd = new Date(endYear, endMonth - i, 1, 0, 0, 0, 0);

            const mStartSql = toSqlDateTime(mStart);
            const mEndSql = toSqlDateTime(mEnd);

            const volume = await volumeLoadTimePeriod(mStartSql, mEndSql, true);

            const monthLabel = mStart.toLocaleDateString('it-IT', { month: 'short' });
            const capitalizedMonth = monthLabel.charAt(0).toUpperCase() + monthLabel.slice(1);
            const yearSuffix = `'${mStart.toLocaleDateString('it-IT', { year: '2-digit' })}`;

            trendData.push({
                label: `${capitalizedMonth} ${yearSuffix}`,
                value: volume,
                inProgress: mEnd > now,
            });
        }
    }

    // Compute trends
    const calculateTrend = (current: number, previous: number) => {
        if (previous === 0) return current > 0 ? '+100%' : '0%';
        const diff = current - previous;
        const perc = (diff / previous) * 100;
        if (Math.abs(perc) < 0.05) return '0%';
        return `${perc > 0 ? '+' : ''}${perc.toFixed(1)}%`;
    };

    const prevVolume = prevGenericData?.total_volume_load || 0;
    const currentVolume = genericData?.total_volume_load || 0;
    const prevAvgRpe = prevGenericData?.average_rpe || 0;
    const currentAvgRpe = genericData?.average_rpe || 0;

    const currentAvgDuration = totalWorkouts > 0 ? (genericData?.total_training_seconds || 0) / totalWorkouts : 0;
    const prevAvgDuration = prevTotalWorkouts > 0 ? (prevGenericData?.total_training_seconds || 0) / prevTotalWorkouts : 0;

    const volumeTrend = calculateTrend(currentVolume, prevVolume);
    const workoutsTrend = totalWorkouts - prevTotalWorkouts;
    const durationTrend = calculateTrend(currentAvgDuration, prevAvgDuration);
    const rpeDiff = currentAvgRpe - prevAvgRpe;
    const rpeTrend = Math.abs(rpeDiff) < 0.05 ? '0.0' : rpeDiff.toFixed(1);

    return {
        totalVolumeLoad: currentVolume,
        totalWorkouts,
        avgDurationSeconds: currentAvgDuration,
        averageRpe: currentAvgRpe,
        totalSets: genericData?.total_sets || 0,
        avgSetsPerExercise: genericData?.average_sets_per_exercise || 0,
        avgDaysBetween: intervalStats?.average_days_between_workouts || 0,
        recentPRs,
        trendData,
        heatmapData,
        equipmentStats: equipmentStatsWithExercises,
        trends: {
            volume: volumeTrend,
            workouts: workoutsTrend > 0 ? `+${workoutsTrend}` : `${workoutsTrend}`,
            duration: durationTrend,
            rpe: Number(rpeTrend) > 0 ? `+${rpeTrend}` : rpeTrend
        }
    };
}
