import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders component with correct name', () => {
    render(<SampleComponent name="John" />);
    
    const headingElement = screen.getByRole('heading', { 
      name: /hello, john!/i 
    });
    expect(headingElement).toBeInTheDocument();
  });

  test('calls onClick function when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<SampleComponent name="Jane" onClick={mockOnClick} />);
    
    const buttonElement = screen.getByRole('button', { 
      name: /click me/i 
    });
    
    fireEvent.click(buttonElement);
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays correct name in heading', () => {
    render(<SampleComponent name="Alice" />);
    
    const headingElement = screen.getByText(/hello, alice!/i);
    expect(headingElement).toBeInTheDocument();
  });
});