#!/bin/zsh
. /etc/profile

# Source shell utilities with error suppression for bash-specific commands
. ~/work/shell/cdots.sh 2>/dev/null || true
. ~/work/shell/checkpoints.sh 2>/dev/null || true

alias testdb='psql -U pyutil -d pyutil_testdb -h localhost'

# Detect the platform (similar to $OSTYPE)
OS="`uname`"
case $OS in
  'Linux')
    OS='Linux'
    alias rm='rm -i'
    export RIMCMD='vim'
    ;;
  'FreeBSD')
    OS='FreeBSD'
    alias ls='ls -G'
    ;;
  'WindowsNT')
    OS='Windows'
    ;;
  'Darwin')
    OS='Mac'
    alias rm='rm -i'
    alias ls='ls -G'
    alias ll='ls -Glah'
    export PATH=/usr/local/bin:$PATH
    export RIMCMD='mvim'
    ;;
  *) ;;
esac

alias s3ls='s3cmd ls'

export PAGER='less -R'
export VIMSERVER='vim'
export PYENV_ROOT=~/.pyenv

export PATH=/usr/local/bin:$PATH
export PATH=~/work/shell:$PATH
export PATH=~/bin:$PATH
export PATH=~/.local/bin:$PATH
export NVIM_LISTEN_ADDRESS='/tmp/nvimsocket'

alias testdb='psql -U pyutil -d pyutil_testdb -h localhost'

alias s3ls='s3cmd ls'
alias ls='ls --color'
alias ll='ls -Glah'
alias rm='rm -i'

export PS1="%1~ %# "
if [[ "x$DISPLAY" == "x" ]]; then
    export DISPLAY=:0
fi

# zsh-specific configurations
setopt AUTO_CD              # Auto cd when entering just a path
setopt HIST_VERIFY          # Show command with history expansion to user before running it
setopt SHARE_HISTORY        # Share history between all sessions
setopt HIST_IGNORE_DUPS     # Don't record an entry that was just recorded again
setopt HIST_IGNORE_ALL_DUPS # Delete old recorded entry if new entry is a duplicate

if command -v pyenv 2>&1 > /dev/null; then eval "$(pyenv init -)"; fi
if command -v fortune 2>&1 > /dev/null; then fortune; fi
