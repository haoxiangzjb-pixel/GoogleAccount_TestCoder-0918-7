import { Component, OnInit } from '@angular/core';

export interface UserProfile {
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
    geo?: {
      lat: string;
      lng: string;
    };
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
    <div class="user-profile-container">
      <div class="profile-header">
        <h2>User Profile</h2>
      </div>
      <div class="profile-card" *ngIf="userProfile; else noUser">
        <div class="profile-info">
          <h3>{{ userProfile.name }}</h3>
          <p><strong>Username:</strong> {{ userProfile.username }}</p>
          <p><strong>Email:</strong> <a href="mailto:{{ userProfile.email }}">{{ userProfile.email }}</a></p>
          <p><strong>Phone:</strong> {{ userProfile.phone }}</p>
          <p><strong>Website:</strong> <a href="http://{{ userProfile.website }}" target="_blank">{{ userProfile.website }}</a></p>
          
          <div class="address-section" *ngIf="userProfile.address">
            <h4>Address</h4>
            <p>{{ userProfile.address.street }}, {{ userProfile.address.suite }}</p>
            <p>{{ userProfile.address.city }}, {{ userProfile.address.zipcode }}</p>
          </div>
          
          <div class="company-section" *ngIf="userProfile.company">
            <h4>Company</h4>
            <p>{{ userProfile.company.name }}</p>
            <p><em>{{ userProfile.company.catchPhrase }}</em></p>
            <p>{{ userProfile.company.bs }}</p>
          </div>
        </div>
      </div>
      
      <ng-template #noUser>
        <div class="no-user-message">
          <p>No user profile data available.</p>
        </div>
      </ng-template>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
      border: 1px solid #ddd;
      border-radius: 8px;
      background-color: #f9f9f9;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-card {
      background-color: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-info h3 {
      color: #333;
      margin-bottom: 15px;
    }
    
    .profile-info p {
      margin: 8px 0;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-bottom: 10px;
      color: #555;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
    
    .no-user-message {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile | undefined;

  ngOnInit(): void {
    // Initialize with sample data - in a real app, this would come from a service
    this.userProfile = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '+1-234-567-8900',
      website: 'johndoe.example.com',
      address: {
        street: '123 Main Street',
        suite: 'Apt. 4B',
        city: 'New York',
        zipcode: '10001',
        geo: {
          lat: '40.7128',
          lng: '-74.0060'
        }
      },
      company: {
        name: 'Example Corp',
        catchPhrase: 'Innovative solutions for modern problems',
        bs: 'synergize scalable web services'
      }
    };
  }
}