#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an alarm with no bench record, or a bench record with no tester or no date.
[ -f alarms.tsv ] || { echo "FAIL: alarms.tsv is missing"; exit 1; }
ids=$(awk -F'\t' '/^#/ || /^[[:space:]]*$/ { next } !h { h = 1; for (i = 1; i <= NF; i++) if ($i == "alarm_id") c = i; next } { print $c }' alarms.tsv)
for id in $ids; do
  [ -f "bench/$id.md" ] || { echo "FAIL: alarm $id has no bench record"; exit 1; }
done
for f in bench/*.md; do
  [ -e "$f" ] || continue
  case "$f" in bench/TEMPLATE.md) continue ;; esac
  t=$(sed -n 's/^Tester:[[:space:]]*//p' "$f" | sed -n 1p)
  d=$(sed -n 's/^Date (YYYY-MM-DD):[[:space:]]*//p' "$f" | sed -n 1p)
  [ -n "$t" ] || { echo "FAIL: $f has no tester"; exit 1; }
  case "$d" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) echo "FAIL: $f has no date as YYYY-MM-DD"; exit 1 ;; esac
done
echo "PASS: bench/"
