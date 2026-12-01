# Pauhu Physical AI

Physical AI method: civilian robot risk assessment and pre-action safety checks; checks alone do not make a robot safe. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy. The checks read text and records only. They do not prove a machine safe; a qualified person and validation in the real installation do.

- `rules/must.md`, `rules/may.md`, `rules/must-not.md`: one rule per line with id, text, source and status (template line only).
- `risk-assessment.md`: each hazard with its protective measure, safe state, standard clause, validation evidence and signature.
- `limits.yaml`: the hard limit keys for the safety functions, with values left empty until a validated record exists.
- `stages.md`: stages in order, each with an exit criterion and a signed exit.
- `tests/`: checker, safety function and stop chain results (`tests/TEMPLATE.md`).
- `logs/actions.tsv`: the action and stop log (header only).
- `checks/check-rules.sh`: fails a rule with a bad id, no text, a repeated id, or an enforced rule with no source.
- `checks/check-limits.sh`: fails a limit value with no safety function or validation record.
- `checks/check-risk-assessment.sh`: fails a hazard with a blank field or no signed, dated entry.
- `checks/check-tests.sh`: default mode fails a test record with a bad kind, result (must be `pass` or `fail`) or date, or a safety or stop-chain test not run in the installation; a recorded `fail` is accepted as a well-formed record. `checks/check-tests.sh --release` also fails any record whose result is `fail`, so it is the mode to run before a release.
- `checks/check-stages.sh`: fails a stage with no exit criterion, or a stage that follows an unsigned one.
- `checks/check-actions-log.sh`: fails a log line with a bad UTC time, unknown event or blank action id.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
