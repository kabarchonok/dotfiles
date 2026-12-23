# Shared config for macOS and Linux.
# Anything specific to one machine (PATH, tokens, hooks) goes in ~/.zshrc.local, which is not in git.

export XDG_CONFIG_HOME="$HOME/.config"
typeset -U path fpath
path=("$HOME/.local/bin" $path)

# History
HISTFILE="$HOME/.zsh_history" HISTSIZE=50000 SAVEHIST=50000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
setopt auto_cd auto_pushd pushd_ignore_dups pushd_minus interactive_comments
unsetopt flow_control

# Completion: Tab menu, case-insensitive.
# Completions are picked up from any prefix in PATH (Homebrew, zerobrew, /usr/local).
fpath+=(${^path:h}/share/zsh/site-functions(N/))
autoload -Uz compinit && compinit -i
zmodload zsh/complist
setopt complete_in_word always_to_end
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
WORDCHARS=''

# Keys. ↑/↓ search history by the prefix already typed; ^[[ and ^[O are the two terminal modes.
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line '^[OH' beginning-of-line
bindkey '^[[F' end-of-line       '^[OF' end-of-line
bindkey '^[[1;5C' forward-word   '^[[1;5D' backward-word
bindkey '^[[3~' delete-char      '^[[Z' reverse-menu-complete

# Terminal: tab title and current directory (OSC 7: a new tab opens in the same place)
_term_precmd() {
  emulate -L zsh -o extended_glob
  print -Pn '\e]0;%~\a'
  local LC_ALL=C MATCH MBEGIN MEND  # C, to encode the path byte by byte
  printf '\e]7;file://%s%s\e\\' "$HOST" "${PWD//(#m)[^a-zA-Z0-9\/._~-]/%${(l:2::0:)$(([##16]#MATCH))}}"
}
_term_preexec() { print -rn -- $'\e]0;'"${${(z)1}[1]}"$'\a' }
autoload -Uz add-zsh-hook
add-zsh-hook precmd _term_precmd
add-zsh-hook preexec _term_preexec

# Aliases
alias -- -='cd -'
alias ls='ls -A --color=auto'

# Tools, only if installed
(( $+commands[fnm] )) && eval "$(fnm env --use-on-cd --shell zsh)"

# Prompt and plugins (installed by `make plugins`); highlighting goes last
for _p in powerlevel10k/powerlevel10k.zsh-theme \
  zsh-autosuggestions/zsh-autosuggestions.zsh \
  zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  _p="$HOME/.local/share/zsh/plugins/$_p"
  if [[ -r "$_p" ]]; then source "$_p"; else print -u2 "zsh: $_p not found, run make plugins"; fi
done
unset _p
source "$HOME/.p10k.zsh"

[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
true
