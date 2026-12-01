#!/bin/bash
# Run after a native first launch; never starts or restarts the app.
set -eu
port=${1:-3357}
[[ $port =~ ^[0-9]+$ ]] || { echo 'Expected a numeric port.' >&2; exit 1; }
listeners=$(lsof -nP -iTCP:"$port" -sTCP:LISTEN -Fn)
addresses=$(printf '%s\n' "$listeners" | grep '^n' | sort -u)
if [ "$addresses" != "n127.0.0.1:$port" ]; then
    printf 'Expected only 127.0.0.1:%s; found:\n%s\n' "$port" "$addresses" >&2
    exit 1
fi
curl --noproxy '*' -fsS --max-time 5 -o /dev/null "http://127.0.0.1:$port/"
printf 'Loopback listener and local HTTP response verified on port %s.\n' "$port"
