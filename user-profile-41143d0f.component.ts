import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'assets/default-avatar.png'" 
          [alt]="user.name"
          class="profile-avatar"
        />
        <h2 class="profile-name">{{ user.name }}</h2>
        <p class="profile-email">{{ user.email }}</p>
      </div>
      
      <div class="profile-body" *ngIf="user.bio || user.location">
        <p class="profile-bio" *ngIf="user.bio">{{ user.bio }}</p>
        <p class="profile-location" *ngIf="user.location">
          <span class="icon">📍</span> {{ user.location }}
        </p>
        <p class="profile-join-date" *ngIf="user.joinDate">
          Member since {{ user.joinDate | date:'MMMM yyyy' }}
        </p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      padding: 24px;
      max-width: 400px;
      background: #ffffff;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }

    .profile-avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 16px;
    }

    .profile-name {
      font-size: 24px;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .profile-email {
      color: #666;
      margin: 0;
      font-size: 14px;
    }

    .profile-body {
      border-top: 1px solid #e0e0e0;
      padding-top: 16px;
    }

    .profile-bio {
      color: #444;
      line-height: 1.6;
      margin: 0 0 12px 0;
    }

    .profile-location,
    .profile-join-date {
      color: #888;
      font-size: 14px;
      margin: 8px 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    id: 0,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: '',
    bio: 'Software developer passionate about creating amazing user experiences.',
    location: 'San Francisco, CA',
    joinDate: new Date('2023-01-15')
  };
}
