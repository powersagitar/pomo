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

[ $fail = 0 ] && echo ok
exit $fail
