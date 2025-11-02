# ShaanOS DevEdition - Zsh Configuration (skel)

export EDITOR=nvim
export VISUAL=nvim
export PAGER=less
export HISTSIZE=10000
export SAVEHIST=10000
export HISTFILE=~/.zsh_history

export PATH="$HOME/.local/bin:$HOME/go/bin:$HOME/.cargo/bin:$PATH"
export GOPATH="$HOME/go"

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt APPEND_HISTORY

autoload -Uz compinit
compinit

# Aliases
alias ls='ls --color=auto'
alias ll='ls -lah'
alias gs='git status'
alias d='docker'
alias dc='docker-compose'
alias py='python3'
alias update='apk update && apk upgrade'

PROMPT='%F{cyan}[%F{green}%n@%m%F{cyan}]%f %F{blue}%~%f%# '

echo "ShaanOS DevEdition Ready!"


