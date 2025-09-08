import { Injectable } from '@nestjs/common';

@Injectable()
export class HealthService {
  getHealth() {
    return {
      status: 'ok',
      timestamp: new Date().toISOString(),
      service: 'morpheus-api',
      version: '1.0.0',
    };
  }

  getReadiness() {
    return {
      status: 'ready',
      timestamp: new Date().toISOString(),
      service: 'morpheus-api',
      version: '1.0.0',
      checks: {
        database: 'ok',
        redis: 'ok',
      },
    };
  }
}