#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a change entry with a blank reason, source, test rerun or approver, or a date not written YYYY-MM-DD.
f=changes.log
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1; n = split("date change reason source test_rerun approver", w, " ")
  for (i = 1; i <= NF; i++) c[$i] = i
  for (k = 1; k <= n; k++) if (!(w[k] in c)) { print "FAIL: " FILENAME " has no " w[k] " column"; exit 1 }
  next
}
{
  for (k = 1; k <= n; k++) if ($(c[w[k]]) == "") { printf "FAIL: %s line %d has a blank %s\n", FILENAME, NR, w[k]; exit 1 }
  if ($(c["date"]) !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) { printf "FAIL: %s line %d has a date not written YYYY-MM-DD\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
