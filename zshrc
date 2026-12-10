# benchmark:
# for i in $(seq 1 20); do /usr/bin/time zsh -i -c exit; done
#
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes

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

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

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
plugins=(zsh-autosuggestions zsh-syntax-highlighting)

zstyle ':omz:update' mode disabled

# Customize to your needs...
ulimit -n 40960

KEYTIMEOUT=1
CDPATH=.:$HOME/src
typeset +x KEYTIMEOUT CDPATH

# env
# export https_proxy=http://127.0.0.1:1080;export http_proxy=http://127.0.0.1:1080
export HOMEBREW_NO_ASK=1
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles"
export HOMEBREW_PREFIX="/opt/homebrew"
# export HOMEBREW_PREFIX="/usr/local"

export CARGO_HTTP_MULTIPLEXING=false
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
export PUB_HOSTED_URL=https://pub.flutter-io.cn

export ADBLOCK=1
export DO_NOT_TRACK=1
export DISABLE_TELEMETRY=1
export GIT_MERGE_AUTOEDIT=no
export DISABLE_OPENCOLLECTIVE=1
export COREPACK_ENABLE_AUTO_PIN=0
export ORCA_TELEMETRY_DISABLED=1
export T3CODE_TELEMETRY_ENABLED=false
export T3CODE_OTEL_SDK_DISABLED=true
export OTEL_SDK_DISABLED=true
export MIRASIM_ANALYTICS=0

export BUN_INSTALL="$HOME/.bun"
export MOCWORD_DATA=$HOME/mocword.sqlite
export JAVA_HOME=${HOMEBREW_PREFIX}/opt/openjdk/libexec/openjdk.jdk/Contents/Home
export RIPGREP_CONFIG_PATH="$HOME/src/dotfiles/ripgreprc"

export OLLAMA_ORIGINS="*"
export OLLAMA_HOST="0.0.0.0"

export GO111MODULE=on
export GOPATH="$HOME"
export GEM_HOME="$HOME/.gem"

export PATH="$HOME/.local/bin:$PATH"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export EDITOR=nvim
# Use zsh arrays for PATH for speed and deduplication
typeset -U path PATH
path=(
  "${HOMEBREW_PREFIX}/bin"
  "${HOMEBREW_PREFIX}/opt/curl/bin"
  "$HOME/Library/Android/sdk/platform-tools"
  "${BUN_INSTALL}/bin"
  "$HOME/.cargo/bin"
  "$HOME/.local/bin"
  "$HOME/bin"
  $path
)

export FZF_DEFAULT_COMMAND='fd --type file --color=never'
export FZF_DEFAULT_OPTS="--delimiter / --nth -1,.. --ansi --preview-window 'right:60%' --preview 'bat --color=always --style=header,grid --line-range :100 {}'"

if [[ -r "${HOMEBREW_PREFIX}/share/zsh/site-functions" ]]; then
    fpath=("${HOMEBREW_PREFIX}/share/zsh/site-functions" $fpath)
fi

# test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

source $ZSH/oh-my-zsh.sh

[[ -s "$HOME/.env" ]] && source "$HOME/.env"
[[ -s "$HOME/.aliases" ]] && source "$HOME/.aliases"
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(atuin init zsh)"

setup_gcloud() {
    # The next line updates PATH for the Google Cloud SDK.
    if [[ -s "${HOME}/google-cloud-sdk/path.zsh.inc" ]]; then . "${HOME}/google-cloud-sdk/path.zsh.inc"; fi

    # The next line enables shell command completion for gcloud.
    if [[ -s "${HOME}/google-cloud-sdk/completion.zsh.inc" ]]; then . "${HOME}/google-cloud-sdk/completion.zsh.inc"; fi
}

setup_miniforge() {
    __conda_setup="$($HOME'/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
    if [[ $? -eq 0 ]]; then
        eval "$__conda_setup"
    else
        if [[ -s "$HOME/miniforge3/etc/profile.d/conda.sh" ]]; then
            . "$HOME/miniforge3/etc/profile.d/conda.sh"
        else
            export PATH="$HOME/miniforge3/bin:$PATH"
        fi
    fi
    unset __conda_setup
}

ff() {
    local repo
    repo=$(fd -t d -L -H "^\.git$" ~/src -x dirname {} | FZF_DEFAULT_OPTS="" fzf)

    if [[ -n "$repo" ]]; then
        cd "$repo" && nvim
    fi
}

wk() {
    if [[ $# == 1 && ${1-} == <-> ]]; then
        local wk_dir
        wk_dir=$(command wk "$@") && builtin pushd -- "$wk_dir"
    else
        command wk "$@"
    fi
}

generate_password() {
    # A-Z, a-z, 0-9. length 13(7-7)
    local random_str
    random_str=$(LC_ALL=C tr -dc "A-Za-z0-9" < /dev/urandom | head -c 12)
    echo "${random_str:0:6}-${random_str:6:6}" | pbcopy
}

pfd() {
  osascript 2>/dev/null <<'EOF'
    tell application "Finder"
      return POSIX path of (insertion location as alias)
    end tell
EOF
}

cdf() {
  cd "$(pfd)"
}

opd () {
    open -R "$(ls | head -n 1)"
}

if [[ -r "${HOMEBREW_PREFIX}/share/zsh-autopair/autopair.zsh" ]]; then
    source "${HOMEBREW_PREFIX}/share/zsh-autopair/autopair.zsh"
fi

