# Task 01 - Gitea Self-Hosted Setup
## PearlThoughts DevOps Internship

## What I Did
- Cloned Gitea source from github.com/go-gitea/gitea
- Installed Go 1.27, Node.js 22, pnpm
- Built frontend (pnpm install + make frontend)
- Built backend (TAGS="bindata" make build)
- Verified Gitea running at http://localhost:3000

## Scripts
- setup.sh — installs all dependencies
- run-gitea.sh — clones, builds, starts Gitea

## Issues Faced
- pnpm v11 requires Node.js 22 (Node 20 fails)
- Must keep Gitea running in separate terminal while pushing

## What I Learned
- Gitea is a self-hosted Git service written in Go
- Building from source requires frontend + backend builds
- bindata tag embeds static assets into the binary
