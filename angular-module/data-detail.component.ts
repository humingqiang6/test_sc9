import { Component, Input } from '@angular/core';
import { DataItem } from './data.service';

@Component({
  selector: 'app-data-detail',
  template: `
    <div class="data-detail" *ngIf="item">
      <h3>{{ item.name }}</h3>
      <p>{{ item.description }}</p>
      <p><small>ID: {{ item.id }}</small></p>
    </div>
    <div *ngIf="!item" class="no-item">
      No item selected
    </div>
  `,
  styles: [`
    .data-detail {
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 4px;
      background-color: #f9f9f9;
      font-family: Arial, sans-serif;
    }
    .no-item {
      padding: 20px;
      color: #999;
      font-style: italic;
    }
  `]
})
export class DataDetailComponent {
  @Input() item: DataItem | undefined;
}