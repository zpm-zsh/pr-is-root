#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-is-root

if (( EUID == 0 )); then
  run_hooks
  assert_eq ' root' "$(plain "$pr_is_root")" 'default text for root'

  PR_IS_ROOT_TEXT='ROOT!'
  run_hooks
  assert_eq ' ROOT!' "$(plain "$pr_is_root")" 'text follows PR_IS_ROOT_TEXT set after load'
else
  run_hooks
  assert_eq '' "$pr_is_root" 'empty for a non-root user'

  # EUID cannot be assigned by a non-root user: rerun this file as uid 0 in a user namespace.
  if (( $+commands[unshare] )) && unshare -r true 2>/dev/null; then
    local out
    out="$(unshare -r zsh "$0" 2>&1)"
    assert_match 'PASS=[1-9][0-9]* FAIL=0' "$out" 'root run: default and custom text'
  else
    print -r -- "SKIP: root case needs 'unshare -r'"
  fi
fi

harness_finish
