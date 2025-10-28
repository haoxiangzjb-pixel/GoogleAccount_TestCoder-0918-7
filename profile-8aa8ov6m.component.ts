import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  location: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="user.avatar" [alt]="user.name" class="profile-avatar">
          <div class="profile-basic-info">
            <h1>{{ user.name }}</h1>
            <p class="email">{{ user.email }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Location:</strong> {{ user.location }}
          </div>
          <div class="detail-item">
            <strong>Member since:</strong> {{ user.joinDate | date:'longDate' }}
          </div>
          <div class="detail-item bio">
            <strong>Bio:</strong>
            <p>{{ user.bio }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      max-width: 500px;
      width: 100%;
      overflow: hidden;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      padding: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 5px 0;
      font-size: 1.5em;
    }
    
    .email {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      padding: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
    }
    
    .detail-item.bio p {
      margin: 5px 0 0 0;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer passionate about creating amazing user experiences. Love working with Angular, TypeScript, and modern web technologies.',
    joinDate: new Date(2022, 5, 15),
    location: 'San Francisco, CA'
  };

  constructor() { }

  ngOnInit(): void {
  }
}