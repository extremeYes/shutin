#!/usr/bin/env bash

total=${1?Usage: $0 (minutes)}

echo "shutting down in $total minutes"

for ((i = 0; i < total; i++)); do
    echo "$i minutes elapsed ($((total - i)) remaining)"
    sleep 60
done

for i in {10..1}; do
    echo "SHUTTING DOWN IN $i SECONDS"
    sleep 1
done

# System recognition
# if command -v cygpath &>/dev/null; then
if [[ "$(uname)" =~ .*NT.* ]]; then
    # SYSTEM=win
    pwsh -nop -c "stop-computer"
else
    # SYSTEM=lin
    sudo shutdown now
fi
