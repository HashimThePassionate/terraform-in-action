#!/usr/bin/env bash
set -euo pipefail

# 1. Install OpenTofu
curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh -o /tmp/install-opentofu.sh
chmod +x /tmp/install-opentofu.sh
sudo /tmp/install-opentofu.sh --install-method deb
rm -f /tmp/install-opentofu.sh

# 2. Install awslocal and tflocal cleanly
pipx ensurepath
pipx install awscli-local
pipx install terraform-local

# 3. Create tofulocal alias for OpenTofu + LocalStack
if ! grep -q "alias tofulocal=" ~/.bashrc; then
  echo 'alias tofulocal="TF_CMD=tofu tflocal"' >> ~/.bashrc
fi

echo "Setup complete! Open a new terminal or run: source ~/.bashrc"