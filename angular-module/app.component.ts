import { Component } from '@angular/core';
import { DataItem } from './data.service';

@Component({
  selector: 'app-root',
  template: `
    <div class="app">
      <h1>Angular Module Example</h1>
      <app-data-list></app-data-list>
      <div style="margin-top: 20px;">
        <h3>Selected Item Details:</h3>
        <app-data-detail [item]="selectedItem"></app-data-detail>
      </div>
    </div>
  `,
  styles: [`
    .app {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
  `]
})
export class AppComponent {
  title = 'angular-module-example';
  selectedItem: DataItem | undefined;
}