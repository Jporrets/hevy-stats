import { useToast } from 'primevue/usetoast';

export type ToastSeverity = 'success' | 'info' | 'warn' | 'error' | 'secondary' | 'contrast';

export default function useAppToast() {
  const toast = useToast();

  function showCustomToast(label: string, detail = '', severity: ToastSeverity = 'success') {
    toast.add({
      severity,
      summary: label,
      detail,
      life: 3000
    });
  }

  return {
    showCustomToast
  };
}
