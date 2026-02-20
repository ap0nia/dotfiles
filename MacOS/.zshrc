eval "$(/opt/homebrew/bin/brew shellenv zsh)"

eval "$(starship init zsh)"

eval "$(sheldon source)"

export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home

export ANDROID_HOME=$HOME/Library/Android/sdk

export PATH=$PATH:$ANDROID_HOME/emulator

export PATH=$PATH:$ANDROID_HOME/platform-tools

alias ls=lsd

bindkey -v

autoload -Uz compinit

compinit

fastfetch
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

# Created by `pipx` on 2026-02-13 16:36:23
export PATH="$PATH:/Users/aponia/.local/bin"
