#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a rule with a bad id, no text, an enforced rule with no source, a status that is neither enforced nor proposed, or a repeated id.
for f in rules/must.md rules/may.md rules/must-not.md; do [ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }; done
awk '
function fail(m) { if (!bad) { bad = 1; print "FAIL: " m; exit 1 } }
/^- / && !/</ {
  n = split($0, p, /[ ]*[|][ ]*/)
  id = p[1]; sub(/^- /, "", id)
  txt = p[2]; src = p[3]; sub(/^source:[ ]*/, "", src)
  st = p[4]; sub(/^status:[ ]*/, "", st)
  if (id !~ /^[A-Z]+-[0-9]+$/) fail(FILENAME " line " NR " has no rule id like R-1")
  if (id in seen) fail("rule " id " is listed twice")
  seen[id] = 1
  if (txt == "") fail("rule " id " has no text")
  if (st != "enforced" && st != "proposed") fail("rule " id " has no status of enforced or proposed")
  if (st == "enforced" && src == "") fail("enforced rule " id " has no source")
}' rules/must.md rules/may.md rules/must-not.md || exit 1
echo "PASS: rules/"
