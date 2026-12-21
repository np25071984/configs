#!/bin/sh
# Applies my macOS preferences. Log out and back in for all of them to take effect.

# Keyboard: F1-F12 act as standard function keys
defaults write -g com.apple.keyboard.fnState -bool true

# Typing: no automatic corrections or substitutions
defaults write -g NSAutomaticCapitalizationEnabled -bool false
defaults write -g NSAutomaticDashSubstitutionEnabled -bool false
defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write -g NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false

# Scrolling: turn off "natural" direction
defaults write -g com.apple.swipescrolldirection -bool false

# Appearance: switch between light and dark automatically
defaults write -g AppleInterfaceStyleSwitchesAutomatically -bool true

# Sound: mute alerts
defaults write -g com.apple.sound.beep.volume -float 0

# Dock: hide automatically, keep Spaces in a fixed order
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock mru-spaces -bool false

# Finder: list view
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv

# Menu bar clock: hide the day of the week
defaults write com.apple.menuextra.clock ShowDayOfWeek -bool false

killall Dock Finder
