# Pauhu Medical Devices

Medical devices method: read-only analysis of device logs kept local, with privacy and safety review checks; no diagnosis or alarm handling. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy. The checks do not decide classification, safety or compliance; a qualified person does.

- `intended-use.md`: intended purpose, signals, alarms, readers, what the device does not do, and the signed regulatory review.
- `data-fields.tsv`: each stored field with its reason, retention and readers.
- `outbound.md`: each outbound path with access control, de-identification, reviewer and a dated privacy risk assessment.
- `alarms.tsv`: each alarm with its owner, acknowledging role and limit source (header only).
- `bench/`: one bench record per alarm, named by alarm id (`bench/TEMPLATE.md`).
- `decisions.md`: each human decision point with the person, what they saw and what they chose.
- `standards.md`: the standards mapping with clauses and the responsible person.
- `changes.log`: each change with reason, source, test rerun and approver.
- `checks/check-intended-use.sh`: fails a stated purpose with no readers or no dated regulatory review.
- `checks/check-data-fields.sh`: fails a stored field with no reason, retention or readers.
- `checks/check-outbound.sh`: fails an outbound path with a blank control, reviewer or undated assessment.
- `checks/check-alarms.sh`: fails an alarm with no id, owner or role, or with no limit source that is not proposed.
- `checks/check-bench.sh`: fails an alarm with no bench record, or a record with no tester or date.
- `checks/check-decisions.sh`: fails a decision point with no person, view or choice, or a bad date.
- `checks/check-standards.sh`: fails a standards entry with no clause, responsible person or mapping date.
- `checks/check-changes-log.sh`: fails a change entry with a blank field or a date not written YYYY-MM-DD.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
