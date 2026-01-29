import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatarUrl: string;
  bio: string;
  jobTitle: string;
  department: string;
  location: string;
  socialLinks: {
    linkedin: string;
    twitter: string;
    github: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatarUrl; else avatarPlaceholder" 
          [src]="user.avatarUrl" 
          [alt]="user.firstName"
          class="avatar"
        />
        <ng-template #avatarPlaceholder>
          <div class="avatar-placeholder">
            {{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}
          </div>
        </ng-template>
        <h1 class="profile-name">
          {{ user.firstName }} {{ user.lastName }}
        </h1>
        <p class="profile-title">{{ user.jobTitle }}</p>
        <p class="profile-location">{{ user.location }}</p>
      </div>

      <div class="profile-content">
        <section class="profile-section">
          <h2>About</h2>
          <p class="bio">{{ user.bio }}</p>
        </section>

        <section class="profile-section">
          <h2>Contact Information</h2>
          <ul class="contact-list">
            <li>
              <span class="label">Email:</span>
              <a [href]="'mailto:' + user.email">{{ user.email }}</a>
            </li>
            <li>
              <span class="label">Phone:</span>
              <a [href]="'tel:' + user.phone">{{ user.phone }}</a>
            </li>
          </ul>
        </section>

        <section class="profile-section">
          <h2>Department</h2>
          <p class="department">{{ user.department }}</p>
        </section>

        <section class="profile-section">
          <h2>Social Links</h2>
          <div class="social-links">
            <a 
              *ngIf="user.socialLinks.linkedin" 
              [href]="user.socialLinks.linkedin"
              target="_blank"
              rel="noopener noreferrer"
            >
              LinkedIn
            </a>
            <a 
              *ngIf="user.socialLinks.twitter" 
              [href]="user.socialLinks.twitter"
              target="_blank"
              rel="noopener noreferrer"
            >
              Twitter
            </a>
            <a 
              *ngIf="user.socialLinks.github" 
              [href]="user.socialLinks.github"
              target="_blank"
              rel="noopener noreferrer"
            >
              GitHub
            </a>
          </div>
        </section>
      </div>
    </div>
  `,
  styles: [
    `
      .profile-container {
        max-width: 800px;
        margin: 0 auto;
        padding: 20px;
        background-color: #f5f5f5;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      }

      .profile-header {
        text-align: center;
        padding-bottom: 20px;
        border-bottom: 1px solid #ddd;
      }

      .avatar {
        width: 120px;
        height: 120px;
        border-radius: 50%;
        object-fit: cover;
        margin-bottom: 15px;
      }

      .avatar-placeholder {
        width: 120px;
        height: 120px;
        border-radius: 50%;
        background-color: #4a90d9;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 48px;
        font-weight: bold;
        margin-bottom: 15px;
      }

      .profile-name {
        margin: 0;
        font-size: 28px;
        color: #333;
      }

      .profile-title {
        margin: 5px 0;
        color: #666;
        font-size: 16px;
      }

      .profile-location {
        margin: 5px 0;
        color: #888;
        font-size: 14px;
      }

      .profile-section {
        margin-top: 30px;
      }

      .profile-section h2 {
        font-size: 18px;
        color: #333;
        margin-bottom: 15px;
        padding-bottom: 10px;
        border-bottom: 1px solid #ddd;
      }

      .bio {
        color: #555;
        line-height: 1.6;
      }

      .contact-list {
        list-style: none;
        padding: 0;
        margin: 0;
      }

      .contact-list li {
        margin-bottom: 10px;
        color: #555;
      }

      .contact-list .label {
        font-weight: 600;
        color: #333;
        margin-right: 5px;
      }

      .contact-list a {
        color: #4a90d9;
        text-decoration: none;
      }

      .contact-list a:hover {
        text-decoration: underline;
      }

      .department {
        color: #555;
      }

      .social-links {
        display: flex;
        gap: 15px;
        flex-wrap: wrap;
      }

      .social-links a {
        color: #4a90d9;
        text-decoration: none;
        padding: 8px 16px;
        background-color: #e8f4fd;
        border-radius: 4px;
        transition: background-color 0.2s;
      }

      .social-links a:hover {
        background-color: #d0e9fc;
      }
    `
  ]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@company.com',
    phone: '+1 (555) 123-4567',
    avatarUrl: '',
    bio: 'Experienced software developer passionate about building great products. Loves coding, coffee, and continuous learning.',
    jobTitle: 'Senior Software Engineer',
    department: 'Engineering',
    location: 'San Francisco, CA',
    socialLinks: {
      linkedin: 'https://linkedin.com/in/johndoe',
      twitter: 'https://twitter.com/johndoe',
      github: 'https://github.com/johndoe'
    }
  };

  constructor() {}

  ngOnInit(): void {
    // Initialization logic if needed
  }
}
