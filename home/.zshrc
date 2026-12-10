DISABLE_MAGIC_FUNCTIONS=true

# Базовые пути автодополнений Arch Linux
typeset -U path cdpath fpath manpath
fpath=(/usr/share/zsh/site-functions /usr/share/zsh/$ZSH_VERSION/functions $fpath)

# Фикс клавиш Backspace, Delete, Home, End (для Kitty и Wayland)
bindkey -e
bindkey "^?" backward-delete-char
bindkey "^[[3~" delete-char
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Справка по zsh
HELPDIR="/usr/share/zsh/$ZSH_VERSION/help"

# Плагин автодополнений (zsh-autosuggestions)
if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_STRATEGY=(history)
fi

# Oh-My-Zsh (если установлен в домашней папке)
if [ -d "$HOME/.oh-my-zsh" ]; then
    export ZSH="$HOME/.oh-my-zsh"
    plugins=(sudo)
    source $ZSH/oh-my-zsh.sh
fi

# Инициализация Zoxide (умный cd)
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi

# ==========================================
# Настройки истории (History)
# ==========================================
HISTSIZE="10000"
SAVEHIST="10000"
HISTFILE="$HOME/.zsh/.zsh_history"
mkdir -p "$(dirname "$HISTFILE")"

set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts

# Очистка и редактор
export MANPAGER='nvim +Man!'
setopt correct

# Fastfetch при входе
if [[ -n "$DISPLAY" || -n "$WAYLAND_DISPLAY" ]] && [ "$XDG_VTNR" = 1 ]; then
    fastfetch --logo-color-1 'black' --logo-color-2 'green'
fi

# Промпт Starship
if [[ $TERM != "dumb" ]] && command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi

# Интеграция с терминалом Kitty
if test -n "$KITTY_INSTALLATION_DIR"; then
    export KITTY_SHELL_INTEGRATION="no-rc"
    autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
    kitty-integration
    unfunction kitty-integration
fi

# Инициализация Direnv
if command -v direnv &> /dev/null; then
    eval "$(direnv hook zsh)"
fi

# ==========================================
# Алиасы (Aliases)
# ==========================================
alias ls='lsd'
alias vimdiff='nvim -d'
alias p='paru'
alias res="screen -x"
alias c="clear && fastfetch"
alias clean="sudo pacman -Sc"
alias csi="paru -Qdt && paru -c"


# Подсветка синтаксиса (zsh-syntax-highlighting)
# ВСЕГДА подключается в самом конце файла!
if [ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)
fi
setopt INTERACTIVE_COMMENTS

eval "$(starship init zsh)"

if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_STRATEGY=(history completion)
    bindkey '^[[C' forward-char
    bindkey '^[OC' forward-char
fi

autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

sudo-command-line() {
    [[ -z $BUFFER ]] && zle up-history
    if [[ $BUFFER == sudo\ * ]]; then
        LBUFFER="${LBUFFER#sudo }"
    else
        LBUFFER="sudo $LBUFFER"
    fi
}
zle -N sudo-command-line
bindkey '\e\e' sudo-command-line
bindkey -M emacs '\e\e' sudo-command-line
bindkey -M viins '\e\e' sudo-command-line
bindkey -M vicmd '\e\e' sudo-command-line
zstyle ':completion:*' menu select
zstyle ':completion:*:default' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:matches' group 'yes'
zstyle ':completion:*:options' description 'yes'
zstyle ':completion:*' group-name ''
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
alias update-starb="$HOME/update-mods.sh"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/mihikav/.lmstudio/bin"
# End of LM Studio CLI section

autoload -Uz compinit && compinit
compctl -m complete -M file -S '' -P '' -C 3

