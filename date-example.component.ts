import { Component } from '@angular/core';
import { DateFormatterPipe } from './date-formatter.pipe';

@Component({
  selector: 'app-date-example',
  template: `
    <div>
      <h3>日期格式化管道示例</h3>
      <p>当前日期 (YYYY-MM-DD): {{ currentDate | dateFormatter }}</p>
      <p>当前日期 (DD/MM/YYYY): {{ currentDate | dateFormatter:'DD/MM/YYYY' }}</p>
      <p>当前日期 (MM-DD-YYYY HH:mm): {{ currentDate | dateFormatter:'MM-DD-YYYY HH:mm' }}</p>
      <p>当前日期 (YYYY年MM月DD日): {{ currentDate | dateFormatter:'YYYY年MM月DD日' }}</p>
      <p>时间 (HH:mm:ss): {{ currentDate | dateFormatter:'HH:mm:ss' }}</p>
    </div>
  `,
  standalone: true,
  imports: [DateFormatterPipe]
})
export class DateExampleComponent {
  currentDate: Date = new Date();
}