#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a validation record with no kind, result or date, or a safety or stop-chain test not run in the installation.
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
for f in tests/*.md; do
  [ -e "$f" ] || continue
  case "$f" in tests/TEMPLATE.md) continue ;; esac
  kind=$(sed -n 's/^Kind (checker, safety-function or stop-chain):[[:space:]]*//p' "$f" | sed -n 1p)
  where=$(sed -n 's/^Where (simulation, bench or installation):[[:space:]]*//p' "$f" | sed -n 1p)
  res=$(sed -n 's/^Result (pass or fail):[[:space:]]*//p' "$f" | sed -n 1p)
  d=$(sed -n 's/^Date (YYYY-MM-DD):[[:space:]]*//p' "$f" | sed -n 1p)
  case "$kind" in checker|safety-function|stop-chain) ;; *) echo "FAIL: $f has no valid kind"; exit 1 ;; esac
  case "$res" in pass|fail) ;; *) echo "FAIL: $f has no result of pass or fail"; exit 1 ;; esac
  case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) echo "FAIL: $f has no date as YYYY-MM-DD"; exit 1 ;; esac
  if [ "$kind" != checker ] && [ "$where" != installation ]; then echo "FAIL: $f is a $kind test not run in the installation"; exit 1; fi
done
echo "PASS: tests/"
