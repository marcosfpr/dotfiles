function enable_dock
    defaults write com.apple.dock autohide -bool false
    defaults delete com.apple.dock autohide-delay
    defaults delete com.apple.dock autohide-time-modifier
    defaults write com.apple.dock tilesize -int 48
end
