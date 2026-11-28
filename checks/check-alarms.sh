#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an alarm with no id, owner or acknowledging role, or with no limit source that is not marked proposed.
f=alarms.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1; n = split("alarm_id limit limit_source owner acknowledging_role status", w, " ")
  for (i = 1; i <= NF; i++) c[$i] = i
  for (k = 1; k <= n; k++) if (!(w[k] in c)) { print "FAIL: " FILENAME " has no " w[k] " column"; exit 1 }
  next
}
{
  if ($(c["alarm_id"]) == "" || $(c["owner"]) == "" || $(c["acknowledging_role"]) == "") { printf "FAIL: %s line %d has a blank id, owner or acknowledging role\n", FILENAME, NR; exit 1 }
  if ($(c["limit_source"]) == "" && $(c["status"]) != "proposed") { printf "FAIL: %s line %d has no limit source and is not proposed\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
