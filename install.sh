#!/bin/bash
set -e
DOTFILES="$HOME/dotfiles"

# Install homebrew
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# Install Brewfile
brew bundle --file="$DOTFILES/Brewfile"

# compinit refuses group-writable completion dirs ("insecure directories")
chmod g-w "$(brew --prefix)/share"

# Symlink the repo's dotfiles into ~ (repo root is the stow package)
# --no-folding: link files, not whole dirs like ~/.config
# Non-dotfiles (Brewfile, install.sh, ...) are skipped via .stow-local-ignore
stow --no-folding -d "$DOTFILES" -t "$HOME" .

# Dock
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mru-spaces -bool false  # keep Spaces in fixed order

# Finder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"       # list view
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"       # search current folder
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Screenshots
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture disable-shadow -bool true

killall Dock Finder SystemUIServer

echo "Done"