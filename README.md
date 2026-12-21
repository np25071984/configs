# configs

Common settings I use across all my machines. Paths mirror the home directory, so each file belongs at the same path under `~`. `.bashrc` and `.zshrc` hold only my own additions: append them to the existing files instead of replacing them.

- `.bashrc`: Bash prompt and settings, on Linux
- `.zshrc`: Zsh prompt, on macOS
- `.gitconfig`: Git
- `.vimrc`: Vim
- `.claude/CLAUDE.md`: global Claude Code instructions
- `macos.sh`: macOS preferences; run it once on a new Mac instead of copying it

## Instructions for AI agents

Follow these steps to set up a new Mac for me. If a step needs my password, a permission or a click you cannot make, ask me to do it. At the end, list anything you skipped.

1. Use Homebrew as the only package manager. Install it first if it is missing. The one exception is Claude Code, which I install myself beforehand.
2. Install the apps and tools:
   ```sh
   brew tap np25071984/scope https://github.com/np25071984/Scope
   brew tap np25071984/lidless https://github.com/np25071984/lidless
   brew install --cask firefox google-chrome maccy telegram visual-studio-code
   brew install np25071984/scope/scope np25071984/lidless/lidless
   brew install colima docker docker-buildx docker-compose gh git go python@3.12 tig tmux
   ```
3. Start Scope and Lidless now and at every login: `brew services start scope` and `brew services start lidless`. Then ask me to allow Scope in System Settings > Privacy & Security > Accessibility.
4. Put the config files from this repo in place and run `macos.sh`, as described above.
5. Create desktops in Mission Control until there are 3 Spaces. `macos.sh` already stops macOS from rearranging them.
6. Set up the widgets in Notification Center, in this order, and remove any others:
   - Calendar, Month: small
   - Calendar, Up Next: small, default settings
   - Weather: medium, My Location
   - World Clock: medium, with San Francisco, Moscow, Novokuznetsk and Sydney
   - Stocks, watchlist: medium, My Symbols