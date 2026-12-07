#!/usr/bin/env bash
set -euo pipefail

# 1. Install pipx, python3-venv, and jq from Ubuntu apt (fast, no source compile)
sudo apt-get update
sudo apt-get install -y --no-install-recommends pipx python3-venv jq
sudo rm -rf /var/lib/apt/lists/*

# 2. Install awslocal and tflocal
pipx ensurepath
pipx install awscli-local
pipx install terraform-local

echo "Setup complete! Open a new terminal or run: source ~/.bashrc"