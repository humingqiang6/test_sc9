import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Define a generic interface for API responses
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class AngularHttpService {
  private baseUrl: string = ''; // You can set your base URL here

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  getData<T = ApiResponse>(url: string): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}${url}`);
  }

  /**
   * POST request
   */
  postData<T = ApiResponse>(url: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(`${this.baseUrl}${url}`, data, { headers });
  }

  /**
   * PUT request
   */
  putData<T = ApiResponse>(url: string, data: any): Observable<T> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.put<T>(`${this.baseUrl}${url}`, data, { headers });
  }

  /**
   * DELETE request
   */
  deleteData<T = ApiResponse>(url: string): Observable<T> {
    return this.http.delete<T>(`${this.baseUrl}${url}`);
  }

  /**
   * GET request with custom headers
   */
  getDataWithHeaders<T = ApiResponse>(url: string, headers: HttpHeaders): Observable<T> {
    return this.http.get<T>(`${this.baseUrl}${url}`, { headers });
  }
}