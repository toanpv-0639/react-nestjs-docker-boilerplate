export type Environment = 'development' | 'production' | 'test';

export interface Config {
  apiUrl: string;
  environment: Environment;
  version: string;
}

export type Status = 'idle' | 'loading' | 'success' | 'error';