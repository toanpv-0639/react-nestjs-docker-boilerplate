# 🧹 Post-Template Setup Instructions

After creating a new repository from this template, follow these steps:

## 📋 Required Steps

### 1. **Update Project Information**
```bash
# Update package.json with your project name
sed -i 's/morpheus-boilerplate/YOUR_PROJECT_NAME/g' package.json
sed -i 's/morpheus-boilerplate/YOUR_PROJECT_NAME/g' apps/*/package.json
```

### 2. **Setup Environment Variables**
```bash
# Copy environment templates
cp .env.example .env
cp apps/frontend/.env.example apps/frontend/.env.local
cp apps/backend/.env.example apps/backend/.env

# Update with your actual values
# - Database credentials
# - JWT secrets
# - API URLs
```

### 3. **Initialize Git History**
```bash
# The template already creates a clean git history
# Just make your first commit
git add .
git commit -m "feat: initialize project from Morpheus boilerplate"
```

### 4. **Install Dependencies**
```bash
npm install
```

### 5. **Start Development**
```bash
# Option 1: With Docker
./tools/scripts/setup.sh

# Option 2: Manual
npm run dev:frontend    # Terminal 1
npm run dev:backend     # Terminal 2
```

## 🔧 Optional Customizations

### Update Branding
- [ ] Replace "Morpheus" with your project name in:
  - `README.md`
  - `apps/frontend/index.html`
  - `apps/frontend/src/components/molecules/Logo.jsx`
  - `apps/frontend/src/components/molecules/HeroSection.jsx`

### Configure Services
- [ ] Update database configuration in `docker-compose.yml`
- [ ] Configure Redis settings
- [ ] Update CORS origins
- [ ] Set up authentication providers

### Remove Template Files (Optional)
```bash
rm .github/template-*.md
rm .github/template-config.yml
```

## 🚀 Verification

Test that everything works:
```bash
curl http://localhost:3000       # Frontend
curl http://localhost:3001/api/v1/health  # Backend
```

## 📚 Next Steps

1. Read the main `README.md` for detailed documentation
2. Configure CI/CD in `.github/workflows/`
3. Set up your database and external services
4. Start building your features!

---

**Need help?** Check the [documentation](./docs/) or [create an issue](../../issues)