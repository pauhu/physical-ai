#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Default mode: fails a validation record with no kind, a result that is not pass or fail, no date, or a safety or stop-chain test not run in the installation. A recorded fail is well formed.
# --release mode: the same checks, and also fails any record whose result is fail.
mode=${1:-default}
case "$mode" in default|--release) ;; *) echo "FAIL: unknown mode $mode (use no argument or --release)"; exit 1 ;; esac
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
for f in tests/*.md; do
  [ -e "$f" ] || continue
  case "$f" in tests/TEMPLATE.md) continue ;; esac
  kind=$(sed -n 's/^Kind (checker, safety-function or stop-chain):[[:space:]]*//p' "$f" | sed -n 1p)
  where=$(sed -n 's/^Where (simulation, bench or installation):[[:space:]]*//p' "$f" | sed -n 1p)
  res=$(sed -n 's/^Result (pass or fail):[[:space:]]*//p' "$f" | sed -n 1p)
  d=$(sed -n 's/^Date (YYYY-MM-DD):[[:space:]]*//p' "$f" | sed -n 1p)
  case "$kind" in checker|safety-function|stop-chain) ;; *) echo "FAIL: $f has no valid kind"; exit 1 ;; esac
  case "$res" in pass|fail) ;; *) echo "FAIL: $f has a result that is not pass or fail"; exit 1 ;; esac
  case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) echo "FAIL: $f has no date as YYYY-MM-DD"; exit 1 ;; esac
  if [ "$kind" != checker ] && [ "$where" != installation ]; then echo "FAIL: $f is a $kind test not run in the installation"; exit 1; fi
  if [ "$mode" = --release ] && [ "$res" = fail ]; then echo "FAIL: $f records a fail; the release check does not pass"; exit 1; fi
done
if [ "$mode" = --release ]; then echo "PASS: tests/ (release: no fail rows)"; else echo "PASS: tests/ (records well formed; not a release pass)"; fi
