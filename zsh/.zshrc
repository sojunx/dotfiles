# ── Environment ───────────────────────────────────────────────
eval "$(/opt/homebrew/bin/brew shellenv)"
eval "$(mise activate zsh)"

# ── History ───────────────────────────────────────────────────
HISTFILE="$HOME/.zhistory"
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_expire_dups_first hist_ignore_dups hist_verify

# ── Keys ──────────────────────────────────────────────────────
bindkey -e                              # emacs-style keys (zsh default)
bindkey '^[[A' history-search-backward  # up: history matching typed prefix
bindkey '^[[B' history-search-forward   # down
bindkey '^[[1;3C' forward-word          # option+right
bindkey '^[[1;3D' backward-word         # option+left
bindkey '^[[H' beginning-of-line        # home
bindkey '^[[F' end-of-line              # end
bindkey '^[[3~' delete-char             # delete

# ── Completion ────────────────────────────────────────────────
# full security check at most once a day; otherwise reuse the cache (-C)
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
  compinit && touch ~/.zcompdump
else
  compinit -C
fi
zstyle ':completion:*' menu select                   # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # case-insensitive

# ── Aliases ───────────────────────────────────────────────────
alias ll="ls -alF --color=auto"
alias la="ls -A --color=auto"
alias ls="ls --color=auto"

# ── Git ───────────────────────────────────────────────────────
alias g="git"
alias gst="git status"
alias ga="git add"
alias gaa="git add --all"
alias gc="git commit -v"
alias gcl="git clone"
alias gcmsg="git commit -m"
alias gco="git checkout"
alias gcb="git checkout -b"
alias gsw="git switch"
alias gd="git diff"
alias gds="git diff --staged"
alias gl="git pull"
alias gp="git push"
alias glog="git log --oneline --decorate --graph"
alias gb="git branch"
alias grb="git rebase"
alias gsta="git stash push"
alias gstp="git stash pop"

# ── Tools ─────────────────────────────────────────────────────
eval "$(zoxide init zsh --cmd cd)"  # cd = smart jump (cd -, cd .. still work)
source <(fzf --zsh)                  # ctrl+r history, ctrl+t files, option+c dirs
eval "$(starship init zsh)"

# ── Plugins ───────────────────────────────────────────────────
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
bindkey '^ ' autosuggest-accept  # ctrl+space accepts suggestion (→/End also do)
# must be sourced last so it wraps all widgets
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
