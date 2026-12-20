#!/bin/bash

alias ls='ls -h --color'
alias cp='cp -r'
alias rm='rm -r'
alias df='df -h'
alias du='du -h -s'
alias grep='grep --color=auto -I'
cd() { builtin cd "$@" && ls; }

bind 'set completion-ignore-case on'

# ctrl-p/n filter by what's already been typed
bind '"\C-p": history-search-backward'
bind '"\C-n": history-search-forward'

export EDITOR=nvim
export MANPAGER='nvim +Man!' # :help :Man

[[ :$PATH: == *":$HOME/bin:"* ]] || PATH="$HOME/bin:$PATH"

HISTCONTROL=ignoredups
shopt -s histappend

_prompt_command() {
	PS1='\w '

	local b="$(git branch --show-current 2>/dev/null)"
	[ -n "$b" ] && PS1+="\[\e[32m\]$b\[\e[0m\] "

	local j="$(jobs -p)"
	set -- $j
	[ $# -gt 0 ] && PS1+="$# "

	PS1+='\$ '
}
PROMPT_COMMAND=_prompt_command

[ -f ~/.git-completion.bash ] || curl -o ~/.git-completion.bash \
	https://raw.githubusercontent.com/git/git/refs/heads/master/contrib/completion/git-completion.bash
. ~/.git-completion.bash

