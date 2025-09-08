# 🎯 Morpheus Boilerplate Template

A production-ready, full-stack template for building modern web applications with React, NestJS, TypeScript, and Docker.

## 🚀 Quick Start

### Using GitHub Template (Recommended)

1. **Click "Use this template" button** on GitHub
2. **Create your new repository**
3. **Clone and setup:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_PROJECT.git
   cd YOUR_PROJECT
   ./tools/scripts/template-setup.sh
   ```

### Using GitHub CLI
```bash
gh repo create my-awesome-project --template YOUR_USERNAME/morpheus-boilerplate --private --clone
cd my-awesome-project
./tools/scripts/template-setup.sh
```

### Manual Clone (Alternative)
```bash
git clone https://github.com/YOUR_USERNAME/morpheus-boilerplate.git my-project
cd my-project
rm -rf .git
git init
./tools/scripts/template-setup.sh
```

## 🎨 What's Included

### 📦 **Tech Stack**
- **Frontend**: React 18 + Vite + TypeScript + Tailwind CSS
- **Backend**: NestJS + TypeScript + PostgreSQL + Redis  
- **Architecture**: Atomic Design Pattern + Monorepo
- **DevOps**: Docker + Docker Compose
- **Testing**: Vitest + Jest + Playwright
- **Code Quality**: ESLint + Prettier + Husky

### 🏗️ **Project Structure**
```
your-project/
├── apps/
│   ├── frontend/          # React application (Atomic Design)
│   └── backend/           # NestJS API
├── packages/              # Shared packages
│   ├── ui/               # Shared UI components  
│   ├── utils/            # Shared utilities
│   └── types/            # Shared TypeScript types
├── tools/                # Development tools & scripts
└── docs/                 # Documentation
```

### ⚡ **Features**
- ✅ **Hot Reload** - Fast development experience
- ✅ **TypeScript** - Full type safety
- ✅ **Docker Ready** - Complete containerization
- ✅ **API Documentation** - Auto-generated Swagger docs
- ✅ **Atomic Design** - Scalable component architecture
- ✅ **Modern Tooling** - Latest versions of all tools
- ✅ **Production Ready** - Optimized builds and deployments

## 🔧 Customization Options

The template setup script will prompt you for:

- **Project Name** - Updates all references
- **Database Configuration** - PostgreSQL settings
- **Authentication** - JWT secrets and providers  
- **Branding** - Logo and app name
- **Environment Variables** - Development and production configs

## 📚 Documentation

After setup, check these files:
- `README.md` - Main project documentation
- `docs/` - Detailed guides and API documentation
- `.github/template-cleanup.md` - Post-setup instructions

## 🤝 For Agent/AI Integration

This template is designed to work seamlessly with AI agents:

```javascript
// Example agent workflow
async function createProject(projectName, config) {
  // 1. Create from template
  await exec(`gh repo create ${projectName} --template your-org/morpheus-boilerplate --private --clone`);
  
  // 2. Customize
  await exec(`cd ${projectName} && ./tools/scripts/template-setup.sh`);
  
  // 3. Apply specific configurations
  await customizeForRequirements(config);
  
  // 4. Initialize
  await exec(`cd ${projectName} && npm install && npm run dev`);
}
```

## 🔒 Private Template Support

✅ **Works with private repositories**  
✅ **Team/Organization templates**  
✅ **Enterprise GitHub support**

No need for public repos - GitHub templates work perfectly with private repositories!

## 📄 License

MIT License - Use freely for personal and commercial projects.

---

**Happy coding!** 🚀