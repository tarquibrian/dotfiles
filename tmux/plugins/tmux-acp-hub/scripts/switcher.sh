#!/usr/bin/env sh
set -eu

CURRENT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$CURRENT_DIR/scripts/lib.sh"

CURRENT_SESSION="${1:-}"
TARGET_PANE="${2:-}"

if is_acp_session "$CURRENT_SESSION"; then
  provider="#{?#{@acp_hub_provider_label},#{@acp_hub_provider_label},#{@acp_hub_provider}}"
  title="#{?#{@acp_hub_title},#{@acp_hub_title},#{window_name}}"
  mode="#{?#{@acp_hub_mode}, [#{@acp_hub_mode}],}"
  config="#{?#{@acp_hub_model}, #{@acp_hub_model},}#{?#{@acp_hub_effort}, #{@acp_hub_effort},}"
  plan="#{?#{@acp_hub_plan}, plan #{@acp_hub_plan},}"
  detail="#{?#{@acp_hub_status_detail}, - #{@acp_hub_status_detail},}"
  status_style="#{?#{==:#{@acp_hub_status},error},#[fg=red],#{?#{==:#{@acp_hub_status},responding},#[fg=green],#{?#{==:#{@acp_hub_status},thinking},#[fg=yellow],#{?#{==:#{@acp_hub_status},starting},#[fg=cyan],#[fg=colour244]}}}}"
  format="#[bold]#{@acp_hub_project_name}#[default]  #[fg=colour39]$provider#[default]  $status_style#{@acp_hub_status}#[default]$mode#[fg=colour244]$config#[default]#[fg=colour108]$plan#[default]  $title#[fg=colour244]$detail#[default]"
  prefix="$(tmux_option @acp_hub_session_prefix acp)"
  global_session="$(acp_global_session_name)"

  if [ "$(acp_workspace_scope)" = "project" ]; then
    session_filter="#{&&:#{m/r:^$prefix-,#{session_name}},#{!=:#{session_name},$global_session}}"
  else
    session_filter="#{||:#{==:#{session_name},$global_session},#{m/r:^$prefix-,#{session_name}}}"
  fi

  filter="#{&&:$session_filter,#{&&:#{!=:#{window_name},menu},#{&&:#{==:#{pane_dead},0},#{&&:#{!=:#{@acp_hub_project_path},},#{!=:#{@acp_hub_provider},}}}}}"

  chat_count="$(tmux list-windows -a -f "$filter" -F "#{window_id}" 2>/dev/null | wc -l | tr -d ' ')"
  if [ "$chat_count" = "0" ]; then
    tmux display-message "acp-hub: no hay chats ACP activos para mostrar"
    exit 0
  fi

  if [ -n "$TARGET_PANE" ]; then
    tmux choose-tree -Zw -O name -t "$TARGET_PANE" -f "$filter" -F "$format" "switch-client -t '%%'"
  else
    tmux choose-tree -Zw -O name -f "$filter" -F "$format" "switch-client -t '%%'"
  fi
  exit 0
fi

prefix="$(tmux_option @acp_hub_session_prefix acp)"
normal_session_filter="#{?#{m/r:^(agents|$prefix)-,#{session_name}},0,1}"
tmux choose-tree -Zs -f "$normal_session_filter"
