# Codespaces Dotfiles for Multica Agent Runtime

This repository contains the GitHub Codespaces dotfiles configuration for initializing the Multica agent runtime in any repository on your account.

## Setup Instructions

1. Ensure this repository is named `dotfiles` and is public (or you have access enabled for private dotfiles).
2. Go to your personal GitHub Settings -> **Codespaces** -> **Dotfiles**.
3. Select this `dotfiles` repository and enable it.

Every time you spin up a new Codespace for any repository, GitHub will automatically run the `install.sh` script, which installs the `multica` CLI and `tmux`.

## Running the Daemon

Once inside your Codespace, simply run:
```bash
multica login
tmux new-session -d -s multica "multica daemon start"
```
Your Multica agents will then be able to connect and work within your Codespace!
