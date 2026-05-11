import { Component, Input } from '@angular/core';

export interface UserProfile {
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
    <div class="profile-card">
      <div class="profile-header">
        <img 
          [src]="user?.avatar || 'https://via.placeholder.com/150'" 
          [alt]="user?.name"
          class="profile-avatar"
        />
        <h2 class="profile-name">{{ user?.name }}</h2>
        <p class="profile-email">{{ user?.email }}</p>
      </div>
      
      <div class="profile-body" *ngIf="user">
        <p class="profile-bio" *ngIf="user.bio">{{ user.bio }}</p>
        
        <div class="profile-meta">
          <span *ngIf="user.location" class="profile-location">
            📍 {{ user.location }}
          </span>
          <span *ngIf="user.joinDate" class="profile-join-date">
            Joined: {{ user.joinDate | date:'MMMM yyyy' }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      background: #ffffff;
      border-radius: 12px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 24px;
      max-width: 400px;
      margin: 20px auto;
      text-align: center;
    }

    .profile-header {
      margin-bottom: 20px;
    }

    .profile-avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 4px solid #e0e0e0;
      margin-bottom: 16px;
    }

    .profile-name {
      font-size: 24px;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .profile-email {
      font-size: 14px;
      color: #666;
      margin: 0;
    }

    .profile-body {
      border-top: 1px solid #e0e0e0;
      padding-top: 20px;
    }

    .profile-bio {
      font-size: 14px;
      color: #555;
      line-height: 1.6;
      margin: 0 0 16px 0;
    }

    .profile-meta {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-size: 13px;
      color: #777;
    }

    .profile-location,
    .profile-join-date {
      display: block;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}
