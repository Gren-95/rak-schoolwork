# macOS Setup Notes

Commands that make macOS lighter in a test virtual machine, from [osx-optimizer](https://github.com/sickcodes/osx-optimizer).

## Speed and appearance

Turns off search indexing, animations, transparency and the login picture.

```bash
mdutil -i off -a
nvram boot-args="serverperfmode=1 $(nvram boot-args 2>/dev/null | cut -f 2-)"
defaults write /Library/Preferences/com.apple.loginwindow DesktopPicture ""
defaults write com.apple.Accessibility DifferentiateWithoutColor -int 1
defaults write com.apple.Accessibility ReduceMotionEnabled -int 1
defaults write com.apple.universalaccess reduceMotion -int 1
defaults write com.apple.universalaccess reduceTransparency -int 1
defaults write com.apple.loginwindow TALLogoutSavesState -bool false
```

## Turn off updates

**Only for a test machine.** This also stops security updates.

```bash
defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool false
defaults write com.apple.SoftwareUpdate AutomaticCheckEnabled -bool false
defaults write com.apple.commerce AutoUpdate -bool false
defaults write com.apple.commerce AutoUpdateRestartRequired -bool false
defaults write com.apple.SoftwareUpdate ConfigDataInstall -int 0
defaults write com.apple.SoftwareUpdate CriticalUpdateInstall -int 0
defaults write com.apple.SoftwareUpdate ScheduleFrequency -int 0
defaults write com.apple.SoftwareUpdate AutomaticDownload -int 0
```

## Turn off login and screen lock

**Only for a test machine.** Anyone can then use the computer without a password.

```bash
defaults write com.apple.loginwindow autoLoginUser -bool true
defaults write com.apple.loginwindow DisableScreenLock -bool true
```
