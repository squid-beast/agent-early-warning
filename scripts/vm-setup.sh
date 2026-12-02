#!/usr/bin/env bash
# Run ON the VM as ubuntu. Installs docker, uv, node, Claude Code, gh; clones the repo.
set -euo pipefail
sudo apt-get update -q && sudo apt-get install -y -q git make curl tmux jq python3 build-essential unzip
curl -fsSL https://get.docker.com | sudo sh && sudo usermod -aG docker ubuntu
curl -LsSf https://astral.sh/uv/0.12.3/install.sh | sh
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash - && sudo apt-get install -y -q nodejs
sudo npm install -g @anthropic-ai/claude-code
(type -p wget >/dev/null || sudo apt-get install -y wget) && sudo mkdir -p -m 755 /etc/apt/keyrings \
 && wget -qO- https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null \
 && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null \
 && sudo apt-get update -q && sudo apt-get install -y -q gh
echo 'export PATH=$HOME/.local/bin:$PATH' >> ~/.bashrc
git config --global user.name "squid-beast" && git config --global user.email "lohithkumarneerukonda@gmail.com"
echo "Now: newgrp docker; gh auth login; export ANTHROPIC_API_KEY=...; see overnight/README.md"
