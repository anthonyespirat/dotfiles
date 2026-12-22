#!/usr/bin/env bash
# Usage: ./install.sh          every step, in order
#        ./install.sh 5 6      only these steps
set -euo pipefail

REPO=git@github.com:anthonyespirat/dotfiles.git
DOTFILES="$HOME/dotfiles"

SHELL_PKGS=(cachyos-fish-config stow ripgrep jq socat btop htop ddcutil evtest)
DESKTOP_PKGS=(
  umbriel noctalia noctalia-greeter polkit-gnome luciole gvfs-smb
  wl-clipboard wtype bibata-cursor-theme ttf-meslo-nerd
)
APP_PKGS=(
  ghostty helium-browser-bin claude-desktop vesktop-bin easyeffects lsp-plugins
  proton-vpn-gtk-app proton-vpn-cli plezy mpv amule mission-center
)
AUR_PKGS=(vicinae-bin handy-bin orca-ide-bin visual-studio-code-bin antra-bin win2xcur)
STOW_PKGS=(fish ghostty umbriel noctalia easyeffects vicinae opencode claude)

TITLES=(
  [1]="Git, GitHub CLI and OpenSSH (with a full system update)"
  [2]="GitHub login and SSH key"
  [3]="Clone the dotfiles"
  [4]="Fish and CLI tools"
  [5]="Desktop"
  [6]="Apps"
  [7]="AUR packages"
  [8]="Back up existing configs, then link the dotfiles"
  [9]="System config and services"
)

step_1() { sudo pacman -Syu --needed git github-cli openssh; }

step_2() {
  if gh auth status --hostname github.com >/dev/null 2>&1; then
    echo "Already logged in."
  else
    # gh offers to generate the SSH key and uploads it
    gh auth login --hostname github.com --git-protocol ssh --web
  fi
}

step_3() {
  [[ -d $DOTFILES/.git ]] || git clone "$REPO" "$DOTFILES"
  git -C "$DOTFILES" submodule update --init
}

step_4() {
  sudo pacman -S --needed "${SHELL_PKGS[@]}"
  if [[ $(getent passwd "$USER" | cut -d: -f7) != */fish ]]; then
    chsh -s /usr/bin/fish
  fi
}

step_5() { sudo pacman -S --needed "${DESKTOP_PKGS[@]}"; }

step_6() { sudo pacman -S --needed "${APP_PKGS[@]}"; }

step_7() {
  sudo pacman -S --needed paru yay
  paru -S --needed "${AUR_PKGS[@]}"
}

step_8() {
  local backup pkg file target
  backup="$HOME/.dotfiles-backup/$(date +%Y-%m-%d_%H%M%S)"
  cd "$DOTFILES"
  # Real directories, or stow links the whole folder and apps write private files into the repo
  mkdir -p ~/.claude ~/.config/{fish,opencode} ~/.local/share/{applications,easyeffects/output}

  for pkg in "${STOW_PKGS[@]}"; do
    while IFS= read -r -d '' file; do
      target="$HOME/$file"
      [[ -e $target || -L $target ]] || continue
      [[ $(readlink -m "$target") == "$(readlink -m "$DOTFILES")"/* ]] && continue
      mkdir -p "$backup/$(dirname "$file")"
      mv "$target" "$backup/$file"
      echo "Backed up ~/$file to $backup"
    done < <(find "$pkg" \( -type f -o -type l \) -printf '%P\0')
  done

  stow -t "$HOME" "${STOW_PKGS[@]}"
}

step_9() {
  if ! sudo cmp -s "$DOTFILES/system/greetd.toml" /etc/greetd/config.toml; then
    sudo install -b -Dm644 "$DOTFILES/system/greetd.toml" /etc/greetd/config.toml
  fi
  # ddcutil needs the i2c bus to control external monitors
  echo i2c-dev | sudo tee /etc/modules-load.d/i2c-dev.conf >/dev/null
  sudo usermod -aG i2c "$USER"

  sudo systemctl enable --now ufw bluetooth
  # --force replaces another display manager; no --now, it would kill the current session
  sudo systemctl enable --force greetd
  systemctl --user is-enabled --quiet easyeffects ||
    systemctl --user enable "$DOTFILES/system/easyeffects.service"
  echo "Reboot to finish."
}

((EUID != 0)) || { echo "Run as your user, not root." >&2; exit 1; }
command -v pacman >/dev/null || { echo "pacman not found: CachyOS/Arch only." >&2; exit 1; }

steps=("$@")
((${#steps[@]})) || steps=("${!TITLES[@]}")
for n in "${steps[@]}"; do
  [[ $n =~ ^[1-9]$ ]] || { echo "Unknown step: $n (1-9)" >&2; exit 1; }
done

trap 'echo "Step $n failed. Fix it, then run: $0 $n" >&2' ERR
set -E
for n in "${steps[@]}"; do
  printf '\n==> Step %s: %s\n' "$n" "${TITLES[n]}"
  read -rp "Run it? [Y/n] " answer
  [[ $answer =~ ^[Nn] ]] && { echo "Skipped."; continue; }
  "step_$n"
done
