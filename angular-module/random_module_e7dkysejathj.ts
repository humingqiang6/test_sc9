import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

import { DataService } from './data.service';
import { DataListComponent } from './data-list.component';
import { DataDetailComponent } from './data-detail.component';

@NgModule({
  declarations: [
    DataListComponent,
    DataDetailComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    DataService
  ],
  exports: [
    DataListComponent,
    DataDetailComponent
  ]
})
export class RandomModuleE7dkysejathj { }