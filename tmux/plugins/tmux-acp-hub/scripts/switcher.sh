#!/usr/bin/env sh
set -eu

CURRENT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$CURRENT_DIR/scripts/lib.sh"

CURRENT_PATH="${1:-}"
CURRENT_SESSION="${2:-}"
TARGET_CLIENT="${3:-}"
TARGET_PANE="${4:-}"

# Inside an ACP session, prefix+s opens the interactive ACP menu (same flow as
# prefix+M; workspace.sh switches the client in place instead of nesting a
# popup). The native choose-tree chat switcher this replaced lives in git
# history if the experiment does not stick.
if is_acp_session "$CURRENT_SESSION"; then
  exec sh "$CURRENT_DIR/scripts/workspace.sh" \
    "$CURRENT_PATH" "$CURRENT_SESSION" "$TARGET_CLIENT" "$TARGET_PANE" '' '' menu
fi

prefix="$(tmux_option @acp_hub_session_prefix acp)"
normal_session_filter="#{?#{m/r:^(agents|$prefix)-,#{session_name}},0,1}"
tmux choose-tree -Zs -f "$normal_session_filter"
