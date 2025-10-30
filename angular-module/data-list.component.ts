import { Component, OnInit } from '@angular/core';
import { DataService, DataItem } from './data.service';

@Component({
  selector: 'app-data-list',
  template: `
    <div class="data-list">
      <h2>Data List</h2>
      <ul>
        <li *ngFor="let item of items">
          <strong>{{ item.name }}</strong> - {{ item.description }}
        </li>
      </ul>
      <button (click)="addItem()">Add New Item</button>
    </div>
  `,
  styles: [`
    .data-list {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    ul {
      list-style-type: none;
      padding: 0;
    }
    li {
      padding: 10px;
      border-bottom: 1px solid #eee;
    }
    button {
      padding: 10px 15px;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class DataListComponent implements OnInit {
  items: DataItem[] = [];

  constructor(private dataService: DataService) { }

  ngOnInit(): void {
    this.dataService.getData().subscribe(data => {
      this.items = data;
    });
  }

  addItem(): void {
    const newItem = {
      id: this.items.length + 1,
      name: `New Item ${this.items.length + 1}`,
      description: `Description for new item ${this.items.length + 1}`
    };
    this.dataService.addItem(newItem);
    this.items.push(newItem);
  }
}