import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar"
        />
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="email">{{ user.email }}</p>
          <p *ngIf="user.bio" class="bio">{{ user.bio }}</p>
          <p *ngIf="user.joinDate" class="join-date">
            Member since: {{ user.joinDate | date:'mediumDate' }}
          </p>
        </div>
      </div>
      <div class="profile-details" *ngIf="showDetails">
        <div class="detail-item">
          <label>User ID:</label>
          <span>{{ user.id }}</span>
        </div>
        <div class="detail-item">
          <label>Status:</label>
          <span class="status active">Active</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      max-width: 400px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 15px;
      object-fit: cover;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 10px 0;
    }
    
    .bio {
      color: #555;
      font-style: italic;
      margin: 0 0 10px 0;
    }
    
    .join-date {
      color: #888;
      font-size: 0.9em;
      margin: 0;
    }
    
    .profile-details {
      border-top: 1px solid #eee;
      padding-top: 15px;
    }
    
    .detail-item {
      display: flex;
      justify-content: space-between;
      margin-bottom: 10px;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
    }
    
    .status.active {
      color: #28a745;
      font-weight: bold;
    }
  `]
})
export class UserProfileXyz789Component {
  @Input() user!: User;
  @Input() showDetails: boolean = true;
}