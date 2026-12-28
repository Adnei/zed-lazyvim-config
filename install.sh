#!/usr/bin/env bash
# Install the LazyVim-style Zed configuration on this machine.
#
# Usage:
#   ./install.sh               copy the config files into the Zed config dir
#   ./install.sh --link        symlink them instead (edits stay in this repo)
#   ./install.sh --no-settings install keymap + tasks only, keep this machine's settings.json
#   ./install.sh --dry-run     show what would happen without touching anything
#
# Existing files are backed up to <file>.bak-<timestamp> before being replaced.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/config"
MODE="copy"
FILES=(keymap.json tasks.json settings.json)
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --link) MODE="link" ;;
    --no-settings) FILES=(keymap.json tasks.json) ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help) sed -n '2,11p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

# Zed reads its config from ~/.config/zed on Linux and macOS
# (or $XDG_CONFIG_HOME/zed when that variable is set).
DEST_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zed"

run() {
  if [ "$DRY_RUN" -eq 1 ]; then echo "[dry-run] $*"; else "$@"; fi
}

echo "Source:      $SRC_DIR"
echo "Destination: $DEST_DIR"
echo "Mode:        $MODE"
echo

run mkdir -p "$DEST_DIR"
STAMP="$(date +%Y%m%d-%H%M%S)"

for f in "${FILES[@]}"; do
  src="$SRC_DIR/$f"
  dest="$DEST_DIR/$f"

  # Already linked to this repo: nothing to do.
  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "ok       $f (already linked)"
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    run mv "$dest" "$dest.bak-$STAMP"
    echo "backup   $f -> $f.bak-$STAMP"
  fi

  if [ "$MODE" = "link" ]; then
    run ln -s "$src" "$dest"
    echo "linked   $f"
  else
    run cp "$src" "$dest"
    echo "copied   $f"
  fi
done

echo
# Optional dependency check
if ! command -v lazygit >/dev/null 2>&1; then
  echo "NOTE: 'lazygit' was not found in PATH. <space>gg / <space>gl / <space>gS need it."
  echo "      Install it: https://github.com/jesseduffield/lazygit#installation"
fi
if ! command -v zed >/dev/null 2>&1 && ! command -v zeditor >/dev/null 2>&1; then
  echo "NOTE: Zed CLI not found in PATH (that's fine if Zed is installed another way)."
fi

echo "Done. Zed reloads these files automatically; no restart needed."
