#!/bin/bash

# Navigate to project directory
cd ~/profile-page

# Pull latest changes
git reset --hard HEAD
git pull origin master

# Rebuild with fresh base images and restart the Docker container
docker compose build --pull
docker compose up -d

# Display status
docker compose ps
