#!/bin/bash
# Claude Code status line, two lines, on macOS and Linux:
#   user@host path (branch*), like the shell prompt; * when tracked files have uncommitted changes
#   account | model | context tokens | session tokens | rate limits | cost
# Needs jq.
input=$(cat)

# The account comes from the active config dir (CLAUDE_CONFIG_DIR when set, else ~/.claude.json).
# Only the email's domain name is shown (gmail, for example), never the address.
cfg="${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json"
account=$(jq -r '.oauthAccount.emailAddress // empty | split("@") | last | split(".") | first' "$cfg" 2>/dev/null)
account=${account:-no-account}

# A distinct color for work and private accounts, so sessions are easy to tell apart
case "$account" in
  gmail|googlemail|icloud|outlook|hotmail|proton|protonmail|no-account)
     acct_color='\033[1;97;45m' ;;  # white on magenta = private
  *) acct_color='\033[1;97;44m' ;;  # white on blue = work
esac
reset='\033[0m'; dim='\033[2m'

fmt() { # 123456 -> 123.5k
  awk -v n="${1:-0}" 'BEGIN{ if(n>=1000000) printf "%.1fM", n/1e6; else if(n>=1000) printf "%.1fk", n/1e3; else printf "%d", n }'
}

model=$(jq -r '.model.display_name // .model.id // "?"' <<<"$input")
ctx_size=$(jq -r '.context_window.context_window_size // 0' <<<"$input")
ctx_pct=$(jq -r '.context_window.used_percentage // empty' <<<"$input")
ctx_used=$(jq -r '(.context_window.current_usage // {}) | ((.input_tokens//0)+(.cache_creation_input_tokens//0)+(.cache_read_input_tokens//0))' <<<"$input")
tot_in=$(jq -r '.context_window.total_input_tokens // 0' <<<"$input")
tot_out=$(jq -r '.context_window.total_output_tokens // 0' <<<"$input")
cost=$(jq -r '.cost.total_cost_usd // empty' <<<"$input")
rl5=$(jq -r '.rate_limits.five_hour.used_percentage // empty' <<<"$input")
rl7=$(jq -r '.rate_limits.seven_day.used_percentage // empty' <<<"$input")
# Unix seconds; the window is under 5 hours away, so the local time alone is unambiguous
rl5_reset=$(jq -r '.rate_limits.five_hour.resets_at // empty' <<<"$input")

# 12- or 24-hour clock: macOS follows its "24-hour time" toggle (absent or 0 when off),
# Linux follows the locale's time format
if [ "$(uname)" = Darwin ]; then
  if [ "$(defaults read -g AppleICUForce24HourTime 2>/dev/null)" = 1 ]; then time_fmt='%H:%M'; else time_fmt='%-I:%M %p'; fi
else
  case "$(locale t_fmt 2>/dev/null)" in
    *%I*|*%r*|*%l*) time_fmt='%-I:%M %p' ;;
    *)              time_fmt='%H:%M' ;;
  esac
fi
if [ -n "$rl5_reset" ]; then
  secs=${rl5_reset%.*}
  # BSD date takes -r <seconds>, GNU date takes -d @<seconds>
  rl5_reset=$(date -r "$secs" "+$time_fmt" 2>/dev/null || date -d "@$secs" "+$time_fmt" 2>/dev/null)
fi

# Context color: green < 50%, yellow < 80%, red otherwise
pct_int=${ctx_pct%.*}; pct_int=${pct_int:-0}
if   [ "$pct_int" -ge 80 ]; then ctx_color='\033[31m'
elif [ "$pct_int" -ge 50 ]; then ctx_color='\033[33m'
else ctx_color='\033[32m'; fi

out="${acct_color} ${account} ${reset} ${model}"
out+=" ${dim}|${reset} ctx ${ctx_color}$(fmt "$ctx_used")/$(fmt "$ctx_size") (${pct_int}%)${reset}"
out+=" ${dim}|${reset} session ↑$(fmt "$tot_in") ↓$(fmt "$tot_out")"
[ -n "$rl5" ] && out+=" ${dim}|${reset} 5h ${rl5%.*}%"
[ -n "$rl5" ] && [ -n "$rl5_reset" ] && out+=" ${dim}(↻${rl5_reset})${reset}"
[ -n "$rl7" ] && out+=" 7d ${rl7%.*}%"
[ -n "$cost" ] && out+=" ${dim}|${reset} \$$(printf '%.2f' "$cost")"

# First line: where the session is, with the git branch. --no-optional-locks keeps git from taking the index lock.
dir=$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input")
[ -z "$dir" ] && dir=$PWD
case "$dir" in
  "$HOME")   where="~" ;;
  "$HOME"/*) where="~${dir#"$HOME"}" ;;
  *)         where=$dir ;;
esac
branch=""
if git -C "$dir" --no-optional-locks rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch=$(git -C "$dir" --no-optional-locks symbolic-ref --short -q HEAD 2>/dev/null)
  [ -z "$branch" ] && branch=$(git -C "$dir" --no-optional-locks rev-parse --short HEAD 2>/dev/null)
  [ -n "$(git -C "$dir" --no-optional-locks status --porcelain --untracked-files=no 2>/dev/null)" ] && branch+="*"
fi
prompt="\033[01;32m$(whoami)@$(hostname -s) \033[01;34m${where}${reset}"
[ -n "$branch" ] && prompt+=" \033[31m(${branch})${reset}"

printf '%b\n%b' "$prompt" "$out"
