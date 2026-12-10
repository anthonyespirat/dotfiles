# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
# Secrets stay out of the dotfiles repo: put the exports in ~/.zsh_secrets.
[ -f "$HOME/.zsh_secrets" ] && source "$HOME/.zsh_secrets"
if command -v code >/dev/null; then export EDITOR="code --wait"; fi
# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export OPENCODE_EXPERIMENTAL_PLAN_MODE=1
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
if [[ $OSTYPE == darwin* ]]; then ZSH_THEME="robbyrussell"; else ZSH_THEME="gozilla"; fi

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
plugins=(git)
# On Linux, zsh-autosuggestions is an Oh My Zsh custom plugin; on macOS it comes from Homebrew (below).
[[ $OSTYPE != darwin* ]] && plugins+=(zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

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

export NVM_DIR="$HOME/.nvm"
if [ -s /usr/share/nvm/init-nvm.sh ]; then
    source /usr/share/nvm/init-nvm.sh  # Arch package
elif [ -s "$NVM_DIR/nvm.sh" ]; then
    \. "$NVM_DIR/nvm.sh"  # This loads nvm
fi
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export VSCODE_AGENT_HOST_CODEX_SDK_ROOT="$(print -r -- "$NVM_DIR"/versions/node/v*/lib/node_modules/@openai/codex(N/nOn[1]))"

export GPG_TTY=$(tty)

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export PATH="$HOME/.local/bin:$PATH"

if [[ $OSTYPE == darwin* ]]; then
    # Ajoutez cette fonction dans votre ~/.bashrc ou ~/.bash_aliases
    laptop() {
        # Lire la première ligne du fichier .aerospace.toml
        first_line=$(head -n 1 ~/.aerospace.toml)

        # Vérifier si la première ligne est "#laptop"
        if [[ "$first_line" == "#laptop" ]]; then
            echo "La configuration laptop est déjà active."
            return
        fi

        # Échanger les fichiers
        mv ~/.aerospace.toml ~/.config/aerospace/.desktop.toml
        mv ~/.config/aerospace/.laptop.toml ~/.aerospace.toml
        aerospace reload-config
        echo "Laptop configuration activated."

    }

    desktop() {
        # Lire la première ligne du fichier .aerospace.toml
        first_line=$(head -n 1 ~/.aerospace.toml)

        # Vérifier si la première ligne est "#desktop"
        if [[ "$first_line" == "#desktop" ]]; then
            echo "La configuration desktop est déjà active."
            return
        fi
        # Échanger les fichiers
        mv ~/.aerospace.toml ~/.config/aerospace/.laptop.toml
        mv ~/.config/aerospace/.desktop.toml ~/.aerospace.toml
        aerospace reload-config
        echo "Desktop configuration activated."
    }

    # Added by LM Studio CLI (lms)
    export PATH="$PATH:$HOME/.lmstudio/bin"

    export PATH="/opt/homebrew/opt/php@8.2/bin:$PATH"
    export PATH="/opt/homebrew/opt/php@8.2/sbin:$PATH"

    PATH=~/.console-ninja/.bin:$PATH
    # Created by `pipx` on 2025-08-04 11:45:25
    export PATH="$PATH:$HOME/.local/bin"

    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

    # Added by Antigravity
    export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

    # Superset CLI
    export PATH="$HOME/superset/bin:$PATH"
else
    export WARP_ENABLE_WAYLAND=1
fi
