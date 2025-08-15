#!/bin/bash

# === CONFIG ===
LOG_DIR="$HOME/logs/maintain"
LOG_FILE="$LOG_DIR/maintain-$(date '+%Y-%m-%d_%H-%M-%S').log"

# === PREPARE LOG DIR ===
mkdir -p "$LOG_DIR"

# === BEGIN LOGGING ===
exec > >(tee -a "$LOG_FILE") 2>&1

echo "=== System Maintenance - $(date) ==="
echo

echo "🔄 Updating system with Pacman..."
sudo pacman -Syu --noconfirm

echo
echo "🧪 Checking and updating AUR packages with yay..."
yay -Syu --noconfirm

echo
echo "🧹 Cleaning pacman cache (keeping 2 versions)..."
sudo paccache -rk2

echo
echo "🧼 Cleaning yay build cache..."
yay -Sc --noconfirm

echo
echo "🧯 Removing orphaned packages..."
orphans=$(pacman -Qdtq)
if [[ -n "$orphans" ]]; then
  echo "Found orphans:"
  echo "$orphans"
  sudo pacman -Rns --noconfirm $orphans
else
  echo "✅ No orphaned packages found."
fi

echo
echo "✅ Maintenance complete at $(date)"
echo "📝 Log saved to: $LOG_FILE"
