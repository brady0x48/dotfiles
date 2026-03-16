HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

export PATH="$HOME/.local/bin:$PATH"

#if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
#  tmux attach-session -t default || tmux new-session -s default
#fi

goto() {
  local dir
  local -a roots

  roots=(
	"$HOME/"
  )


  roots=(${roots:#^(-/|)})
  roots=(${roots:#})
  roots=(${roots:#(#m)*/(#e'[[ -d "$MATCH" ]] || print -n ""')})

  (( ${#roots[@]} == 0 )) && roots=("$HOME")

  if (( $# == 1 )); then
    [[ -d "$1" ]] && cd -- "$1" && return 0
    print -u2 "not a directory: $1"
    return 1
  fi

  if command -v fd >/dev/null 2>&1; then
    dir="$(
      fd -t d --hidden \
        -E .git \
        -E node_modules \
        -E target \
        -E build \
        -E dist \
        -E .cache \
        -E .cargo \
        -E .rustup \
        . "${roots[@]}" 2>/dev/null | fzf
    )"
  else
    dir="$(
      find "${roots[@]}" \
        -type d \
        -not -path '*/.git/*' \
        -not -path '*/node_modules/*' \
        -not -path '*/target/*' \
        -not -path '*/build/*' \
        -not -path '*/dist/*' \
        -not -path '*/.cache/*' \
        2>/dev/null | fzf
    )"
  fi

  [[ -n "$dir" ]] && cd -- "$dir"
}

alias xi='sudo xbps-install'
alias xr='sudo xbps-remove'
alias xq='xbps-query'

alias ls='eza -l --color=always --group-directories-first'

alias merge='xrdb -merge ~/.Xresources'

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow \
  --exclude .git \
  --exclude target \
  --exclude node_modules \
  --exclude .direnv \
  --exclude dist \
  --exclude build'

PROMPT='%B%F{green}%n@%m%B%f:%B%F{blue}%~%b%f%# '
setopt PROMPT_SUBST
