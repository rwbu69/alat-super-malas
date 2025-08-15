#!/bin/bash

# === Settings ===
BACKUP_DIR="$HOME/Github/config-ricing/" # Where you store the backup (must be a git repo)
GIT_REPO="$BACKUP_DIR"
COMMIT_MSG="Ricing update - $(date '+%Y-%m-%d %H:%M:%S')"

# === Make sure backup dir exists ===
mkdir -p "$BACKUP_DIR"

# === Copy configs ===
echo "📂 Copying configs..."

# Picom
if [[ -f ~/.config/picom.conf ]]; then
  cp ~/.config/picom.conf "$BACKUP_DIR"/
  echo "✅ Picom config copied."
fi

# Polybar
if [[ -d ~/.config/polybar ]]; then
  rsync -a --delete ~/.config/polybar/ "$BACKUP_DIR/polybar/"
  echo "✅ Polybar config copied."
fi

# i3
if [[ -d ~/.config/i3 ]]; then
  rsync -a --delete ~/.config/i3/ "$BACKUP_DIR/i3/"
  echo "✅ i3 config copied."
fi

# Rofi
if [[ -d ~/.config/rofi ]]; then
  rsync -a --delete ~/.config/rofi/ "$BACKUP_DIR/rofi/"
  echo "✅ Rofi config copied."
fi

# Fonts (user fonts)
if [[ -d ~/.local/share/fonts ]]; then
  rsync -a --delete ~/.local/share/fonts/ "$BACKUP_DIR/fonts/"
  echo "✅ Fonts copied."
fi

echo "📦 All files copied to $BACKUP_DIR"

# === Git commit & push ===
cd "$GIT_REPO" || exit
git add .
git commit -m "$COMMIT_MSG"
git push

echo "🚀 Backup pushed to GitHub."
