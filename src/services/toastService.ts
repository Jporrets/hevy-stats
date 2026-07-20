import { useToast } from 'primevue/usetoast';

export default function useAppToast() {
  const toast = useToast();

  function showCustomToast(label: string, detail = '', severity = 'success') {
    toast.add({
      severity: severity,
      summary: label,
      detail: detail,
      life: 3000
    });
  }

  return {
    showCustomToast
  };
}
