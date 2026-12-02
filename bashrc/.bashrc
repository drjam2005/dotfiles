#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
#
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias cls='clear'
alias cd..='cd ..'
alias y='yazi'
alias ff='fastfetch'
alias ssh-on='eval "$(ssh-agent -s)" && ssh-add -q ~/.ssh/id_main ~/.ssh/id_school'
alias ssh-off='ssh-add -D'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Colors (non-printing wrapped correctly)
WHITE="\[\e[1;37m\]"
GRAY="\[\e[1;90m\]"
GREEN="\[\e[1;32m\]"
BLUE="\[\e[1;34m\]"
YELLOW="\[\e[1;33m\]"
MUTED_RED="\[\e[0;31m\]"
RESET="\[\e[0m\]"

# Git helpers
git_branch() {
    git rev-parse --is-inside-work-tree &>/dev/null || return
    git symbolic-ref --short HEAD 2>/dev/null \
        || git describe --tags --exact-match 2>/dev/null
}
git_name() {
    git rev-parse --is-inside-work-tree &>/dev/null || return
    git config user.name 2>/dev/null | sed 's/@.*//'
}

git_submodule() {
    local super branch

    super=$(git rev-parse --show-superproject-working-tree 2>/dev/null)
    [[ -z "$super" ]] && return

    branch=$(git symbolic-ref --short HEAD 2>/dev/null \
        || git describe --tags --exact-match 2>/dev/null \
        || echo "detached")

    printf "↳sub(%s)" "$branch"
}

prompt_user() {
    local n
    n=$(git_name)
    if ! git rev-parse --is-inside-work-tree &>/dev/null; then
        echo "$USER"
    elif [[ -n "$n" ]]; then
        case "$n" in
            "drjam2005"   )   echo "main" ;;
            "jadelrosario2005") echo "school" ;;
            *)              echo "$n" ;;
        esac
    else
        echo -e "\e[0;31mNO-USER\e[0m"
    fi
}
PROMPT_DIRTRIM=3
# Prompt
PS1="\$(prompt_user)${GRAY}@\h${RESET}:${WHITE}\w${RESET}"\
"\$(b=\$(git_branch); [[ -n \$b ]] && printf \" (${YELLOW}%s${RESET})\" \"\$b\")"\
"\$(s=\$(git_submodule); [[ -n \$s ]] && printf \" ${BLUE}%s${RESET}\" \"\$s\")"\
$'\n\[\e[1;90m\]$\[\e[0m\] '

# Created by `pipx` on 2026-05-31 06:40:09
export PATH="$PATH:/home/james/.local/bin"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export KITTY_ENABLE_WAYLAND=0

kitty-fallback-theme() {
	cp ~/.config/kitty/fallback-theme.conf ~/.config/kitty/current-theme.conf
	kitty @ set-colors --all --configured ~/.config/kitty/current-theme.conf
	kitty @ load-config
}


eval "$(tty-color-tool rc-bash)"
export EDITOR="vim"

alias t='tmux'

if [[ "$TERM" == "linux" || "$TERM" == "tmux-256color" ]]; then
	ttyscheme GruberDarker
	alias ff="fastfetch --config ~/.config/fastfetch/config-tty.jsonc"
	clear
fi
