
# ---------- PATH ----------
[[ ":$PATH:" != *":$HOME/.local/bin:"* ]] && export PATH="$HOME/.local/bin:$PATH"
export BUN_INSTALL="$HOME/.bun"

export EDITOR="nvim"
export VISUAL="nvim"
command -v bat &>/dev/null && export MANPAGER="sh -c 'col -bx | bat -l man -p'" MANROFFOPT="-c"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY SHARE_HISTORY
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt EXTENDED_HISTORY

autoload -Uz compinit && compinit -C
setopt AUTO_MENU COMPLETE_IN_WORD
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'


unsetopt BEEP LIST_BEEP

export LESS_TERMCAP_md="$(tput bold 2> /dev/null; tput setaf 2 2> /dev/null)"
export LESS_TERMCAP_me="$(tput sgr0 2> /dev/null)"

# ---------- ZSH PLUGINS ----------
# autosuggestions 
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] \
  && source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# history-substring-search: Up/Down filters by typed prefix
[[ -f /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh ]] \
  && source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh
# bind only when plugin actually loaded, otherwise keep default history search
if (( $+functions[history-substring-search-up] )); then
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
  bindkey -M emacs '^P' history-substring-search-up
  bindkey -M emacs '^N' history-substring-search-down
fi

# fzf: Ctrl+R history, Ctrl+T files, Alt+C cd
# key bindings only (skipping completion.zsh so the Tab menu stays unchanged)
if [[ -f /usr/share/fzf/key-bindings.zsh ]]; then
  export FZF_DEFAULT_OPTS="--height=60% --layout=reverse --border"
  source /usr/share/fzf/key-bindings.zsh
fi

# zsh-syntax-highlighting
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] \
  && source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# pkgfile command-not-found handler 
[[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]] \
  && source /usr/share/doc/pkgfile/command-not-found.zsh


# Get the error message from journalctl
alias jctl="journalctl -p 3 -xb"

# Common use
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

#neovim
alias nv='nvim'
#lazygit-yadm
alias lyadm="lazygit --git-dir=$HOME/.local/share/yadm/repo.git --work-tree=$HOME"
#clear && fastfetch
alias cff="clear &&  fastfetch"
#fastfetch
alias ff="fastfetch"
#btop
alias bt="btop"
#yazi
alias yz="yazi"

#eza
alias ls="eza --icons --group-directories-first"

# lazygit
alias lg="lazygit"
# gitunia
alias gtn="gitunia"
# lazydocker
alias lzd="lazydocker"

# Zoxide
command -v zoxide &>/dev/null && eval "$(zoxide init zsh --cmd cd)"
# direnv
command -v direnv &>/dev/null && eval "$(direnv hook zsh)"

#bun
[[ -d "$HOME/.bun/bin" && ":$PATH:" != *":$HOME/.bun/bin:"* ]] && export PATH="$HOME/.bun/bin:$PATH"
#spicetify
[[ -d "$HOME/.spicetify" && ":$PATH:" != *":$HOME/.spicetify:"* ]] && export PATH="$HOME/.spicetify:$PATH"

# starship custom promt
eval "$(starship init zsh)"

# Suppress the Java 25 restricted-native-access warning from Gradle's launcher.
export GRADLE_OPTS="--enable-native-access=ALL-UNNAMED"

