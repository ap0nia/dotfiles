#------------------------------------------------------------------------------------
# Homebrew.
#------------------------------------------------------------------------------------
eval "$(/opt/homebrew/bin/brew shellenv)"

#------------------------------------------------------------------------------------
# Rust programs and environment initialization.
#------------------------------------------------------------------------------------

. "$HOME/.cargo/env"

# Set the colors used by `ls` (and `lsd`).
eval "$(coreutils dircolors ~/.config/dircolors/catppuccin-macchiato.dircolors)"

# Initialize fnm (fast-node-manager, a Node.js version manager.
# eval "$(fnm env --use-on-cd)"

# Initialize all plugins managed by the shell plugin manager.
eval "$(sheldon source)"

# Initialize Starship prompt.
eval "$(starship init zsh)"


#------------------------------------------------------------------------------------
# Aliases.
#------------------------------------------------------------------------------------

# Always use LSDeluxe.
alias ls=lsd

#------------------------------------------------------------------------------------
# Run on initialization.
#------------------------------------------------------------------------------------

bindkey -v
autoload -Uz compinit
compinit
fastfetch

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Created by `pipx` on 2025-03-03 17:32:40
export PATH="$PATH:/Users/aponia/.local/bin"

export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

# bun completions
[ -s "/Users/aponia/.bun/_bun" ] && source "/Users/aponia/.bun/_bun"
export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"
