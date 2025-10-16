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
            <strong>Name:</strong> {{ user.name }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a>
          </div>
          <div class="detail-item">
            <strong>Username:</strong> {{ user.username }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> <a href="tel:{{ user.phone }}">{{ user.phone }}</a>
          </div>
          <div class="detail-item">
            <strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a>
          </div>
          <div class="detail-item" *ngIf="user.address">
            <strong>Address:</strong>
            <div>{{ user.address.street }}, {{ user.address.suite }}</div>
            <div>{{ user.address.city }}, {{ user.address.zipcode }}</div>
          </div>
          <div class="detail-item" *ngIf="user.company">
            <strong>Company:</strong>
            <div>{{ user.company.name }}</div>
            <div>{{ user.company.catchPhrase }}</div>
            <div>{{ user.company.bs }}</div>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="loading">
        Loading user profile...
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
      padding: 15px;
      border-radius: 5px;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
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
    // In a real application, this would come from a service
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '+1-202-555-0114',
      website: 'johndoe.example.com',
      address: {
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874'
      },
      company: {
        name: 'Romaguera-Crona',
        catchPhrase: 'Multi-layered client-server neural-net',
        bs: 'harness real-time e-markets'
      }
    };
  }
}