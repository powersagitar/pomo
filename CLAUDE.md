# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

- Test: `/bin/bash test.sh` → prints `ok` or `FAIL <name>: got '…' want '…'` lines, exits 1 on failure.
- Test with bash 3.2 also for `./pomo` (its shebang is `#!/usr/bin/env bash`): `PATH=/bin:/usr/bin /bin/bash test.sh`
- Run fast for manual checks: `POMO_SECONDS=1 ./pomo 1 1 1` (a "minute" becomes 1 second).
- No build, no lint, no dependencies. No single-test runner: tests are lines in `test.sh`; comment out others or call a function directly after `. ./pomo`.

## Architecture

- `pomo` is the whole program: pure functions (`bar`, `mmss`, `valid_min`), `run_phase` (one countdown), and `main` (arg check, INT/TERM trap, the endless 4-round focus/break cycle).
- The last line `[ "${BASH_SOURCE[0]}" = "$0" ] && main "$@"` runs `main` only when executed, so `test.sh` can source `pomo` and unit-test the functions, then run `./pomo` end-to-end.
- The countdown decrements once per `sleep 1` instead of reading the clock. That is what makes Ctrl-Z / `fg` pause correctly; switching to wall-clock time would need pause handling.
- The trap prints `$focused` (local to `main`) via bash dynamic scope. A focus counts only after `run_phase` returns, so an interrupted one is not counted.
- At each phase end `run_phase` prints the bell, then an OSC 9 notification (`ESC ]9;<phase> done ESC \`). It ends with ST, not BEL, so `e2e_bell` still proves the bell itself is there.
- The end-to-end test sends TERM (background jobs ignore INT) after 2.5s with 1-second phases, expecting `Completed 1`. Changing phase timing means re-deriving that number.

## Constraints

- Must run on macOS stock bash 3.2: no associative arrays, `${var^}`, or `mapfile`. Brace variables next to multibyte characters (`"${s}█"`, not `"$s█"`), or bash 3.2 mangles them.
- Keep it minimal: config files, history/stats, and pause/skip keys are explicit non-goals (`docs/superpowers/specs/2026-12-17-pomo-design.md`).
- Status line format is fixed: `Focus 2/4  [██████████░░░░░░░░░░]  12:34 left` (no emoji, 20-cell bar).
