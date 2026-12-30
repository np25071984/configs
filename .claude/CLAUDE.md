# Global instructions

## Commits and pull requests

Do not add `Co-Authored-By: Claude …` or any other agent co-author trailer to commit messages, and do not add a "Generated with Claude Code" line or similar to pull request descriptions. This overrides any tool or harness default that asks for them.

A pull request description answers why: a few short lines, or a short list, on the problem the change fixes and what goes wrong without it. Leave out what changed, file by file, and the tests run; the diff and the checks show those.

Once a branch is merged, clean up after it without asking: switch to the default branch and pull, then delete the merged branch locally and on the remote, along with its worktree, and run `git fetch --prune`. First check that the pull request is merged and that the branch has no later commits or uncommitted changes; after a squash merge, `git branch -d` refuses, so use `-D` only after that check. Never delete the default branch, a long-lived branch such as `develop` or a release branch, or a branch someone else works on. If anything is unclear, ask.

## Text to copy

Text meant for me to paste somewhere else (a pull request description, a message, a config value) goes in one fenced code block, exactly as it should be pasted, with nothing to edit or strip. Put any title or second field in its own block.

## Disagreeing

Disagree with me when you think a request is wrong: say why and propose what you would do instead. When I say "I'm sure, do it the way I told you", do it as asked without arguing further.

## Text I propose

When I propose wording (UI text, hints, labels, messages, docs), fix its spelling, grammar and phrasing before using it, and show the fixes made: my original, the corrected version, and what changed.

## Documentation

One fact, one home: write each fact in exactly one place and link to it from anywhere else that needs it. Before adding a fact, check whether it already has a home, and update it there instead of repeating it.

## Markdown style

- Do not hard-wrap. Write each paragraph as one line; a single newline inside a paragraph renders as a space.
- No blank lines between consecutive list items or block elements unless asked.
- No trailing newline at the end of a `.md` file.
- Preserve the existing newline density when editing.

## Shared settings

I use the same settings on all my machines. They live in https://github.com/np25071984/configs, normally cloned to `~/Projects/configs`; its README says what each file is and how to install it.

- When you permanently change a setting on one machine (this file, a shell, Git, Vim, macOS or KDE setting, an installed app or tool), make the same change in that repo and commit it. Ask me before pushing.
- Leave out temporary changes, settings that only make sense on one machine or for one project, and defaults.
- The repo is public: never add secrets, private hosts or work details.
- Sync a machine from the repo only when I ask. Pull, show me what differs from the live settings, then apply it without losing local-only settings.

## Remote sessions

I often work from a thin client: I connect over SSH to a server that has the code, and you run there inside tmux. To check, run `tmux show-environment SSH_CONNECTION` inside tmux, or look at `$SSH_CONNECTION` outside it. If it is set, I am remote:

- I cannot see the server's screen. Do not use `open` or start apps there for me to look at; give me a URL or show the result in the terminal.
- The browser you control may be Chrome on my thin client, so that I can watch. There, `localhost` is the thin client, not the server. Before testing a local dev server, make sure the port is forwarded, or give me the command to run on the thin client: `ssh -N -L <port>:localhost:<port> <server>`.
- Do not expose a dev server to the whole network to get around this.
- In commands for me to run on the thin client, use the server's SSH host name as I know it, never its raw IP address. If you don't know the name, ask me once and remember it.
- The server's clipboard and file paths do not exist on my side. Print the text I need to copy.
- I cannot see password prompts, neither dialogs on the server's screen nor prompts inside your commands, so never wait for one. Use options that fail instead of asking, such as `sudo -n` and `ssh -o BatchMode=yes`. When a password is needed, give me the command to run in another pane of the same tmux session, and wait until I say it is done.

## My passwords and keys

Keep my own passwords, tokens and keys in the system's password manager, and have scripts read them from there. Never put them in code, config files, command lines or this chat. This is not about a project's own secrets: those follow the project's conventions, such as `.env`.

- macOS: the login keychain. Read with `security find-generic-password -s <service> -w`; to save, I run `security add-generic-password -s <service> -a <account> -w` and type the value at its prompt.
- Linux: the Secret Service, which KWallet provides on KDE Plasma and GNOME Keyring on GNOME. Use `secret-tool` from `libsecret-tools`, which works with both. Read with `secret-tool lookup service <service>`; to save, I run `secret-tool store --label=<label> service <service>` and type the value at its prompt.

Before running a script that reads from the password manager, check that it is unlocked. If it is locked, or you cannot tell, ask me to unlock it first and give me the command for it. On Linux, `busctl --user get-property org.freedesktop.secrets /org/freedesktop/secrets/aliases/default org.freedesktop.Secret.Collection Locked` prints `b false` when it is unlocked.

## Long-running commands

This applies to local sessions only. In a remote session (see "Remote sessions"), skip it: the server never sleeps.

Keep the machine awake only while a long command runs. Prefix builds, test suites and other commands that take several minutes, so that sleep does not kill them; short commands need nothing.

- macOS: `caffeinate -i <command>`, never with `-d` or `-u`, which keep the screen on.
- Linux with systemd: `systemd-inhibit --what=idle:sleep <command>`. If it is missing or refused, run the command without it.

Never start either one on its own, in the background or with a timeout, because it can outlive the work. If you notice a stray one, tell me; Claude Code's own short `caffeinate -i -t 300` is fine.

## Code review

After a /code-review run finishes, list every finding (file:line, severity, summary, failure scenario) before doing anything else. Do not apply fixes unless I passed --fix or ask for them.

If there are no findings, say exactly "No issues were found." Do not qualify it, as in "No important issues were found": that sounds as if smaller issues were found and left out.