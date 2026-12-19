#!/bin/sh

alias ls='ls -h --color'
alias cp='cp -r'
alias rm='rm -r'
alias df='df -h'
alias du='du -h -s'
alias grep='grep --color=auto -I'
cd() { builtin cd "$@" 2>/dev/null || command cd "$@" && ls; }

export EDITOR=$(command -v nvim || command -v vim || command -v vi)

case $EDITOR in
	# :help :Man
	*nvim*) export MANPAGER='nvim +Man!';; # gO for Outline
	*vim*) export MANPAGER='vim +MANPAGER --not-a-term -';;
	*) export MANPAGER='less';;
esac

case ":$PATH:" in
	*":$HOME/bin:"*);;
	*) export PATH="$HOME/bin:$PATH";;
esac

bind 'set completion-ignore-case on'

# ctrl-p/n filter by what's already been typed
bind '"\C-p": history-search-backward'
bind '"\C-n": history-search-forward'

export HISTCONTROL=ignoredups

PS1='\w\[\e[32m\]$(git branch 2>&1 | sed -n "s/^\* \(.*\)/ \1/p")\[\e[0m\] \$ '
