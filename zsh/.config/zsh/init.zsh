# [[ Path ]]

typeset -U path
path=(${VIRTUAL_ENV:+"$VIRTUAL_ENV/bin"} ~/.local/bin $path)

# [[ History ]]

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_ALL_DUPS SHARE_HISTORY

# [[ Completion ]]

typeset -U fpath
fpath=(~/.config/zsh/plugins/zsh-completions/src $fpath)

autoload -Uz compinit
compinit -i

setopt COMPLETE_IN_WORD ALWAYS_TO_END

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select
zstyle ':completion:*' verbose yes
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'

zstyle ':completion:*' list-colors \
  'di=1;34' 'ln=1;36' 'ex=1;32' 'or=1;31' \
  'so=1;35' 'pi=33' 'bd=1;33' 'cd=1;33'

# [[ Aliases and functions ]]

alias vim=nvim

# Sync pinned revisions by default. Only update follows upstream branches.
zplugins() {
  local init=~/.config/zsh/init.zsh
  local dir=${init:A:h}
  local -a flags

  case "${1:-sync}" in
    sync) ;;
    pull) git -C "$dir" pull --ff-only --no-recurse-submodules || return ;;
    update) flags=(--remote) ;;
    *)
      print -u2 'Usage: zplugins [sync|pull|update]'
      return 2
      ;;
  esac

  git -C "$dir" submodule update --init --recursive "${flags[@]}" -- plugins
}

# Change to the last directory visited in Yazi.
yy() {
  local tmp cwd
  tmp=$(mktemp "${TMPDIR:-/tmp}/yazi-cwd.XXXXXXXX") || return

  {
    yazi "$@" --cwd-file="$tmp" || return
    cwd=$(<"$tmp")
    if [[ -d $cwd && $cwd != $PWD ]]; then
      builtin cd -- "$cwd"
    fi
  } always {
    command rm -f -- "$tmp"
  }
}

# [[ Prompt and plugins ]]

[[ $TERM != dumb ]] && eval "$(starship init zsh)"

source ~/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting must be loaded last.
source ~/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
