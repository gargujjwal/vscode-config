# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ============================================================================
# Source Global Definitions (Fedora specific)
# ============================================================================
if [[ -f /etc/zshrc ]]; then
    source /etc/zshrc
elif [[ -f /etc/zsh/zshrc ]]; then
    source /etc/zsh/zshrc
fi

# ============================================================================
# Oh My Zsh Configuration (if using)
# ============================================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"  # or "agnoster", "spaceship"
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  fzf
  docker
  kubectl
)
source $ZSH/oh-my-zsh.sh

# ============================================================================
# Environment Variables
# ============================================================================
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export BROWSER="zen"
# export TERM="xterm-256color"
# Make kitty default terminal
export TERMINAL="kitty"

# Hardware acceleration for media (NVIDIA)
export LIBVA_DRIVER_NAME=nvidia
export VDPAU_DRIVER=nvidia

# XDG Base Directory Specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

# Language and locale
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# History configuration
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000

# Systemctl pager (uncomment if you don't like auto-paging)
# export SYSTEMD_PAGER=

# ============================================================================
# Path Configuration
# ============================================================================
# Base paths
if [[ ! "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH="/usr/local/bin:$PATH"

# Language-specific paths
export PATH="$HOME/.cargo/bin:$PATH"                    # Rust
export PATH="$HOME/.npm-global/bin:$PATH"               # npm global
export PATH="$HOME/go/bin:$PATH"                        # Go
export PATH="$HOME/.pyenv/bin:$PATH"                    # Python pyenv

# Flatpak applications
export PATH="$PATH:/var/lib/flatpak/exports/bin:$HOME/.local/share/flatpak/exports/bin"

# ============================================================================
# Zsh Options
# ============================================================================
setopt AUTO_CD              # Auto cd to directory
setopt AUTO_PUSHD           # Push directories to stack
setopt PUSHD_IGNORE_DUPS    # Don't push duplicates
setopt PUSHD_SILENT         # Don't print directory stack
setopt CORRECT              # Correct commands
setopt HIST_IGNORE_DUPS     # Don't record duplicates
setopt HIST_IGNORE_SPACE    # Don't record commands starting with space
setopt HIST_VERIFY          # Show command with history expansion
setopt SHARE_HISTORY        # Share history between sessions
setopt APPEND_HISTORY       # Append to history file
setopt INC_APPEND_HISTORY   # Add commands to history immediately
setopt EXTENDED_GLOB        # Extended globbing
setopt NO_CASE_GLOB         # Case insensitive globbing
setopt NUMERIC_GLOB_SORT    # Sort numerically
setopt INTERACTIVE_COMMENTS # Allow comments in interactive shell

# ============================================================================
# Key Bindings
# ============================================================================
bindkey -v                  # Vi mode
bindkey '^R' history-incremental-search-backward
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^K' kill-line
bindkey '^U' kill-whole-line
bindkey '^W' backward-kill-word

# ============================================================================
# Completion System
# ============================================================================
autoload -Uz compinit
compinit

# Completion options
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%U%B%d%b%u'
zstyle ':completion:*:warnings' format '%BSorry, no matches for: %d%b'

# ============================================================================
# Aliases - File Operations
# ============================================================================
alias ls="ls --color=auto"
alias ll="ls -alh"
alias la="ls -A"
alias l="ls -CF"
alias lr="ls -latr"  # Sort by time, recent last
alias tree="tree -C" # Colorize tree output

# Modern replacements (install: exa, bat, fd, ripgrep, dust, etc.)
if command -v exa >/dev/null 2>&1; then
    alias ls="exa --color=auto"
    alias ll="exa -alh --git"
    alias la="exa -a"
    alias tree="exa --tree"
fi

if command -v bat >/dev/null 2>&1; then
    alias cat="bat"
    alias less="bat"
fi

if command -v fd >/dev/null 2>&1; then
    alias find="fd"
fi

if command -v rg >/dev/null 2>&1; then
    alias grep="rg"
fi

if command -v dust >/dev/null 2>&1; then
    alias du="dust"
fi

# ============================================================================
# Aliases - Navigation & Directories
# ============================================================================
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias ~="cd ~"
alias -- -="cd -"

alias md="mkdir -p"
alias rd="rmdir"

# Directory shortcuts
alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"
alias dc="cd ~/Documents"
alias dev="cd ~/dev"
alias proj="cd ~/projects"

# ============================================================================
# Aliases - Git (if not using Oh My Zsh git plugin)
# ============================================================================
alias g="git"
alias ga="git add"
alias gaa="git add --all"
alias gc="git commit"
alias gcm="git commit -m"
alias gca="git commit --amend"
alias gco="git checkout"
alias gcb="git checkout -b"
alias gd="git diff"
alias gds="git diff --staged"
alias gl="git log --oneline --graph --decorate"
alias gla="git log --oneline --graph --decorate --all"
alias gp="git push"
alias gpl="git pull"
alias gs="git status"
alias gst="git stash"
alias gstp="git stash pop"
alias gb="git branch"
alias gm="git merge"
alias gr="git remote -v"

# ============================================================================
# Aliases - Development & CLI Tools
# ============================================================================
alias vim="nvim"
alias vi="nvim"
alias v="nvim"
alias nv="nvim"

# Docker shortcuts
alias d="docker"
alias dc="docker-compose"
alias dps="docker ps"
alias dim="docker images"
alias drm="docker rm"
alias drmi="docker rmi"

# Kubernetes shortcuts
alias k="kubectl"
alias kgp="kubectl get pods"
alias kgs="kubectl get services"
alias kgd="kubectl get deployments"
alias kd="kubectl describe"

# Python shortcuts
alias py="python3"
alias pip="pip3"
alias venv="python3 -m venv"
alias activate="source venv/bin/activate"

# System monitoring
alias htop="htop -C"
alias df="df -h"
alias free="free -h"
alias ps="ps aux"
alias psg="ps aux | grep"

# Network
alias ports="netstat -tulpn"
alias myip="curl -s ifconfig.me"
alias localip="ip route get 1 | awk '{print $7; exit}'"

# ============================================================================
# Functions
# ============================================================================

# Create directory and navigate to it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Extract various archive formats
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Find and kill process by name
killp() {
    ps aux | grep "$1" | grep -v grep | awk '{print $2}' | xargs kill -9
}

# Quick backup
backup() {
    cp "$1"{,.bak}
}

# Weather function (requires curl)
weather() {
    curl -s "wttr.in/$1"
}

# Quick serve current directory
serve() {
    python3 -m http.server "${1:-8000}"
}

# Git clone and cd into directory
gclone() {
    git clone "$1" && cd "$(basename "$1" .git)"
}

# Find files by name
ff() {
    find . -type f -iname "*$1*"
}

# ============================================================================
# FZF Configuration (if installed)
# ============================================================================
if command -v fzf >/dev/null 2>&1; then
    # Auto-completion
    [[ $- == *i* ]] && source "/usr/share/fzf/completion.zsh" 2> /dev/null
    
    # Key bindings
    source "/usr/share/fzf/key-bindings.zsh" 2> /dev/null
    
    # Options
    export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border"
    export FZF_DEFAULT_COMMAND="fd --type f --hidden --follow --exclude .git"
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    
    # FZF functions
    # Search and edit file
    fe() {
        local files
        IFS=$'\n' files=($(fzf --query="$1" --multi --select-1 --exit-0))
        [[ -n "$files" ]] && ${EDITOR:-nvim} "${files[@]}"
    }
    
    # Change directory using fzf
    fcd() {
        local dir
        dir=$(find ${1:-.} -path '*/\.*' -prune -o -type d -print 2> /dev/null | fzf +m) &&
        cd "$dir"
    }
fi

# ============================================================================
# Starship Prompt (alternative to Oh My Zsh themes)
# ============================================================================
# if command -v starship >/dev/null 2>&1; then
#     eval "$(starship init zsh)"
# fi

# ============================================================================
# User-specific Configuration Loading (Fedora style)
# ============================================================================
if [[ -d ~/.zshrc.d ]]; then
    for rc in ~/.zshrc.d/*; do
        if [[ -f "$rc" ]]; then
            source "$rc"
        fi
    done
fi

# ============================================================================
# Tool Initializations
# ============================================================================
# Zoxide (better cd)
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init --cmd cd zsh)"
fi

# Cargo environment (Rust)
if [[ -f "$HOME/.cargo/env" ]]; then
    source "$HOME/.cargo/env"
fi

# ============================================================================
# Language Version Managers
# ============================================================================
# Node Version Manager
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Python version management
if command -v pyenv >/dev/null 2>&1; then
    export PYENV_ROOT="$HOME/.pyenv"
    [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init - zsh)"
    eval "$(pyenv virtualenv-init -)"
fi

# ============================================================================
# Syntax Highlighting (install zsh-syntax-highlighting)
# ============================================================================
if [ -f "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
elif [ -f "$HOME/.local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "$HOME/.local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ============================================================================
# Auto-suggestions (install zsh-autosuggestions)
# ============================================================================
if [ -f "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
    source "/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
elif [ -f "$HOME/.local/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
    source "$HOME/.local/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

# ============================================================================
# Final Configurations
# ============================================================================
# Load local configurations (create ~/.zshrc.local for machine-specific configs)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Ensure "default" tmux session exists and restore it using tmux-resurrect
if command -v tmux >/dev/null 2>&1; then
  if ! tmux has-session -t default 2>/dev/null; then
    tmux new-session -d -s default
    # Restore with tmux-resurrect if installed
    if [ -d "${HOME}/.tmux/plugins/tmux-resurrect" ]; then
      TMUX= tmux run-shell "${HOME}/.tmux/plugins/tmux-resurrect/scripts/restore.sh"
    fi
  fi
fi

. "$HOME/.local/share/../bin/env"
