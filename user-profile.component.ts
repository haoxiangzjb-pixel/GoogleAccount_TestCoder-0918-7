import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  location: string;
  website?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" [alt]="userProfile.name" class="profile-avatar">
          <div class="profile-basic-info">
            <h1>{{ userProfile.name }}</h1>
            <p class="profile-email">{{ userProfile.email }}</p>
            <p class="profile-location">{{ userProfile.location }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-section">
            <h3>About</h3>
            <p>{{ userProfile.bio }}</p>
          </div>
          
          <div class="detail-section">
            <h3>Member Since</h3>
            <p>{{ userProfile.joinDate | date:'longDate' }}</p>
          </div>
          
          <div class="detail-section" *ngIf="userProfile.website">
            <h3>Website</h3>
            <a [href]="userProfile.website" target="_blank">{{ userProfile.website }}</a>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 800px;
      margin: 0 auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      background-color: white;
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
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .profile-email {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-location {
      color: #888;
      font-style: italic;
      margin: 0;
    }
    
    .detail-section {
      margin-bottom: 15px;
    }
    
    .detail-section h3 {
      margin: 0 0 8px 0;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .detail-section p, .detail-section a {
      margin: 0;
      color: #555;
      line-height: 1.5;
    }
    
    .detail-section a {
      color: #007bff;
      text-decoration: none;
    }
    
    .detail-section a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications.',
    joinDate: new Date('2022-01-15'),
    location: 'San Francisco, CA',
    website: 'https://johndoe.example.com'
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic can go here
  }
}