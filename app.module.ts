import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { DateFormatterPipe } from './date-formatter.pipe';
import { DateExampleComponent } from './date-example.component';

@NgModule({
  declarations: [
    // 在旧版本的Angular中，管道需要在declarations数组中声明
    DateFormatterPipe
  ],
  imports: [
    BrowserModule,
  ],
  providers: [],
  bootstrap: []
})
export class AppModule { }