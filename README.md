# configs

Common settings I use across all my machines. Paths mirror the home directory, so each file belongs at the same path under `~`. `.bashrc` and `.zshrc` hold only my own additions: append them to the existing files instead of replacing them.

- `.bashrc`: Bash prompt and settings, on Linux
- `.zshrc`: Zsh prompt, on macOS
- `.gitconfig`: Git
- `.vimrc`: Vim
- `.tmux.conf`: tmux
- `.claude/CLAUDE.md`: global Claude Code instructions
- `.claude/settings.json`: Claude Code settings. Claude Code rewrites this file itself, so merge these keys into the existing file instead of replacing it. `autoMode` is per machine and stays out of this repo.
- `.claude/statusline.sh`: Claude Code status line, used by `settings.json`; needs `jq`
- `macos.sh`: macOS preferences; run it once on a new Mac instead of copying it
- `kde.sh`: KDE Plasma preferences; run it once on a new Linux machine with Plasma instead of copying it
- `.local/share/konsole/Nikolai.profile`: Konsole profile, on Linux; `kde.sh` makes it the default

## Firefox settings

Apply these in every Firefox profile:

- Linux only: in `about:keyboard`, clear the screenshot shortcut (Ctrl+Shift+S). I use it on translate.google.com to swap the languages.

## Instructions for AI agents

Follow these steps to set up a new machine for me: first the section for its system, then "Both systems". Clone this repo to `~/Projects/configs` as soon as `~/Projects` exists. If a step needs my password, a permission or a click you cannot make, ask me to do it. At the end, list anything you skipped.

### macOS

1. Set up `~/Projects`, where all my projects live. It is a link to a separate volume with case-sensitive file names. Skip this if it already exists, and never erase or repartition a disk for it.
   ```sh
   container=$(diskutil info / | awk '/APFS Container:|Part of Whole:/ {print $NF; exit}')
   diskutil apfs addVolume "$container" "Case-sensitive APFS" Projects
   ln -s /Volumes/Projects ~/Projects
   ```
2. Use Homebrew as the only package manager. Install it first if it is missing. The one exception is Claude Code, which I install myself beforehand.
3. Install the apps and tools:
   ```sh
   brew tap np25071984/scope https://github.com/np25071984/Scope
   brew tap np25071984/lidless https://github.com/np25071984/lidless
   brew install --cask firefox maccy telegram visual-studio-code
   brew install np25071984/scope/scope np25071984/lidless/lidless
   brew install colima docker docker-buildx docker-compose gh git python@3.12 tig tmux
   ```
4. Start Scope and Lidless now and at every login: `brew services start scope` and `brew services start lidless`. Then ask me to allow Scope in System Settings > Privacy & Security > Accessibility.
5. Run `macos.sh`.
6. In Terminal > Settings > Profiles, make "Clear Dark" the default and change only these: font SF Mono 18, window title "Terminal", "Use Option as Meta key" on, "Audible bell" off.
7. Create desktops in Mission Control until there are 3 Spaces. `macos.sh` already stops macOS from rearranging them.
8. Set up the widgets in Notification Center, in this order, and remove any others:
   - Calendar, Month: small
   - Calendar, Up Next: small, default settings
   - Weather: medium, My Location
   - World Clock: medium, with San Francisco, Moscow, Novokuznetsk and Sydney
   - Stocks, watchlist: medium, My Symbols

### Linux

1. Create `~/Projects` as a normal folder, where all my projects live.
2. Use the distribution's own package manager. Claude Code is the exception: I install it myself beforehand.
3. Install `gh`, `git`, `jq`, `libsecret-tools`, `tig`, `tmux` and `vim`, plus a clipboard tool for tmux: `wl-clipboard` on Wayland or `xclip` on X11.
4. Install the apps:
   - Firefox from Mozilla's APT repository instead of the Snap: https://support.mozilla.org/kb/install-firefox-linux
   - Visual Studio Code from Microsoft's `.deb`: https://code.visualstudio.com/download
   - Telegram from https://desktop.telegram.org, unpacked to `/opt/telegram`
