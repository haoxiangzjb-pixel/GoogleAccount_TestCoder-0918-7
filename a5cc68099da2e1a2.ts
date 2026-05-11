import { Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinedDate: Date;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="profile-card" *ngIf="user">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/150'" 
          [alt]="user.name"
          class="profile-avatar"
        />
        <h2 class="profile-name">{{ user.name }}</h2>
        <p class="profile-email">{{ user.email }}</p>
      </div>
      
      <div class="profile-body">
        <p class="profile-bio" *ngIf="user.bio">{{ user.bio }}</p>
        
        <div class="profile-details">
          <div class="detail-item" *ngIf="user.location">
            <span class="detail-label">Location:</span>
            <span class="detail-value">{{ user.location }}</span>
          </div>
          
          <div class="detail-item">
            <span class="detail-label">Member since:</span>
            <span class="detail-value">{{ user.joinedDate | date:'MMMM yyyy' }}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      max-width: 400px;
      margin: 20px auto;
      padding: 24px;
      border-radius: 12px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      background: #ffffff;
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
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
      border: 3px solid #e0e0e0;
      margin-bottom: 16px;
    }

    .profile-name {
      font-size: 1.5rem;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .profile-email {
      color: #666;
      font-size: 0.95rem;
      margin: 0;
    }

    .profile-body {
      border-top: 1px solid #eee;
      padding-top: 20px;
    }

    .profile-bio {
      color: #555;
      line-height: 1.6;
      margin-bottom: 16px;
    }

    .profile-details {
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .detail-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .detail-label {
      font-weight: 500;
      color: #888;
      font-size: 0.9rem;
    }

    .detail-value {
      color: #333;
      font-size: 0.95rem;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}
