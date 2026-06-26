#!/bin/bash
set -e

echo "=========================================================="
echo "Initializing Account-Wide Codespaces Multica Runtime..."
echo "=========================================================="

echo "Installing tmux for detached daemon runs..."
sudo apt-get update && sudo apt-get install -y tmux screen

echo "Installing Multica CLI..."
# Attempt to install Multica CLI using a standard curl script.
curl -fsSL https://raw.githubusercontent.com/multica-io/multica/main/install.sh | bash || {
  echo "Warning: Automated install script failed. Please install the CLI manually."
}

echo "=========================================================="
echo "Dotfiles Installed!"
echo "Remember to authenticate the daemon using 'multica login'"
echo "and run 'tmux new-session -d -s multica \"multica daemon start\"'."
echo "=========================================================="
