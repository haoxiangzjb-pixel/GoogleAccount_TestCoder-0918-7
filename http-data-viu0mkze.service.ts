import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, lastValueFrom } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  value: number;
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class HttpDataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) {}

  /**
   * Получение данных через HTTP GET запрос
   */
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl);
  }

  /**
   * Асинхронное получение данных и сохранение в файл
   * @param filename Имя файла для сохранения данных
   */
  async getDataAndSave(filename: string): Promise<void> {
    try {
      const data = await lastValueFrom(this.getData());
      
      // Формируем содержимое для сохранения
      const content = JSON.stringify(data, null, 2);
      
      // Создаем Blob и сохраняем файл
      const blob = new Blob([content], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      
      const link = document.createElement('a');
      link.href = url;
      link.download = filename;
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
      URL.revokeObjectURL(url);
      
      console.log(`Данные успешно сохранены в файл: ${filename}`);
    } catch (error) {
      console.error('Ошибка при получении или сохранении данных:', error);
      throw error;
    }
  }

  /**
   * Получение конкретного элемента по ID
   */
  getItem(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.apiUrl}/${id}`);
  }

  /**
   * Создание нового элемента (POST)
   */
  createItem(item: DataItem): Observable<DataItem> {
    return this.http.post<DataItem>(this.apiUrl, item);
  }

  /**
   * Обновление элемента (PUT)
   */
  updateItem(id: number, item: DataItem): Observable<DataItem> {
    return this.http.put<DataItem>(`${this.apiUrl}/${id}`, item);
  }

  /**
   * Удаление элемента (DELETE)
   */
  deleteItem(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`);
  }
}
