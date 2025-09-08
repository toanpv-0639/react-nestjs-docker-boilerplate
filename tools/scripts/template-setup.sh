#!/bin/bash

# 🎯 Morpheus Template Setup Script
# This script customizes the template for a new project

set -e  # Exit on any error

echo "🚀 Setting up your new Morpheus project..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to prompt for input
prompt() {
    local prompt_text="$1"
    local default_value="$2"
    local result
    
    if [ -n "$default_value" ]; then
        read -p "$(echo -e ${BLUE}${prompt_text}${NC} [${default_value}]: )" result
        echo "${result:-$default_value}"
    else
        read -p "$(echo -e ${BLUE}${prompt_text}${NC}: )" result
        echo "$result"
    fi
}

# Get project information
echo -e "${YELLOW}📋 Project Information${NC}"
PROJECT_NAME=$(prompt "Project name" "my-awesome-app")
PROJECT_DESCRIPTION=$(prompt "Project description" "A full-stack application built with Morpheus boilerplate")
AUTHOR_NAME=$(prompt "Author name" "$(git config user.name 2>/dev/null || echo 'Your Name')")
AUTHOR_EMAIL=$(prompt "Author email" "$(git config user.email 2>/dev/null || echo 'your.email@example.com')")

# Database configuration
echo -e "\n${YELLOW}🗄️ Database Configuration${NC}"
DB_NAME=$(prompt "Database name" "${PROJECT_NAME//-/_}_db")
DB_USER=$(prompt "Database user" "postgres")
DB_PASS=$(prompt "Database password" "password")

# API Configuration
echo -e "\n${YELLOW}🔧 API Configuration${NC}"
JWT_SECRET=$(prompt "JWT Secret (leave empty to generate)" "")
if [ -z "$JWT_SECRET" ]; then
    JWT_SECRET=$(openssl rand -hex 32 2>/dev/null || head -c 32 /dev/urandom | base64)
fi

# Update package.json files
echo -e "\n${GREEN}📝 Updating package.json files...${NC}"
find . -name "package.json" -not -path "./node_modules/*" | while read -r file; do
    sed -i.bak "s/morpheus-boilerplate/$PROJECT_NAME/g" "$file"
    sed -i.bak "s/A modern, scalable full-stack boilerplate with React frontend and NestJS backend/$PROJECT_DESCRIPTION/g" "$file"
    sed -i.bak "s/Morpheus Team/$AUTHOR_NAME/g" "$file"
    rm "$file.bak"
    echo "  ✅ Updated: $file"
done

# Update environment files
echo -e "\n${GREEN}🌍 Setting up environment files...${NC}"

# Root .env
if [ ! -f .env ]; then
    cp .env.example .env
    sed -i.bak "s/morpheus_db/$DB_NAME/g" .env
    sed -i.bak "s/your-super-secret-jwt-key-change-this-in-production/$JWT_SECRET/g" .env
    rm .env.bak
    echo "  ✅ Created: .env"
fi

# Frontend .env.local
if [ ! -f apps/frontend/.env.local ]; then
    cp apps/frontend/.env.example apps/frontend/.env.local
    echo "  ✅ Created: apps/frontend/.env.local"
fi

# Backend .env
if [ ! -f apps/backend/.env ]; then
    cp apps/backend/.env.example apps/backend/.env
    sed -i.bak "s/morpheus_db/$DB_NAME/g" apps/backend/.env
    sed -i.bak "s/postgres/$DB_USER/g" apps/backend/.env
    sed -i.bak "s/password/$DB_PASS/g" apps/backend/.env
    sed -i.bak "s/your-super-secret-jwt-key-change-this-in-production/$JWT_SECRET/g" apps/backend/.env
    rm apps/backend/.env.bak
    echo "  ✅ Created: apps/backend/.env"
fi

