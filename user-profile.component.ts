import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong>
            <span>{{ user.email }}</span>
          </div>
          <div class="detail-item">
            <strong>Phone:</strong>
            <span>{{ user.phone }}</span>
          </div>
          <div class="detail-item">
            <strong>Website:</strong>
            <span>{{ user.website }}</span>
          </div>
          <div class="detail-item" *ngIf="user.address">
            <strong>Address:</strong>
            <span>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</span>
          </div>
          <div class="detail-item" *ngIf="user.company">
            <strong>Company:</strong>
            <span>{{ user.company.name }}</span>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="loading">
        <p>Loading user profile...</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-container {
      background-color: #f9f9f9;
      padding: 20px;
      border-radius: 6px;
    }
    
    .profile-header h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 20px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item strong {
      width: 120px;
      display: inline-block;
    }
    
    .detail-item span {
      flex: 1;
      color: #555;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulate loading user data
    this.loadUserProfile();
  }

  loadUserProfile(): void {
    // In a real application, this would come from a service
    setTimeout(() => {
      this.user = {
        id: 1,
        name: 'John Doe',
        email: 'john.doe@example.com',
        username: 'johndoe',
        phone: '(123) 456-7890',
        website: 'johndoe.example.com',
        address: {
          street: '123 Main St',
          suite: 'Apt 4B',
          city: 'New York',
          zipcode: '10001'
        },
        company: {
          name: 'Example Corp',
          catchPhrase: 'Innovative solutions',
          bs: 'synergize scalable web services'
        }
      };
    }, 500);
  }
}