import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: DataItem[] = [
    { id: 1, name: 'Item 1', description: 'Description for item 1' },
    { id: 2, name: 'Item 2', description: 'Description for item 2' },
    { id: 3, name: 'Item 3', description: 'Description for item 3' }
  ];

  constructor() { }

  getData(): Observable<DataItem[]> {
    return of(this.data);
  }

  getDataById(id: number): Observable<DataItem | undefined> {
    const item = this.data.find(item => item.id === id);
    return of(item);
  }

  addItem(item: DataItem): void {
    this.data.push(item);
  }
}