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

# Symlink every package (zsh/, git/, ...) into ~
# --no-folding: link files, not whole dirs like ~/.config
cd "$DOTFILES"
pkgs=(*/)
stow --no-folding -t "$HOME" "${pkgs[@]%/}"

# Dock
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mru-spaces -bool false  # keep Spaces in fixed order

# Finder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"       # list view
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"       # search current folder
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Keyboard (needs logout)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# Trackpad: tap to click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# Screenshots
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture disable-shadow -bool true

killall Dock Finder SystemUIServer

echo "Done"