#!/usr/bin/env bash
set -e

REPO_DIR="/var/www/linux-web-server-deployment"

echo "[*] Changing directory to ${REPO_DIR}"
cd "$REPO_DIR"

echo "[*] Pulling latest changes from git..."
git pull origin main

echo "[*] Activating virtual environment..."
source venv/bin/activate

echo "[*] Installing Python dependencies..."
pip install -r apps/flask-app/requirements.txt

echo "[*] Restarting Flask service..."
sudo systemctl restart flask-app.service

echo "[*] Reloading Nginx..."
sudo systemctl reload nginx

echo "[*] Deployment complete."
