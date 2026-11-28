#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an action log line with a bad UTC time, an unknown event or a blank action id.
f=logs/actions.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h { h = 1; next }
{
  if ($1 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9:]+Z$/) { printf "FAIL: line %d has no UTC time\n", NR; exit 1 }
  if ($3 !~ /^(plan|check|refusal|stop)$/) { printf "FAIL: line %d has an unknown event\n", NR; exit 1 }
  if ($4 == "") { printf "FAIL: line %d has no action id\n", NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
