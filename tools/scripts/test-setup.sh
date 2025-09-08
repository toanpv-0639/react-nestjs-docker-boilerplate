#!/bin/bash

# Test script for Morpheus Boilerplate
echo "🧪 Testing Morpheus Boilerplate setup..."

# Check if required commands are available
echo "🔍 Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed"
    exit 1
fi
echo "✅ Docker is available"

if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed"
    exit 1
fi
echo "✅ Node.js is available"

# Validate Docker Compose configuration
echo "📋 Validating Docker Compose configuration..."
if docker compose config > /dev/null 2>&1; then
    echo "✅ Docker Compose configuration is valid"
else
    echo "❌ Docker Compose configuration has errors"
    exit 1
fi

# Check if ports are available
echo "🔌 Checking if required ports are available..."
if lsof -Pi :3000 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Port 3000 is already in use"
fi

if lsof -Pi :3001 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Port 3001 is already in use"
fi

if lsof -Pi :5432 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Port 5432 is already in use"
fi

if lsof -Pi :6379 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  Port 6379 is already in use"
fi

# Test building images (without starting)
echo "🏗️  Testing Docker image builds..."
if docker compose build --dry-run > /dev/null 2>&1; then
    echo "✅ Docker images can be built successfully"
else
    echo "❌ Docker image build test failed"
fi

echo ""
echo "🎉 Setup test completed!"
echo ""
echo "To start the development environment:"
echo "  ./tools/scripts/setup.sh"
echo ""
echo "Or manually:"
echo "  docker compose up --build"