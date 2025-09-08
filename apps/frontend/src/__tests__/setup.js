import '@testing-library/jest-dom';

// Mock API calls
global.fetch = jest.fn();

// Mock environment variables
process.env.VITE_API_URL = 'http://localhost:3001/api/v1';