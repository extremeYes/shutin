#!/usr/bin/env bash

if (( $# != 1 )) || ! [[ "$1" =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 <minutes>"
    echo "Must enter a positive integer."
    exit 1
fi

total=$1

echo "shutting down in $total minutes"

for ((i = 0; i < total; i++)); do
    echo "$i minutes elapsed ($((total - i)) remaining)"
    sleep 60
done

# # keeping this for comparison with new version
# for i in {10..1}; do
#     echo "SHUTTING DOWN IN $i SECONDS"
#     sleep 1
# done

echo
for i in {9..0}; do
    echo -n "SHUTTING DOWN IN ~$i   SECONDS "
    for ms in {8..0}; do # one loop is missing to compensate for forking `sleep`
        echo -en "\b\b\b\b\b\b\b\b\b\b\b.$ms SECONDS "
        sleep 0.1
    done
    echo -en '\r'
done
echo

# System recognition
# if command -v cygpath &>/dev/null; then
if [[ "$(uname)" =~ .*NT.* ]]; then
    # SYSTEM=win
    pwsh -nop -c "stop-computer"
else
    # SYSTEM=lin
    sudo shutdown now
fi