# Update docker-compose.yml
echo -e "\n${GREEN}🐳 Updating Docker configuration...${NC}"
sed -i.bak "s/morpheus_db/$DB_NAME/g" docker-compose.yml
sed -i.bak "s/morpheus-postgres/${PROJECT_NAME}-postgres/g" docker-compose.yml
sed -i.bak "s/morpheus-redis/${PROJECT_NAME}-redis/g" docker-compose.yml
sed -i.bak "s/morpheus-backend/${PROJECT_NAME}-backend/g" docker-compose.yml
sed -i.bak "s/morpheus-frontend/${PROJECT_NAME}-frontend/g" docker-compose.yml
sed -i.bak "s/morpheus-network/${PROJECT_NAME}-network/g" docker-compose.yml
rm docker-compose.yml.bak
echo "  ✅ Updated: docker-compose.yml"

# Update README.md
echo -e "\n${GREEN}📚 Updating README.md...${NC}"
sed -i.bak "s/Morpheus Boilerplate - React + NestJS/$PROJECT_NAME/g" README.md
sed -i.bak "s/A modern, scalable full-stack boilerplate with React frontend, NestJS backend, and Docker containerization./$PROJECT_DESCRIPTION/g" README.md
sed -i.bak "s/morpheus-boilerplate/$PROJECT_NAME/g" README.md
rm README.md.bak
echo "  ✅ Updated: README.md"

# Update branding in frontend
echo -e "\n${GREEN}🎨 Updating frontend branding...${NC}"
sed -i.bak "s/Morpheus Boiler Plate React - NestJs/$PROJECT_NAME/g" apps/frontend/index.html
rm apps/frontend/index.html.bak

# Logo component
sed -i.bak "s/Morpheus/$PROJECT_NAME/g" apps/frontend/src/components/molecules/Logo.jsx
rm apps/frontend/src/components/molecules/Logo.jsx.bak

# Hero section
sed -i.bak "s/Morpheus Boiler Plate React - NestJs/$PROJECT_NAME/g" apps/frontend/src/components/molecules/HeroSection.jsx
sed -i.bak "s/A modern, scalable full-stack boilerplate with React frontend, NestJS backend, and Docker containerization./$PROJECT_DESCRIPTION/g" apps/frontend/src/components/molecules/HeroSection.jsx
rm apps/frontend/src/components/molecules/HeroSection.jsx.bak

echo "  ✅ Updated frontend branding"

# Clean up template files
echo -e "\n${GREEN}🧹 Cleaning up template files...${NC}"
rm -f .github/template-*.md .github/template-config.yml
rm -f tools/scripts/template-setup.sh  # Remove this script itself
echo "  ✅ Template files removed"

# Initialize git if not already done
if [ ! -d .git ]; then
    echo -e "\n${GREEN}📦 Initializing Git repository...${NC}"
    git init
    git add .
    git commit -m "feat: initialize $PROJECT_NAME from Morpheus boilerplate

- Project: $PROJECT_NAME
- Description: $PROJECT_DESCRIPTION
- Author: $AUTHOR_NAME <$AUTHOR_EMAIL>
- Generated from: Morpheus Boilerplate"
    echo "  ✅ Git repository initialized"
fi

echo -e "\n${GREEN}🎉 Setup complete!${NC}"
echo -e "\n${YELLOW}📋 Summary:${NC}"
echo -e "  Project: ${PROJECT_NAME}"
echo -e "  Description: ${PROJECT_DESCRIPTION}"
echo -e "  Database: ${DB_NAME}"
echo -e "  Author: ${AUTHOR_NAME} <${AUTHOR_EMAIL}>"

echo -e "\n${BLUE}🚀 Next steps:${NC}"
echo -e "  1. Review and update .env files"
echo -e "  2. Install dependencies: ${GREEN}npm install${NC}"
echo -e "  3. Start development: ${GREEN}./tools/scripts/setup.sh${NC}"
echo -e "  4. Visit: ${GREEN}http://localhost:3000${NC}"

echo -e "\n${GREEN}Happy coding! 🎯${NC}"