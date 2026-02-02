#!/usr/bin/env bash

# Ensure home setup
OPENCLAW_HOME=${OPENCLAW_HOME:-"$HOME/.openclaw-sandbox"}
home_mount="$OPENCLAW_HOME/home"
config_mount="$OPENCLAW_HOME/config"
workspace_mount="$OPENCLAW_HOME/workspace"
brew_mount="$OPENCLAW_HOME/brew"
mkdir -p $home_mount
mkdir -p $config_mount
mkdir -p $workspace_mount
mkdir -p $brew_mount

# Pre-create a symlink in the mounted brew bin dir
mkdir -p $brew_mount/bin
ln -s /home/linuxbrew/.linuxbrew/Homebrew/bin/brew $brew_mount/bin/brew 2>/dev/null

docker run --rm -it \
    --name openclaw \
    -e HOME=/home/node \
    -e TERM=xterm-256color \
    -v $home_mount:/home/node \
    -v $config_mount:/home/node/.openclaw \
    -v $workspace_mount:/home/node/.openclaw/workspace \
    -v $brew_mount/Cellar:/home/linuxbrew/.linuxbrew/Cellar \
    -v $brew_mount/Caskroom:/home/linuxbrew/.linuxbrew/Caskroom \
    -v $brew_mount/bin:/home/linuxbrew/.linuxbrew/bin \
    -e GITHUB_TOKEN=$GITHUB_PUBLIC_READ_ONLY_TOKEN \
    --add-host=host.docker.internal:host-gateway \
    --cap-drop=ALL \
    -p 18789:18789 \
    openclaw:unified $@
