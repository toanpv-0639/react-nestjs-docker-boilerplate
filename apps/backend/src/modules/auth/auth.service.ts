import { Injectable } from '@nestjs/common';

@Injectable()
export class AuthService {
  async login(loginDto: { email: string; password: string }) {
    // Mock implementation
    return {
      message: 'Login successful',
      token: 'mock-jwt-token',
      user: {
        id: 1,
        email: loginDto.email,
        name: 'Mock User',
      },
    };
  }

  async register(registerDto: { email: string; password: string; name: string }) {
    // Mock implementation
    return {
      message: 'Registration successful',
      user: {
        id: 1,
        email: registerDto.email,
        name: registerDto.name,
      },
    };
  }
}