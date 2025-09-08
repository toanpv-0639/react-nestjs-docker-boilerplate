# 🚀 Morpheus Boilerplate - React + NestJS

A modern, scalable full-stack boilerplate with React frontend, NestJS backend, and Docker containerization. Built with industry best practices and atomic design principles.

## ✨ Features

- **Frontend**: React 18 + Vite + TypeScript + Tailwind CSS
- **Backend**: NestJS + TypeScript + PostgreSQL + Redis
- **Architecture**: Atomic Design Pattern + Monorepo structure
- **Containerization**: Docker + Docker Compose
- **Development**: Hot reload, Auto-restart, Live debugging
- **Testing**: Vitest + Jest + Playwright
- **Code Quality**: ESLint + Prettier + Husky
- **Documentation**: Swagger/OpenAPI

## 🏗️ Project Structure

```
morpheus-boilerplate/
├── apps/
│   ├── frontend/          # React application
│   └── backend/           # NestJS API
├── packages/
│   ├── ui/               # Shared UI components
│   ├── utils/            # Shared utilities
│   ├── types/            # Shared TypeScript types
│   └── config/           # Shared configurations
├── tools/
│   ├── scripts/          # Development scripts
│   └── docker/           # Docker configurations
└── docs/                 # Project documentation
```

## 🚀 Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) (v18+)
- [Docker](https://www.docker.com/) & Docker Compose
- [Git](https://git-scm.com/)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd morpheus-boilerplate
   ```

2. **Run setup script**
   ```bash
   ./tools/scripts/setup.sh
   ```

3. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:3001/api/v1
   - API Documentation: http://localhost:3001/api/docs

### Manual Setup (Alternative)

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **Setup environment variables**
   ```bash
   cp .env.example .env
   ```

3. **Start with Docker**
   ```bash
   docker-compose up --build
   ```

## 🛠️ Development

### Available Scripts

```bash
# Development
npm run dev              # Start all services with Docker
npm run dev:frontend     # Start only frontend
npm run dev:backend      # Start only backend

# Building
npm run build           # Build all packages
npm run build:frontend  # Build frontend only
npm run build:backend   # Build backend only

# Testing
npm run test           # Run all tests
npm run test:e2e       # Run e2e tests
npm run lint           # Lint all code
npm run format         # Format all code

# Docker
npm run docker:dev     # Start development environment
npm run docker:prod    # Start production environment
```

### Frontend Development

The frontend is built with:
- **React 18** with hooks and functional components
- **Vite** for fast development and building
- **TypeScript** for type safety
- **Tailwind CSS** for styling
- **Atomic Design** pattern for component organization
- **React Query** for server state management
- **Zustand** for client state management

### Backend Development

The backend is built with:
- **NestJS** framework with TypeScript
- **PostgreSQL** database with TypeORM
- **Redis** for caching and sessions
- **JWT** authentication
- **Swagger** API documentation
- **Rate limiting** and security middlewares

## 🐳 Docker Services

| Service | Port | Description |
|---------|------|-------------|
| Frontend | 3000 | React development server |
| Backend | 3001 | NestJS API server |
| PostgreSQL | 5432 | Database server |
| Redis | 6379 | Cache and session store |

## 📁 Frontend Structure (Atomic Design)

```
src/
├── components/
│   ├── atoms/           # Basic building blocks (Button, Input)
│   ├── molecules/       # Simple groups of atoms (SearchBox, Card)
│   ├── organisms/       # Complex components (Header, Footer)
│   └── templates/       # Page layouts
├── features/            # Feature-based modules
│   ├── auth/           # Authentication feature
│   ├── dashboard/      # Dashboard feature
│   └── profile/        # User profile feature
├── layouts/            # Application layouts
├── pages/             # Route components
├── hooks/             # Custom React hooks
├── services/          # API services
├── store/             # State management
└── utils/             # Utility functions
```

## 🔒 Environment Variables

Key environment variables:

```bash
# Database
DATABASE_URL=postgresql://postgres:password@localhost:5432/morpheus_db

# Authentication
JWT_SECRET=your-super-secret-jwt-key

# API Configuration
API_PORT=3001
FRONTEND_PORT=3000

# CORS
CORS_ORIGINS=http://localhost:3000
```

## 🧪 Testing

- **Unit Tests**: Vitest (Frontend) + Jest (Backend)
- **E2E Tests**: Playwright
- **API Tests**: Supertest

```bash
npm run test           # All tests
npm run test:watch     # Watch mode
npm run test:coverage  # Coverage report
npm run test:e2e       # End-to-end tests
```

## 📚 API Documentation

Swagger documentation is available at:
- Development: http://localhost:3001/api/docs
- Includes all endpoints, request/response schemas, and authentication

## 🚢 Deployment

### Production Build

```bash
docker-compose -f docker-compose.prod.yml up --build
```

### Environment Setup

1. Copy production environment files
2. Update database credentials
3. Set secure JWT secrets
4. Configure CORS origins
5. Enable SSL/TLS

## 📖 Documentation

- [API Documentation](./docs/API.md)
- [Deployment Guide](./docs/DEPLOYMENT.md)
- [Contributing Guide](./docs/CONTRIBUTING.md)
- [Architecture Overview](./docs/ARCHITECTURE.md)

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [React](https://reactjs.org/)
- [NestJS](https://nestjs.com/)
- [TypeScript](https://www.typescriptlang.org/)
- [Docker](https://www.docker.com/)
- [Tailwind CSS](https://tailwindcss.com/)

---

Built with ❤️ for developers by the Morpheus team.