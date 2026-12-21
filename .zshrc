# Prompt (ported from bash color_my_prompt)
setopt PROMPT_SUBST

git_branch_prompt() {
  git branch 2>/dev/null | sed -n 's/^\* \(.*\)/(\1) /p'
}

# bold green user@host, bold blue cwd, red (branch), magenta $
PROMPT='%B%F{green}%n@%m %F{blue}%~ %F{red}$(git_branch_prompt)%F{magenta}$%f%b '
