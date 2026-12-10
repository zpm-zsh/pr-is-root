#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-is-root

if (( EUID == 0 )); then
  run_hooks
  assert_eq ' root' "$(plain "$pr_is_root")" 'default text for root'

  PR_IS_ROOT_TEXT='ROOT!'
  run_hooks
  assert_eq ' ROOT!' "$(plain "$pr_is_root")" 'text follows PR_IS_ROOT_TEXT set after load'

  PR_IS_ROOT_TEXT='%'
  run_hooks
  assert_match '%' "$(plain "$pr_is_root")" 'a literal % in the text is shown'
  assert_eq 0 "$(plain "$pr_is_root" | grep -c '%{')" 'a literal % does not open a prompt escape'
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
