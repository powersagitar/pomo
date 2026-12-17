# pomo

A Pomodoro timer for the terminal in one bash script. No dependencies, no build step.

```
pomo [focus] [break] [long]     # minutes, default 25 5 15
```

It runs focus → break four times, with a long break in place of the fourth break, and repeats until you stop it. One line updates in place:

```
Focus 2/4  [██████████░░░░░░░░░░]  12:34 left
```

- The terminal bell rings and, in terminals that support OSC 9 (iTerm2, Ghostty, kitty, WezTerm), a notification such as `Focus 2/4 done` pops up at each phase switch. Apple's Terminal.app ignores it; inside tmux it needs `set -g allow-passthrough on`. iTerm2 also needs Settings → Profiles → Terminal → "Send escape sequence-generated alerts".
- Ctrl-Z pauses, `fg` resumes.
- Ctrl-C quits and prints `Completed N focus session(s).`

## Install

Copy or symlink `pomo` somewhere on your `PATH`. Works with macOS's stock bash 3.2.

## Test

```
/bin/bash test.sh      # prints ok
```

`POMO_SECONDS=1 ./pomo 1 1 1` runs with 1-second "minutes" for a quick look.
