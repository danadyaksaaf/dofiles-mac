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

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity
export PATH="/Users/danadyaksa/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity IDE
export PATH="/Users/danadyaksa/.antigravity-ide/antigravity-ide/bin:$PATH"
