# Git metadata for Vanzi's tmux status bar.
#
# The hook writes raw, pane-scoped values. Their icons and layout belong in
# tmux/conf.d/20-plugins.conf, so this file stays theme-agnostic.

if [[ -o interactive && -n "${TMUX:-}" && -n "${TMUX_PANE:-}" ]]; then
  typeset -g __vanzi_tmux_git_last=""

  __vanzi_tmux_git_update() {
    local branch="" dirty="0" next

    if command git rev-parse --is-inside-work-tree &>/dev/null; then
      branch="$(command git symbolic-ref --quiet --short HEAD 2>/dev/null)"
      if [[ -z "$branch" ]]; then
        branch="@$(command git rev-parse --short HEAD 2>/dev/null)"
      fi

      if [[ -n "$(command git status --porcelain=v1 --untracked-files=normal 2>/dev/null)" ]]; then
        dirty="1"
      fi
    fi

    next="$branch:$dirty"
    [[ "$next" == "$__vanzi_tmux_git_last" ]] && return
    __vanzi_tmux_git_last="$next"

    command tmux set-option -pq -t "$TMUX_PANE" @vanzi_git_branch "$branch" \; \
      set-option -pq -t "$TMUX_PANE" @vanzi_git_dirty "$dirty"
  }

  autoload -Uz add-zsh-hook
  add-zsh-hook precmd __vanzi_tmux_git_update
  add-zsh-hook chpwd __vanzi_tmux_git_update
  __vanzi_tmux_git_update
fi
