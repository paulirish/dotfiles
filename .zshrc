# ~/.zshrc: settings for interactive zsh shells.
# Homebrew itself is set up in ~/.zprofile.
# Anything private or specific to one machine goes in ~/.zshrc.local (not in git).

# The real location of this file, even though ~/.zshrc is a symlink
DOTFILES="${${(%):-%x}:A:h}"

# ------------------------------------------------------------------
# PATH
typeset -U path fpath   # no duplicates
path=("$HOME/bin" "$HOME/.local/bin" $path)

# ------------------------------------------------------------------
# Environment
export EDITOR=vim
export PAGER=less
export LESS='-FRX -x4'   # quit if it fits on one screen, keep colors, 4-space tabs
export CLICOLOR=1        # colors in ls

# ------------------------------------------------------------------
# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_dups hist_ignore_space hist_expire_dups_first

# ------------------------------------------------------------------
# Behavior
bindkey -e                    # emacs keys, even though EDITOR is vim
setopt interactive_comments
setopt rm_star_silent         # don't ask before `rm *`

# ------------------------------------------------------------------
# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # ignore case

# Up/down search history for what's already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# ------------------------------------------------------------------
# Prompt: folder (branch) %, where * is unstaged and + is staged
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '*'
zstyle ':vcs_info:git:*' stagedstr '+'
zstyle ':vcs_info:git:*' formats ' (%b%u%c)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a%u%c)'
add-zsh-hook precmd vcs_info
setopt prompt_subst
PROMPT='%B%F{cyan}%1~%f%F{blue}${vcs_info_msg_0_}%f %(?.%F{green}.%F{red})%#%f%b '

# ------------------------------------------------------------------
# Aliases
alias la="ls -la"
alias lr="ls -larth"
alias which="which -p"
alias cd='cd '
alias chrome="open -a 'Google Chrome' --args --allow-file-access-from-files"

# Git shortcuts: gst, gco, gd, gup...
[[ -r "$DOTFILES/.zsh/git" ]] && source "$DOTFILES/.zsh/git"
alias grb='git rebase --rebase-merges'   # git removed the old `rebase -p`

# ------------------------------------------------------------------
# Optional tools, loaded only if installed with Homebrew
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  [[ -r "$HOMEBREW_PREFIX/etc/profile.d/autojump.sh" ]] && source "$HOMEBREW_PREFIX/etc/profile.d/autojump.sh"
fi

# rbenv: puts its Ruby ahead of the macOS one
(( $+commands[rbenv] )) && eval "$(rbenv init - zsh)"

[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Syntax highlighting has to come last
if [[ -n "$HOMEBREW_PREFIX" && -r "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
