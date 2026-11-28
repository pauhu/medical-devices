#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an intended use that names a purpose without a named regulatory reviewer and a dated review.
f=intended-use.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
val() { sed -n "s/^$1:[[:space:]]*//p" "$f" | sed -n 1p; }
if [ -n "$(val 'Intended purpose')" ]; then
  [ -n "$(val 'Readers')" ] || { echo "FAIL: $f names a purpose with no readers"; exit 1; }
  [ -n "$(val 'Regulatory review by (name)')" ] || { echo "FAIL: $f has no regulatory reviewer"; exit 1; }
  case "$(val 'Regulatory review date (YYYY-MM-DD)')" in [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; *) echo "FAIL: $f has no review date as YYYY-MM-DD"; exit 1 ;; esac
fi
echo "PASS: $f"
