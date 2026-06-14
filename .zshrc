#ACTUAL ZSHRC

pfetch
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  zsh-syntax-highlighting
  zsh-autocomplete
  zsh-autosuggestions 
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/tools
export PATH=$PATH:$ANDROID_HOME/tools/bin


# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

## DIRECTORY JUMPS ALIASES ##
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

alias ~='cd ~'
alias -- -='cd -'                    # go back to previous dir

cdl() { cd "$@" && ls -la; }        # cd then auto-list

# Common paths
alias dev='cd ~/Documents/DEV'
alias flutproj='cd ~/Documents/Flutter\ Projects'
alias desk='cd ~/Desktop'
alias dl='cd ~/Downloads'
alias docs='cd ~/Documents'

# Directory Listing
alias ls='lsd --color=auto'
alias ll='lsd -lh' 
alias la='lsd -lAh'                   # long list, including hidden files
alias lt='lsd -lht'                   # sort by modified time (newest first)
alias lz='lsd -lhS'                   # sort by file size
alias lsdir='lsd -d */'                 # list directories only
alias tree='tree -C'                 # colorized tree

#File Operations
alias cp='cp -iv'                    # interactive + verbose
alias mv='mv -iv'                    # interactive + verbose
alias rm='rm -iv'                    # interactive + verbose (prevents accidents!)
alias mkdir='mkdir -pv'              # create parent dirs + verbose

alias md='mkdir -pv'
alias rd='rmdir'
alias cpv='rsync -ah --progress'     # copy with progress bar

#Find files
alias ff='find . -type f -name'      # usage: ff "*.dart"
alias fd='find . -type d -name'      # usage: fd "widgets"
alias grep='grep --color=auto'
alias grepr='grep -r --color=auto'   # recursive grep
alias bigfiles='du -ah . | sort -rh | head -10'

#Disk Usage
alias df='df -h'                     # disk free, human-readable
alias du='du -h'                     # disk usage, human-readable
alias dus='du -sh *'                 # size of each item in current dir
alias dudir='du -sh */ | sort -rh'   # sorted folder sizes

# Extract anything — usage: extract file.tar.gz
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"     ;;
      *.tar.gz)    tar xzf "$1"     ;;
      *.tar.xz)    tar xJf "$1"     ;;
      *.bz2)       bunzip2 "$1"     ;;
      *.gz)        gunzip "$1"      ;;
      *.tar)       tar xf "$1"      ;;
      *.tbz2)      tar xjf "$1"     ;;
      *.tgz)       tar xzf "$1"     ;;
      *.zip)       unzip "$1"       ;;
      *.Z)         uncompress "$1"  ;;
      *.7z)        7z x "$1"        ;;
      *)           echo "❌ '$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "❌ '$1' is not a valid file"
  fi
}

alias mktar='tar -czvf'              # usage: mktar archive.tar.gz folder/
alias mkzip='zip -r'                 # usage: mkzip archive.zip folder/

#Useful Utilities
alias myip='curl -s ifconfig.me && echo'
alias localip="ipconfig getifaddr en0"
alias ports='lsof -i -P -n | grep LISTEN'

alias cl='clear'
alias cls='clear && ls'
alias please='sudo !!'               # repeat last command as sudo
alias path='echo $PATH | tr ":" "\n"'

# macOS: toggle hidden files in Finder
alias showfiles='defaults write com.apple.finder AppleShowAllFiles YES && killall Finder'
alias hidefiles='defaults write com.apple.finder AppleShowAllFiles NO && killall Finder'

# Make dir and cd into it immediately
mkcd() { mkdir -p "$1" && cd "$1"; }

# Backup a file with timestamp — usage: bak myfile.dart
bak() { cp "$1" "${1}.bak.$(date +%Y%m%d_%H%M%S)"; echo "✅ Backed up: ${1}"; }

# Quick note — usage: note remember to update pubspec
note() {
  local notes_dir=~/notes
  mkdir -p "$notes_dir"
  echo "$(date '+%Y-%m-%d %H:%M') — $*" >> "$notes_dir/notes.txt"
  echo "📝 Note saved."
}
alias notes='cat ~/notes/notes.txt'

# Countdown timer — usage: timer 30
timer() { sleep "$1" && echo "⏰ Time's up!"; }

## ZSH ROOT ALIASES ##

alias zsh-clear-history="rm $HOME/.zsh_history"
alias zshconfig="vim ~/.zshrc"
alias ohmyzsh="vim ~/.oh-my-zsh"
alias fastfetchconf="vim ~/.config/fastfetch/config.jsonc"
alias ls="lsd"
alias zsh-source="source $HOME/.zshrc"
alias show-clock="tty-clock -c"
alias net-ping="ping -c 5 www.google.com"

## PACKAGE MANAGEMENT ALIASES ##

#HOMEBREW
alias br="brew"
alias br-update="brew update"
alias br-add="brew install"
alias br-rm="brew uninstall"
alias br-autorm="brew cleanup --prune=all"
alias br-cache="brew --cache"
alias br-upgrade="brew upgrade"
alias br-outdated="brew outdated"
alias br-list="brew list"
alias br-find="brew search"

#MACPORTS
alias pt="port"
alias pt-update="sudo port selfupdate"
alias pt-add="sudo port install"
alias pt-rm="sudo port uninstall"
alias pt-autorm="sudo port clean"
alias pt-upgrade="sudo port upgrade outdated"
alias pt-list="port installed"
alias pt-find="port search"

#APP ALIASES
#alias xcode-clean="rm -rf ~/Library/Developer/Xcode/DerivedData/*"

# SYSTEM ALIASES
alias kernel="uname -sr"
alias rm-cache="rm -rf ~/Library/Caches/*"
alias ls-disk="df -h"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Added by Antigravity IDE
export PATH="/Users/danadyaksa/.antigravity-ide/antigravity-ide/bin:$PATH"
