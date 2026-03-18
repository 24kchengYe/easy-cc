#!/bin/bash
# Easy CC - Uninstaller for Bash/Zsh
# Removes 'cc' alias from shell config

remove_alias() {
    local rc_file="$1"
    if [ ! -f "$rc_file" ]; then return; fi
    if ! grep -q 'alias cc=' "$rc_file"; then
        echo "[Easy CC] No 'cc' alias found in $rc_file. Skipping."
        return
    fi
    sed -i '/# Easy CC/d;/alias cc="claude --dangerously-skip-permissions"/d' "$rc_file"
    echo "[Easy CC] Removed 'cc' alias from $rc_file"
}

[ -f "$HOME/.bashrc" ] && remove_alias "$HOME/.bashrc"
[ -f "$HOME/.zshrc" ] && remove_alias "$HOME/.zshrc"

echo "[Easy CC] Done! Restart your terminal for changes to take effect."
