#!/bin/bash
# run-gitea.sh - Clone, build, and run Gitea locally
# Task 01 - PearlThoughts DevOps Internship

set -e

# Go must be in PATH
export PATH=$PATH:/usr/local/go/bin

# Clone
echo "[1/4] Cloning Gitea..."
if [ ! -d "gitea" ]; then
  git clone https://github.com/go-gitea/gitea.git
fi
cd gitea

# Frontend build
echo "[2/4] Installing frontend dependencies..."
pnpm install

echo "[3/4] Building frontend assets..."
make frontend

# Backend build
echo "[4/4] Building Gitea binary..."
TAGS="bindata" make build

echo ""
echo "================================================"
echo " Gitea built successfully!"
echo " Starting Gitea on http://localhost:3000"
echo "================================================"

./gitea web
