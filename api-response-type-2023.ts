/**
 * Tipo TypeScript para una respuesta de API estándar
 */
type ApiResponse<T = any> = {
  // Código de estado HTTP
  status: number;
  
  // Mensaje descriptivo
  message: string;
  
  // Datos de la respuesta (puede ser cualquier tipo o nulo)
  data?: T | null;
  
  // Indica si la solicitud fue exitosa
  success: boolean;
  
  // Errores adicionales si los hay
  errors?: Array<{
    field?: string;
    message: string;
  }>;
  
  // Metadatos adicionales opcionales
  metadata?: {
    timestamp: Date;
    requestId?: string;
    pagination?: {
      page: number;
      limit: number;
      total: number;
    };
  };
};

// Ejemplo de uso:
// type User = { id: number; name: string; email: string; };
// type GetUserResponse = ApiResponse<User>;
// type GetUsersResponse = ApiResponse<User[]>;

export type { ApiResponse };