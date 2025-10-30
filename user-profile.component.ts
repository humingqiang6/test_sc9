import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ userProfile?.name || 'User Profile' }}</h2>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>ID:</label>
          <span>{{ userProfile?.id }}</span>
        </div>
        
        <div class="detail-item">
          <label>Name:</label>
          <span>{{ userProfile?.name }}</span>
        </div>
        
        <div class="detail-item">
          <label>Email:</label>
          <a [href]="'mailto:' + userProfile?.email">{{ userProfile?.email }}</a>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <a [href]="'tel:' + userProfile?.phone">{{ userProfile?.phone }}</a>
        </div>
        
        <div class="detail-item">
          <label>Website:</label>
          <a [href]="'http://' + userProfile?.website" target="_blank">{{ userProfile?.website }}</a>
        </div>
        
        <div class="detail-item" *ngIf="userProfile?.address">
          <label>Address:</label>
          <div class="address-details">
            <p>{{ userProfile?.address?.street }}, {{ userProfile?.address?.suite }}</p>
            <p>{{ userProfile?.address?.city }}, {{ userProfile?.address?.zipcode }}</p>
          </div>
        </div>
        
        <div class="detail-item" *ngIf="userProfile?.company">
          <label>Company:</label>
          <div class="company-details">
            <p>{{ userProfile?.company?.name }}</p>
            <p>{{ userProfile?.company?.catchPhrase }}</p>
            <p>{{ userProfile?.company?.bs }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header h2 {
      margin-top: 0;
      color: #333;
      border-bottom: 2px solid #007bff;
      padding-bottom: 10px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      margin-right: 15px;
      color: #555;
    }
    
    .detail-item span, 
    .detail-item a {
      flex: 1;
      color: #333;
    }
    
    .detail-item a {
      text-decoration: none;
      color: #007bff;
    }
    
    .detail-item a:hover {
      text-decoration: underline;
    }
    
    .address-details p,
    .company-details p {
      margin: 5px 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() userProfile: UserProfile | null = null;
}