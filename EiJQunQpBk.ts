import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Add other properties as needed for your data model
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://api.example.com'; // Replace with your actual API base URL

  constructor(private http: HttpClient) { }

  // GET request
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(`${this.baseUrl}/data`);
  }

  // GET request with ID
  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.baseUrl}/data/${id}`);
  }

  // POST request
  postData(item: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataItem>(`${this.baseUrl}/data`, item, { headers });
  }

  // PUT request
  updateData(id: number, item: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataItem>(`${this.baseUrl}/data/${id}`, item, { headers });
  }

  // DELETE request
  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.baseUrl}/data/${id}`);
  }
}