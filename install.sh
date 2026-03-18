#!/bin/bash
# Easy CC - One-click installer for Bash/Zsh
# Adds 'cc' alias to launch Claude Code with --dangerously-skip-permissions

ALIAS_LINE='alias cc="claude --dangerously-skip-permissions"'
COMMENT='# Easy CC - Claude Code quick launch (skip permissions)'

install_alias() {
    local rc_file="$1"
    if [ -f "$rc_file" ] && grep -q 'alias cc=' "$rc_file"; then
        echo "[Easy CC] 'cc' alias already exists in $rc_file. Skipping."
        return
    fi
    echo "" >> "$rc_file"
    echo "$COMMENT" >> "$rc_file"
    echo "$ALIAS_LINE" >> "$rc_file"
    echo "[Easy CC] Added 'cc' alias to $rc_file"
}

# Detect shell and install
if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = */zsh ]; then
    install_alias "$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [ "$SHELL" = */bash ]; then
    install_alias "$HOME/.bashrc"
else
    # Fallback: install to both if they exist
    [ -f "$HOME/.bashrc" ] && install_alias "$HOME/.bashrc"
    [ -f "$HOME/.zshrc" ] && install_alias "$HOME/.zshrc"
fi

echo "[Easy CC] Done! Restart your terminal or run 'source ~/.bashrc' (or ~/.zshrc) to use 'cc'."
