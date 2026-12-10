#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_IS_ROOT_TEXT:=root}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_is_root=''

function _pr_is_root() {
  if [[ "$EUID" == 0 ]]; then
    pr_is_root=" %{${c[red]}${c[bold]}${c[dim]}%}${PR_IS_ROOT_TEXT//\%/%%}%{${c[reset]}%}"
  else
    pr_is_root=''
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_is_root

_pr_is_root
