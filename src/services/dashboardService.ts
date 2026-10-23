import { genericDataForPeriod } from '../repositories/genericDataRepository';
import { workoutIntervalStats, routineHourlyDensity } from '../repositories/workoutAnalysisRepository';
import { prsUntil, volumeLoadTimePeriod } from '../repositories/strenghtAnalysisRepository';
import { retrieveRawExercises } from '../repositories/retrieves';
import getDb from '../database/db';
import { equipmentExerciseStats, equipmentTrainingStats } from '../repositories/equipmentAnalysisRepository';

export async function getDashboardStats(period: 'month' | '3m' | '6m' | '1y') {
    const now = new Date();
    const endDateObj = new Date(now);
    const startDateObj = new Date(now);

    const prevEndDateObj = new Date(now);
    const prevStartDateObj = new Date(now);

    switch (period) {
        case 'month': {
            // Current calendar month from the 1st to now
            startDateObj.setDate(1);
            startDateObj.setHours(0, 0, 0, 0);

            // Previous: the entire previous calendar month
            prevEndDateObj.setDate(1);
            prevEndDateObj.setHours(0, 0, 0, 0);  // = start of current month (exclusive end)
            prevStartDateObj.setDate(1);
            prevStartDateObj.setMonth(prevStartDateObj.getMonth() - 1);
            prevStartDateObj.setHours(0, 0, 0, 0);
            break;
        }
        case '3m': {
            // Current month + previous 2 full calendar months (start from 1st, N-2 months back)
            startDateObj.setDate(1);
            startDateObj.setMonth(startDateObj.getMonth() - 2);
            startDateObj.setHours(0, 0, 0, 0);

            // Previous: 3 calendar months immediately before
            prevEndDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setMonth(prevStartDateObj.getMonth() - 3);
            break;
        }
        case '6m': {
            // Current month + previous 5 full calendar months
            startDateObj.setDate(1);
            startDateObj.setMonth(startDateObj.getMonth() - 5);
            startDateObj.setHours(0, 0, 0, 0);

            // Previous: 6 calendar months immediately before
            prevEndDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setMonth(prevStartDateObj.getMonth() - 6);
            break;
        }
        case '1y': {
            // Current month + previous 11 full calendar months
            startDateObj.setDate(1);
            startDateObj.setMonth(startDateObj.getMonth() - 11);
            startDateObj.setHours(0, 0, 0, 0);

            // Previous: 12 calendar months immediately before
            prevEndDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setTime(startDateObj.getTime());
            prevStartDateObj.setFullYear(prevStartDateObj.getFullYear() - 1);
            break;
        }
    }

    const startDate = startDateObj.toISOString().slice(0, 19).replace('T', ' ');
    const endDate = endDateObj.toISOString().slice(0, 19).replace('T', ' ');
    const prevStartDate = prevStartDateObj.toISOString().slice(0, 19).replace('T', ' ');
    const prevEndDate = prevEndDateObj.toISOString().slice(0, 19).replace('T', ' ');

    let genericData!: Awaited<ReturnType<typeof genericDataForPeriod>>;
    let intervalStats!: Awaited<ReturnType<typeof workoutIntervalStats>>;
    let prevGenericData!: Awaited<ReturnType<typeof genericDataForPeriod>>;
    let heatmapData!: Awaited<ReturnType<typeof routineHourlyDensity>>;
    let equipmentStats!: Awaited<ReturnType<typeof equipmentTrainingStats>>;

    for (const index of [0, 1, 2, 3]) {
        switch (index) {
            case 0:
                genericData = await genericDataForPeriod(startDate, endDate);
                break;
            case 1:
                intervalStats = await workoutIntervalStats(startDate, endDate);
                break;
            case 2:
                prevGenericData = await genericDataForPeriod(prevStartDate, prevEndDate);
                break;
            case 3:
                heatmapData = await routineHourlyDensity(undefined, startDate, endDate);
                break;
        }
    }

    equipmentStats = await equipmentTrainingStats(startDate, endDate);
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
        // filter prs achieved within the period
        const periodPrs = prs.filter(pr => new Date(pr.achieved_at) >= startDateObj);

        recentPRs = periodPrs.slice(0, 5).map(pr => {
            const ex = allExercises.find((e: any) => e.id === pr.exercise_id);
            const exName = ex?.currentAlias?.trim() || ex?.name || 'Sconosciuto';
            return {
                exercise: exName,
                exerciseType: ex?.exerciseType,
                type: pr.pr_type,
                value: pr.pr_type === 'weight' ? `${pr.pr_value} kg` : (pr.pr_type === 'volume' ? `${pr.pr_value} kg` : `${pr.pr_value} reps`),
                date: new Date(pr.achieved_at).toLocaleDateString('it-IT', { day: 'numeric', month: 'short' })
            };
        });
    }

    // Trend chart: daily buckets for 'month', monthly buckets for multi-month periods
    const trendData = [];
    if (period === 'month') {
        // Daily from 1st of month to today
        let currentStart = startDateObj.getTime();
        const endTime = endDateObj.getTime();
        while (currentStart < endTime) {
            const currentEnd = Math.min(currentStart + 24 * 60 * 60 * 1000, endTime);
            const bucketStartStr = new Date(currentStart).toISOString().slice(0, 19).replace('T', ' ');
            const bucketEndStr = new Date(currentEnd).toISOString().slice(0, 19).replace('T', ' ');
            const vol = await volumeLoadTimePeriod(bucketStartStr, bucketEndStr, true);
            const label = new Date(currentStart).toLocaleDateString('it-IT', { day: 'numeric', month: 'short' });
            trendData.push({ label, value: vol });
            currentStart = currentEnd;
        }
    } else {
        // Monthly buckets — iterate calendar months from startDateObj to endDateObj
        const iterDate = new Date(startDateObj);
        while (iterDate < endDateObj) {
            const bucketStart = new Date(iterDate);
            iterDate.setMonth(iterDate.getMonth() + 1);
            // For the last bucket, cap at endDateObj (current partial month)
            const bucketEnd = iterDate > endDateObj ? new Date(endDateObj) : new Date(iterDate);

            const bucketStartStr = bucketStart.toISOString().slice(0, 19).replace('T', ' ');
            const bucketEndStr = bucketEnd.toISOString().slice(0, 19).replace('T', ' ');
            const vol = await volumeLoadTimePeriod(bucketStartStr, bucketEndStr, true);

            const monthLabel = bucketStart.toLocaleDateString('it-IT', { month: 'long' });
            const capitalizedMonth = monthLabel.charAt(0).toUpperCase() + monthLabel.slice(1);
            const label = `${capitalizedMonth} '${bucketStart.toLocaleDateString('it-IT', { year: '2-digit' })}`;
            trendData.push({ label, value: vol });
        }
    }

    // Compute trends
    const calculateTrend = (current: number, previous: number) => {
        if (previous === 0) return current > 0 ? '+100%' : '0%';
        const diff = current - previous;
        const perc = (diff / previous) * 100;
        return `${perc > 0 ? '+' : ''}${perc.toFixed(1)}%`;
    };

    const prevVolume = prevGenericData?.total_volume_load || 0;
    const currentVolume = genericData?.total_volume_load || 0;
    const prevAvgRpe = prevGenericData?.average_rpe || 0;
    const currentAvgRpe = genericData?.average_rpe || 0;

    const volumeTrend = calculateTrend(currentVolume, prevVolume);
    const workoutsTrend = totalWorkouts - prevTotalWorkouts;
    const rpeTrend = (currentAvgRpe - prevAvgRpe).toFixed(1);

    return {
        totalVolumeLoad: currentVolume,
        totalWorkouts,
        avgDurationSeconds: totalWorkouts > 0 ? (genericData?.total_training_seconds || 0) / totalWorkouts : 0,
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
            rpe: Number(rpeTrend) > 0 ? `+${rpeTrend}` : rpeTrend
        }
    };
}
