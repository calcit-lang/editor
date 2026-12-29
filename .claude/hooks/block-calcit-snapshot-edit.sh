#!/usr/bin/env sh
set -eu
payload="$(cat)"
case "$payload" in
  *'calcit.cirru'*)
    cat <<'EOF'
{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: calcit.cirru formatting and line numbers are managed by the calcit CLI and are unstable for text edits. Run `calcit docs agents --contract`, inspect with `calcit query` / `calcit tree`, and modify with `calcit edit` / `calcit tree`."}}
EOF
    exit 0
    ;;
esac
