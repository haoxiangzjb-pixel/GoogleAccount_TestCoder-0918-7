import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
               alt="User Avatar" 
               class="avatar">
          <div class="user-info">
            <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
            <p class="join-date">Member since: {{ userProfile.joinDate | date:'longDate' }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong>
            <span>{{ userProfile.email }}</span>
          </div>
          <div class="detail-item">
            <strong>Phone:</strong>
            <span>{{ userProfile.phone }}</span>
          </div>
          <div class="detail-item">
            <strong>Address:</strong>
            <span>{{ userProfile.address }}</span>
          </div>
          <div class="detail-item bio">
            <strong>Bio:</strong>
            <p>{{ userProfile.bio }}</p>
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
      border-radius: 10px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      max-width: 600px;
      width: 100%;
      overflow: hidden;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      padding: 30px 20px;
      display: flex;
      align-items: center;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
      border: 3px solid white;
    }
    
    .user-info h1 {
      margin: 0 0 10px 0;
      font-size: 1.8em;
    }
    
    .join-date {
      opacity: 0.9;
      font-size: 0.9em;
    }
    
    .profile-details {
      padding: 25px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
      padding-bottom: 0;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 100px;
      color: #555;
    }
    
    .bio p {
      margin: 0;
      line-height: 1.6;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
    // In a real application, you would fetch user data from a service here
  }
}