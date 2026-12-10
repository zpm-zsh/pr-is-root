#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if [[ "$EUID" == 0 ]]; then
  typeset -g pr_is_root=" %{${c[red]}${c[bold]}${c[dim]}%}root%{${c[reset]}%}"
fi
