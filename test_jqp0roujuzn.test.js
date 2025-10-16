import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with name prop', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByText(/Hello, John!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders the component with children', () => {
    render(
      <MyComponent name="Jane">
        <p>Child content</p>
      </MyComponent>
    );
    
    const childElement = screen.getByText(/Child content/i);
    expect(childElement).toBeInTheDocument();
  });

  test('does not render children when not provided', () => {
    render(<MyComponent name="Bob" />);
    
    const childElement = screen.queryByText(/Child content/i);
    expect(childElement).not.toBeInTheDocument();
  });
});