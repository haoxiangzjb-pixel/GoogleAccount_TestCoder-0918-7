import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="user.avatar || 'https://via.placeholder.com/150'" 
             alt="{{user.firstName}} {{user.lastName}}" 
             class="profile-avatar">
        <div class="profile-basic-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="user-status" [class.active]="user.isActive" [class.inactive]="!user.isActive">
            {{user.isActive ? 'Active' : 'Inactive'}}
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-group">
          <h2>Personal Information</h2>
          <div class="detail-item">
            <label>Email:</label>
            <span>{{user.email}}</span>
          </div>
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{user.phone}}</span>
          </div>
          <div class="detail-item">
            <label>Address:</label>
            <span>{{user.address}}</span>
          </div>
          <div class="detail-item">
            <label>Member Since:</label>
            <span>{{user.joinDate | date:'mediumDate'}}</span>
          </div>
        </div>
        
        <div class="detail-group">
          <h2>About</h2>
          <p class="user-bio">{{user.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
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
    
    .profile-basic-info h1 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .user-status {
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 14px;
      font-weight: bold;
    }
    
    .user-status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .user-status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details h2 {
      color: #555;
      border-bottom: 1px solid #eee;
      padding-bottom: 8px;
      margin-top: 20px;
    }
    
    .detail-group {
      margin-bottom: 20px;
    }
    
    .detail-item {
      display: flex;
      margin: 10px 0;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .user-bio {
      line-height: 1.6;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}