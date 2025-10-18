import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders the component with the correct name', () => {
    render(<ExampleComponent name="John" />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText(/Click me/i)).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<ExampleComponent name="Jane" onClick={mockOnClick} />);
    
    const button = screen.getByText(/Click me/i);
    fireEvent.click(button);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const { rerender } = render(<ExampleComponent name="Alice" />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<ExampleComponent name="Bob" />);
    
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});