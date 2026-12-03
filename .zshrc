# Completion

fpath=("$HOMEBREW_PREFIX/share/zsh-completions" $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' menu select                       # arrow-key menu

# History

HISTFILE="$HOME/.zhistory"
HISTSIZE=50000
SAVEHIST=40000

# Share history across sesions
setopt share_history 

# When history is full, delete duplicate
setopt hist_expire_dups_first 

# Don't save duplicate command
setopt hist_ignore_dups 

# Show the expanded command (!!, !$, ^old^new) for review instead of running it right away
setopt hist_verify

# Don't record commands that start with a space (handy for secrets/tokens)
setopt hist_ignore_space

# Keymaps

# Emacs mode (otherwise zsh switches to vi mode when EDITOR=vim/nvim)
bindkey -e

# Up/Down: search history for commands starting with what's already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search     # Up
bindkey '^[[B' down-line-or-beginning-search   # Down
bindkey '^[OA' up-line-or-beginning-search     # Up (application cursor mode)
bindkey '^[OB' down-line-or-beginning-search   # Down (application cursor mode)

# Home / End / Delete
bindkey '^[[H'  beginning-of-line   # Home
bindkey '^[[F'  end-of-line         # End
bindkey '^[[3~' delete-char         # Fn+Backspace (forward delete)

# Option+Backspace → delete previous word
bindkey '^[^?' backward-kill-word

# Cmd+Backspace (Ghostty sends ^U) → delete to start of line, not the whole line
bindkey '^U' backward-kill-line

# Word boundaries: stop at / . - _ so Option+Backspace deletes one path segment at a time
WORDCHARS='*?[]~=&;!#$%^(){}<>'

# Aliases

alias ll="ls -alF --color=auto"
alias la="ls -A --color=auto"
alias ls="ls --color=auto"

# Git
alias gst="git status"
alias ga="git add"
alias gaa="git add --all"
alias gc="git commit -v"
alias gcm="git commit -m"
alias gco="git checkout"
alias gsw="git switch"
alias gb="git branch"
alias gd="git diff"
alias gl="git pull"
alias gp="git push"
alias glog="git log --oneline --graph --decorate"

# Tools

# Mise
eval "$(mise activate zsh)"

# Zoxide
eval "$(zoxide init zsh --cmd cd)" 

# Starship
eval "$(starship init zsh)"

# Autosuggestions (fall back to completion when history has no match)
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Syntax highlighting (must be last)
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"