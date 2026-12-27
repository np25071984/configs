#!/bin/sh
# Applies my KDE Plasma 6 preferences. Log out and back in for all of them to take effect.

# Keyboard: English and Russian layouts, Caps Lock switches between them
kwriteconfig6 --file kxkbrc --group Layout --key Use true
kwriteconfig6 --file kxkbrc --group Layout --key LayoutList us,ru
kwriteconfig6 --file kxkbrc --group Layout --key Options grp:caps_toggle
kwriteconfig6 --file kxkbrc --group Layout --key ResetOldOptions true

# Sound: no system sounds, bell or volume-change feedback
kwriteconfig6 --file kdeglobals --group Sounds --key Enable false
kwriteconfig6 --file kaccessrc --group Bell --key SystemBell false
kwriteconfig6 --file plasmaparc --group General --key AudioFeedback false

# Animations: faster
kwriteconfig6 --file kdeglobals --group KDE --key AnimationDurationFactor 0.17677669529663687

# Desktops: 3 in one row
kwriteconfig6 --file kwinrc --group Desktops --key Number 3
kwriteconfig6 --file kwinrc --group Desktops --key Rows 1

# Night Light: on, warmer at night
kwriteconfig6 --file kwinrc --group NightColor --key Active true
kwriteconfig6 --file kwinrc --group NightColor --key Mode DarkLight
kwriteconfig6 --file kwinrc --group NightColor --key NightTemperature 5700

# Dolphin: no menu bar
kwriteconfig6 --file dolphinrc --group MainWindow --key MenuBar Disabled

# Konsole: my profile (from this repo), fixed window size
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile "My Kubuntu.profile"
kwriteconfig6 --file konsolerc --group KonsoleWindow --key RememberWindowSize false

# Panel: not floating
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript \
  'panels().forEach(function (p) { p.floating = false; });'

qdbus6 org.kde.KWin /KWin reconfigure
