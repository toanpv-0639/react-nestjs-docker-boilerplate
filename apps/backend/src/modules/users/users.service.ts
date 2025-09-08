import { Injectable } from '@nestjs/common';

@Injectable()
export class UsersService {
  private readonly mockUsers = [
    { id: 1, email: 'john@example.com', name: 'John Doe', createdAt: new Date() },
    { id: 2, email: 'jane@example.com', name: 'Jane Smith', createdAt: new Date() },
  ];

  async findAll() {
    return {
      data: this.mockUsers,
      total: this.mockUsers.length,
    };
  }

  async findOne(id: number) {
    const user = this.mockUsers.find(u => u.id === id);
    if (!user) {
      return { message: 'User not found' };
    }
    return { data: user };
  }
}