 ShaanOS DevEdition - Bash Configuration (skel)

export EDITOR=nvim
export VISUAL=nvim
export PAGER=less
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoredups:erasedups

# Development paths
export PATH="$HOME/.local/bin:$HOME/go/bin:$HOME/.cargo/bin:$PATH"
export GOPATH="$HOME/go"
export NODE_PATH="$HOME/.npm-global/lib/node_modules:$NODE_PATH"

# Aliases - System
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'

# Aliases - Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'

# Aliases - Docker
alias d='docker'
alias dc='docker-compose'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias dex='docker exec -it'
alias dlogs='docker logs -f'
alias dstop='docker stop $(docker ps -q)'
alias dclean='docker system prune -af'

# Aliases - Development
alias py='python3'
alias pip='pip3'
alias serve='python3 -m http.server'
alias npmg='npm install -g'
alias update='apk update && apk upgrade'

# Aliases - Services
alias db-start='rc-service postgresql start && rc-service mariadb start && rc-service redis start'
alias db-stop='rc-service redis stop && rc-service mariadb stop && rc-service postgresql stop'

# Prompt
PS1='\[\033[01;36m\][\[\033[01;32m\]\u@\h\[\033[01;36m\]] \[\033[01;34m\]\w\[\033[00m\]\$ '

echo "ShaanOS DevEdition Ready!"
echo "Type 'dev-info' for system information"


