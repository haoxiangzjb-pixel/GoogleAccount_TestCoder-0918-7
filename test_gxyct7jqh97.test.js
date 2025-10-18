import React from 'react';
import { render, screen } from '@testing-library/react';
import WelcomeMessage from './WelcomeMessage';

describe('WelcomeMessage Component', () => {
  test('renders welcome message correctly', () => {
    render(<WelcomeMessage />);
    
    const welcomeElement = screen.getByRole('heading', { 
      name: /welcome to our application!/i 
    });
    
    expect(welcomeElement).toBeInTheDocument();
    expect(welcomeElement.tagName).toBe('H1');
  });

  test('renders div wrapper element', () => {
    render(<WelcomeMessage />);
    
    const divElement = screen.getByText(/welcome to our application!/i).closest('div');
    
    expect(divElement).toBeInTheDocument();
  });
});