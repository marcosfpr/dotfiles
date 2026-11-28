#!/usr/bin/env fish
function fast_cursor_macos
    defaults write -g InitialKeyRepeat -int 12
    defaults write -g KeyRepeat -int 1
    defaults write -g ApplePressAndHoldEnabled -bool false
end
