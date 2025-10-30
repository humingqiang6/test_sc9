import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { AppComponent } from './app.component';
import { RandomModuleE7dkysejathj } from './random_module_e7dkysejathj';

@NgModule({
  declarations: [
    AppComponent
  ],
  imports: [
    BrowserModule,
    RandomModuleE7dkysejathj  // Our randomly named module
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }