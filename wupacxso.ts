import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  name?: string;
  email?: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  location?: string;
  website?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img [src]="user?.avatar || 'https://via.placeholder.com/150' " 
             [alt]="user?.name" 
             class="profile-avatar">
        <div class="profile-info">
          <h2>{{ user?.name || 'User Name' }}</h2>
          <p class="email">{{ user?.email || 'email@example.com' }}</p>
          <p class="location" *ngIf="user?.location">{{ user?.location }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="bio" *ngIf="user?.bio">
          <h3>About</h3>
          <p>{{ user?.bio }}</p>
        </div>
        
        <div class="details" *ngIf="user?.joinDate || user?.website">
          <div class="detail-item" *ngIf="user?.joinDate">
            <strong>Member since:</strong> {{ user?.joinDate | date }}
          </div>
          <div class="detail-item" *ngIf="user?.website">
            <strong>Website:</strong> 
            <a [href]="'http://' + user?.website" target="_blank">{{ user?.website }}</a>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .profile-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 5px 0;
    }
    
    .location {
      color: #888;
      margin: 0;
    }
    
    .bio h3 {
      margin-top: 0;
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .details {
      margin-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding: 8px 0;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent {
  @Input() user?: UserProfile;
}