# pomo — CLI Pomodoro timer (design)

## Intent
A personal terminal Pomodoro timer: start it once, leave it running, it tells you when to switch between focus and break. Must be as lightweight as possible.

## Goals / non-goals
- Goals: focus sessions, short and long breaks, a live progress bar, near-zero footprint.
- Non-goals: config files, history/stats, pause/skip keys.
- Anti-goal: dependencies, build steps, or anything that makes it heavier than a script.

## Approaches
1. **Single bash script** — ~50 lines, no build, no deps. Harder to unit-test. **Picked**: lightest option.
2. Single-file Go (stdlib only) — ~100 lines, ~2 MB binary, needs a build step; heavier for no gain.
3. Python script — similar size, slower start, depends on installed Python version. Dropped.

## Design
- `pomo [focus] [break] [long]` — minutes, defaults 25 / 5 / 15.
- Runs the full cycle: focus → break, four times, then a long break; repeats until Ctrl-C.
- Auto-advances between phases; rings the terminal bell and sends an OSC 9 notification at each switch.
- One line redrawn in place:
  ```
  Focus 2/4  [██████████░░░░░░░░░░]  12:34 left
  ```
- Ctrl-Z pauses, `fg` resumes (shell job control). Ctrl-C quits and prints completed focus sessions.
- `POMO_SECONDS=1` env var shortens a "minute" to 1 second, for testing.

## Left to the builder
Bar width, exact phase labels for breaks, argument validation messages.
