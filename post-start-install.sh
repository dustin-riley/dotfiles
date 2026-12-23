#!/bin/bash
set -euo pipefail

# Runs at the end of VantaInc/obsidian's .devcontainer/lifecycle/post-start.sh
# after EFS has mounted at $EFS_MOUNT_POINT (e.g. /efs-home).
#
# Why this exists:
# 1. Calling Vanta's default-post-install-efs-hook symlinks ~/.claude,
#    ~/.claude.json, ~/.config/gh, ~/.config/pup, ~/.cursor, ~/.cursor-server,
#    and ~/.codex/auth.json onto EFS so Claude Code, Codex, gh, and pup logins
#    persist across Ona instances.
# 2. Because default-post-install-efs-hook replaces ~/.claude and ~/.config/gh
#    with EFS symlinks, we re-stow the claude and gh packages afterwards so
#    personal dotfiles (settings.json, statusline, gh/config.yml) stay linked
#    inside the EFS-backed directories instead of being wiped out.

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
EFS_DIR="${EFS_MOUNT_POINT:-}"

if [ -z "$EFS_DIR" ] || [ ! -d "$EFS_DIR" ]; then
    exit 0
fi

DEFAULT_HOOK="/workspaces/obsidian/.devcontainer/bin/default-post-install-efs-hook"
if [ -x "$DEFAULT_HOOK" ]; then
    "$DEFAULT_HOOK"
else
    for segment in .claude .claude.json .config/gh .config/pup .cursor .cursor-server; do
        if [ -e "$HOME/$segment" ] || [ -L "$HOME/$segment" ]; then
            rm -rf "${HOME:?}/$segment"
        fi
        case "$segment" in
            *.json) : ;;
            *) mkdir -p "$EFS_DIR/$segment" ;;
        esac
        mkdir -p "$(dirname "$HOME/$segment")"
        ln -s "$EFS_DIR/$segment" "$HOME/$segment" || true
    done

    if [ -L "$HOME/.codex" ] && [ "$(readlink "$HOME/.codex")" = "$EFS_DIR/.codex" ]; then
        rm -f "$HOME/.codex"
    fi
    mkdir -p "$HOME/.codex" "$EFS_DIR/.codex"
    if [ -f "$HOME/.codex/auth.json" ] && [ ! -L "$HOME/.codex/auth.json" ]; then
        mv "$HOME/.codex/auth.json" "$EFS_DIR/.codex/auth.json"
    fi
    rm -f "$HOME/.codex/auth.json"
    ln -s "$EFS_DIR/.codex/auth.json" "$HOME/.codex/auth.json"
fi

# Re-stow claude and gh into the EFS-backed ~/.claude and ~/.config/gh.
if command -v stow &>/dev/null; then
    for pkg in claude gh; do
        while IFS= read -r -d '' src; do
            target="$HOME/${src#$DOTFILES/$pkg/}"
            if [ -f "$target" ] && [ ! -L "$target" ] && ! [ "$target" -ef "$src" ]; then
                mv "$target" "$target.bak"
            fi
        done < <(find "$DOTFILES/$pkg" -mindepth 1 -type f -print0)
    done
    cd "$DOTFILES"
    stow -t ~ claude gh
fi
