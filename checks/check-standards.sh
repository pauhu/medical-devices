#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a standards mapping entry with no clause, no responsible person or a bad mapping date.
f=standards.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -v req='Standard|Clause|Responsible person' -v dkey='Mapping date (YYYY-MM-DD)' -v fn="$f" '
function flush(   n, i, rq) {
  if (sec == "" || sec ~ /</ || bad) return
  n = split(req, rq, "|")
  for (i = 1; i <= n; i++) if (g[rq[i]] == "") { bad = 1; print "FAIL: " fn " [" sec "] has a blank " rq[i]; exit 1 }
  if (g[dkey] !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { bad = 1; print "FAIL: " fn " [" sec "] has no " dkey " as YYYY-MM-DD"; exit 1 }
}
/^## / { flush(); sec = $0; split("", g); next }
/^[A-Za-z][^:]*:/ { k = $0; sub(/:.*/, "", k); v = $0; sub(/^[^:]*:[ \t]*/, "", v); g[k] = v }
END { flush() }' "$f" || exit 1
echo "PASS: $f"
