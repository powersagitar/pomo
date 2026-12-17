#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
. ./pomo
fail=0
eq() { [ "$1" = "$2" ] || { echo "FAIL $3: got '$1' want '$2'"; fail=1; }; }

eq "$(bar 0 10)"  "[░░░░░░░░░░░░░░░░░░░░]" bar0
eq "$(bar 5 10)"  "[██████████░░░░░░░░░░]" bar50
eq "$(bar 10 10)" "[████████████████████]" bar100
eq "$(mmss 754)"  "12:34" mmss
eq "$(mmss 5400)" "90:00" mmss_long
eq "$(mmss 0)"    "00:00" mmss0
valid_min 25 && valid_min 1 || eq bad good valid
for a in 0 -3 abc 1.5 ""; do valid_min "$a" && eq "$a" invalid "invalid_$a"; done
./pomo abc 2>/dev/null; eq $? 2 usage_exit
eq "$(./pomo 0 2>&1)" "usage: pomo [focus] [break] [long]  (whole minutes > 0)" usage_msg

out=$(POMO_SECONDS=1 ./pomo 1 1 1 & pid=$!; sleep 2.5; kill -TERM $pid; wait $pid)
case "$out" in *"Focus 1/4"*"Break 1/4"*"Focus 2/4"*) ;; *) eq "$out" phases e2e_phases;; esac
case "$out" in *$'\a'*) ;; *) eq nobell bell e2e_bell;; esac
case "$out" in *$'\033]9;Focus 1/4 done'*) ;; *) eq nonotify notify e2e_notify;; esac
eq "$(printf '%s' "$out" | tail -n1)" "Completed 1 focus session(s)." e2e_summary

[ $fail = 0 ] && echo ok
exit $fail
