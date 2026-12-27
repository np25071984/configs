GIT_PS1_SHOWDIRTYSTATE=1   # __git_ps1: * unstaged changes, + staged changes
function color_my_prompt {
    local __user_and_host="\[\033[01;32m\]\u@\h"
    local __cur_location="\[\033[01;34m\]\w"
    local __git_branch_color="\[\033[31m\]"
    local __git_branch='$(__git_ps1 "(%s) ")'
    local __prompt_tail="\[\033[35m\]$"
    local __last_color="\[\033[00m\]"
    export PS1="$__user_and_host $__cur_location $__git_branch_color$__git_branch$__prompt_tail$__last_color "
    PS1="\[\e]0;\u@\h: \w\a\]$PS1"   # also set the Konsole tab/window title
}
color_my_prompt

export IGNOREEOF=10

# Default terminal editor
export EDITOR=vim
export VISUAL=vim
