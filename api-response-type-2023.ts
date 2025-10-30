// Definición del tipo para una respuesta de API
type ApiResponse<T> = {
  data: T;
  status: number;
  message: string;
  timestamp: string;
  error?: {
    code: string;
    details: string;
  };
};

export default ApiResponse;