5. If the desktop is KDE Plasma, run `kde.sh`, then set up the rest by hand:
   - Touchpad: in System Settings > Mouse & Touchpad, right-click by pressing anywhere with two fingers.
   - Tiling: on each desktop, press Meta+T and make three columns of 25%, 50% and 25%, with padding 4.
   - Panel, at the bottom, left to right: Application Launcher, Pager, Margins Separator, Task Manager with no pinned apps, System Tray, Digital Clock without the date. In the System Tray, add Weather and hide Telegram.
6. Set up the desktop widgets on KDE Plasma. Three are mine: install them from Add Widgets > Get New Widgets, or, if one is not in the KDE Store, clone its repo and run `kpackagetool6 --type Plasma/Applet --install <folder with metadata.json>`.
   - Left, top to bottom:
     - Analog World Clock (https://github.com/np25071984/analog-world-clock): Moscow, Novokuznetsk and Sydney, without digital time or seconds
     - Exchange Rates (https://github.com/np25071984/rates-widget): default settings
     - GitHub Repo Stats (https://github.com/np25071984/github-repo-stats): refresh every 6 hours, with the repo list copied from a machine that is already set up
   - Top right: Weather, my location
   - Bottom right: Sticky Note

### Both systems

1. Put the config files for this system in place, as described at the top.
2. If I am not signed in to GitHub, ask me to run `gh auth login`, then run `gh auth setup-git`.
3. If `~/.ssh/id_ed25519` does not exist, ask me to run `ssh-keygen -t ed25519` and choose a passphrase. Every machine has its own key: never overwrite one, and never copy a private key between machines.
4. Give this machine access to all my other hosts, through a machine that is already set up:
   1. Ask me to run `ssh-copy-id <user>@<machine>` for any machine that is already set up, then connect to that machine.
   2. Merge its `~/.ssh/config` and `~/.ssh/known_hosts` into the ones here, without losing local entries. Keep them out of this repo.
   3. From that machine, add the public key to every host in its `~/.ssh/config`: copy the key there as `~/new-machine.pub`, run `ssh-copy-id -f -i ~/new-machine.pub <host>` for each host this machine cannot log in to yet, then delete `~/new-machine.pub`. Skip patterns such as `Host *` and services such as GitHub. Change nothing else on the hosts.
   4. Check each host from here with `ssh -o BatchMode=yes <host> true`, and tell me which ones fail.
5. Prepare my Firefox profiles, so that I only have to sign in:
   1. On a machine that is already set up, read each profile's name, icon and theme, and the settings I changed. Keep the names out of this repo.
   2. Create the same profiles here from the Firefox profile menu, then close Firefox and apply those settings and the "Firefox settings" above.
   3. Never copy whole profile folders, cookies, saved passwords, history, sessions, site data or cache.
   4. Open each profile and ask me to sign in to Firefox Sync, which brings my add-ons, bookmarks and passwords.
6. Ask me: "Do you want to access protected VPN resources from this machine?" If yes, set up Firefox to reach them through my SOCKS5 proxy, which is already running:
   1. Ask me for the proxy server's address, then get the list of protected resources from that server. Keep both out of this repo.
   2. Make Firefox use the proxy for those resources only. Everything else must connect directly.
   3. Check in Firefox that a protected page and a normal page both open.
7. Ask me: "Do you want to let Claude use a browser on this machine?" If yes, set up Google Chrome for it:
   1. Install Google Chrome.
   2. Ask me to install the Claude in Chrome extension from https://claude.ai/chrome and sign in.
   3. Ask me: "Do you want to access protected VPN resources from Chrome too?" If yes, follow step 6 for Chrome. Chrome uses the system proxy settings, so tell me first if changing them affects other apps.
8. Set up Docker for local experiments, with Compose and Buildx: through Colima on macOS, and Docker Engine directly on Linux. Check that `docker run --rm hello-world` and `docker compose version` both work.