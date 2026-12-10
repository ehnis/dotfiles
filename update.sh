#!/usr/bin/env bash
set -uo pipefail

if [ ! -f "./check" ]; then
  echo "Ошибка: перейди в cd ~/dotfiles!"
  exit 1
fi

CONFIG_DIRS=(
  "hypr"
  "waybar"
  "kitty"
  "rofi"
  "nvim"
  "fastfetch"
)

HOME_FILES=(
  ".zshrc"
  "malin.png"
  "wallpaper.jpg"
  "alex.png"
  "kirya.png"
)

echo "Critical step, do not terminate script now"

mkdir -p ./config ./home

for dir in "${CONFIG_DIRS[@]}"; do
  rm -rf "./config/$dir"
  if [ -e "$HOME/.config/$dir" ]; then
    cp -r "$HOME/.config/$dir" "./config/$dir"
  fi
done

find ./config -name ".git" -exec rm -rf {} + 2>/dev/null || true

for file in "${HOME_FILES[@]}"; do
  if [ -e "$HOME/$file" ]; then
    cp -f "$HOME/$file" "./home/$file"
  fi
done

pacman -Qqen > ./pkglist.txt || true
pacman -Qqem > ./pkglist-aur.txt || true

git add --all
echo "You can terminate now"

if git diff --cached --quiet; then
  echo "Изменений нет, пушить нечего."
  exit 0
fi

git status -s
echo "Enter commit name (Enter for default):"
read -r name

if [ -n "$name" ]; then
  git commit -m "$name"
else
  git commit -m "lil update"
fi

git push -u origin main
