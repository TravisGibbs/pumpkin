#!/bin/bash
set -euo pipefail

INSTALL_DIR="${HOME}/.pumpkin/bin"
mkdir -p "$INSTALL_DIR"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/claude-tasks" "$INSTALL_DIR/claude-tasks"
chmod +x "$INSTALL_DIR/claude-tasks"

# Add to PATH
SHELL_RC=""
case "${SHELL:-/bin/bash}" in
    */zsh)  SHELL_RC="$HOME/.zshrc" ;;
    */bash) SHELL_RC="$HOME/.bashrc" ;;
    *)      SHELL_RC="$HOME/.profile" ;;
esac

if [ -n "$SHELL_RC" ] && ! grep -qF ".pumpkin/bin" "$SHELL_RC" 2>/dev/null; then
    echo "" >> "$SHELL_RC"
    echo "# pumpkin" >> "$SHELL_RC"
    echo "export PATH=\"$INSTALL_DIR:\$PATH\"" >> "$SHELL_RC"
fi

echo "Installed claude-tasks to $INSTALL_DIR"
echo "Run: claude-tasks"
