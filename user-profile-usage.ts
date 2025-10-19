// Example of how to use the UserProfileComponent

import { Component } from '@angular/core';
import { UserProfile } from './user-profile-abc123';

@Component({
  selector: 'app-example',
  template: `
    <h1>User Profile Example</h1>
    <app-user-profile [user]="sampleUser"></app-user-profile>
  `
})
export class ExampleComponent {
  sampleUser: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    bio: 'Software developer with 5 years of experience.',
    joinDate: new Date('2020-05-15'),
    avatar: 'https://example.com/avatar.jpg'
  };
}