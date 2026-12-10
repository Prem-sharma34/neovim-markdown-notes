#!/usr/bin/env bash

# ============================================================================
# Neovim setup installer
# Lightweight editor + notes workflow.
# ============================================================================

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

say() { printf '%b\n' "$*"; }

say "=========================================="
say "  Neovim Setup Installer"
say "=========================================="

# --- Dependency checks -------------------------------------------------------
if ! command -v nvim >/dev/null 2>&1; then
  say "${RED}Error: Neovim is not installed.${NC}"
  say "Install Neovim 0.12+ first: https://github.com/neovim/neovim/releases"
  exit 1
fi

NVIM_VERSION=$(nvim --version | head -n1 | grep -oP '\d+\.\d+' | head -n1)
REQUIRED_VERSION="0.12"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$NVIM_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
  say "${RED}Error: Neovim $REQUIRED_VERSION or newer is required (found $NVIM_VERSION).${NC}"
  exit 1
fi
say "${GREEN}✓ Neovim $NVIM_VERSION${NC}"

for dep in git rg fzf tree-sitter curl tar; do
  if ! command -v "$dep" >/dev/null 2>&1; then
    say "${YELLOW}⚠ Missing optional/required tool: $dep${NC}"
  fi
done

if ! command -v cc >/dev/null 2>&1 && ! command -v gcc >/dev/null 2>&1; then
  say "${YELLOW}⚠ No C compiler found. Treesitter parsers may fail to build.${NC}"
fi

# --- Backup existing config --------------------------------------------------
NVIM_CONFIG_DIR="$HOME/.config/nvim"
BACKUP_DIR="$HOME/.config/nvim.backup.$(date +%Y%m%d-%H%M%S)"

if [ -d "$NVIM_CONFIG_DIR" ]; then
  say "${YELLOW}Existing Neovim config found.${NC}"
  read -r -p "Back up and replace it? (y/n): " -n 1 reply
  echo
  if [[ ! $reply =~ ^[Yy]$ ]]; then
    say "Installation cancelled."
    exit 0
  fi
  mv "$NVIM_CONFIG_DIR" "$BACKUP_DIR"
  say "${GREEN}✓ Backup: $BACKUP_DIR${NC}"
fi

mkdir -p "$NVIM_CONFIG_DIR"

# --- Install config ----------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -f "$SCRIPT_DIR/init.lua" ] || [ ! -d "$SCRIPT_DIR/lua" ]; then
  say "${RED}Error: init.lua or lua/ not found next to this script.${NC}"
  exit 1
fi

cp "$SCRIPT_DIR/init.lua" "$NVIM_CONFIG_DIR/init.lua"
cp -r "$SCRIPT_DIR/lua" "$NVIM_CONFIG_DIR/lua"
say "${GREEN}✓ Configuration installed to $NVIM_CONFIG_DIR${NC}"

# --- Notes directory ---------------------------------------------------------
NOTES_DIR="$HOME/notes"
mkdir -p "$NOTES_DIR/daily"
say "${GREEN}✓ Notes directory: $NOTES_DIR${NC}"

if [ ! -f "$NOTES_DIR/welcome.md" ]; then
  cat > "$NOTES_DIR/welcome.md" <<'EOF'
# Welcome

This is your notes directory. Useful keys (leader is Space):

- `Space + n + n` new note
- `Space + n + d` daily note
- `Space + n + f` find notes
- `Space + n + g` search note contents
- `Space + m + t` toggle a task checkbox

Coding:

- `Space + f + f` find files
- `Space + f + g` search project
- `Space + e` toggle the file sidebar
- `Space + E` reveal the current file in the sidebar
- `gd` go to definition (when an LSP server is attached)
- `K` hover documentation
- `Space + r + n` rename symbol
- `Space + c + a` code action
- `Space + c + f` format buffer

Language servers are not installed automatically. Install what you use:

```
:MasonInstall lua-language-server
:MasonInstall pyright
:MasonInstall typescript-language-server
:MasonInstall gopls
:MasonInstall rust-analyzer
:MasonInstall clangd
```

Run `:checkhealth` if something looks wrong.
EOF
  say "${GREEN}✓ Welcome note created${NC}"
fi

say ""
say "${GREEN}Installation complete.${NC}"
say "First launch installs plugins and treesitter parsers."
say "Run: nvim"
