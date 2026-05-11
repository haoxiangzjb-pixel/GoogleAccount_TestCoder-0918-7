import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinedDate?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile" *ngIf="user">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'assets/default-avatar.png'" 
          [alt]="user.name"
          class="avatar"
        />
        <h2 class="user-name">{{ user.name }}</h2>
        <p class="user-email">{{ user.email }}</p>
      </div>
      
      <div class="profile-body" *ngIf="user.bio || user.location">
        <p class="bio" *ngIf="user.bio">{{ user.bio }}</p>
        <p class="location" *ngIf="user.location">
          <span>📍</span> {{ user.location }}
        </p>
      </div>
      
      <div class="profile-footer" *ngIf="user.joinedDate">
        <small>Joined: {{ user.joinedDate | date:'MMMM yyyy' }}</small>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 0 auto;
      padding: 2rem;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      font-family: Arial, sans-serif;
    }

    .profile-header {
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 1rem;
    }

    .user-name {
      margin: 0;
      font-size: 1.5rem;
      color: #333;
    }

    .user-email {
      margin: 0.5rem 0 0;
      color: #666;
      font-size: 0.9rem;
    }

    .profile-body {
      border-top: 1px solid #e0e0e0;
      padding-top: 1rem;
    }

    .bio {
      margin: 0 0 1rem;
      color: #444;
      line-height: 1.5;
    }

    .location {
      margin: 0;
      color: #666;
      font-size: 0.9rem;
    }

    .profile-footer {
      border-top: 1px solid #e0e0e0;
      padding-top: 1rem;
      margin-top: 1rem;
      text-align: center;
    }

    small {
      color: #999;
      font-size: 0.8rem;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}
