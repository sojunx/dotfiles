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
defaults write com.apple.dock tilesize -int 48                     # icon size
defaults write com.apple.dock minimize-to-application -bool true   # minimize into app icon
defaults write com.apple.dock expose-group-apps -bool true         # group windows by app in Mission Control

# Keyboard (repeat speed takes effect after logout)
defaults write NSGlobalDomain KeyRepeat -int 2                     # fast repeat (UI min is 2)
defaults write NSGlobalDomain InitialKeyRepeat -int 15             # short delay before repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false # hold key = repeat, not accent popup
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false # no "." on double space
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false  # no smart quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false   # no smart dashes

# Trackpad (takes effect after logout)
# Write to both built-in and Magic Trackpad domains
trackpad() {
  defaults write com.apple.AppleMultitouchTrackpad "$@"
  defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad "$@"
}
trackpad Clicking -bool true                          # tap to click
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
trackpad FirstClickThreshold -int 0                   # light click pressure
trackpad ActuationStrength -int 0                     # silent clicking
trackpad TrackpadRightClick -bool true                # two-finger right click

# More Gestures
defaults write NSGlobalDomain AppleEnableSwipeNavigateWithScrolls -bool true # swipe between pages: 2 fingers
trackpad TrackpadThreeFingerDrag -bool false
trackpad TrackpadThreeFingerHorizSwipeGesditure -int 2  # swipe between Spaces: 3 fingers left/right
trackpad TrackpadThreeFingerVertSwipeGesture -int 2   # Mission Control / App Exposé: 3 fingers up/down
defaults write com.apple.dock showMissionControlGestureEnabled -bool true
defaults write com.apple.dock showAppExposeGestureEnabled -bool true
trackpad TrackpadTwoFingerFromRightEdgeSwipeGesture -int 3  # Notification Center: 2 fingers from right edge

# defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false  # uncomment to disable natural scrolling

# Finder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"       # list view
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"       # search current folder
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder _FXSortFoldersFirstOnDesktop -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder NewWindowTarget -string "PfHm"            # new windows open home folder
defaults write com.apple.finder FXRemoveOldTrashItems -bool true          # empty Trash items after 30 days
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true # no .DS_Store on network drives
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true     # no .DS_Store on USB drives

# Screenshots
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture disable-shadow -bool true

killall Dock Finder SystemUIServer

echo "Done. Log out and back in for keyboard/trackpad settings."