#!/bin/bash
# Offline regression test. Never touches the user's CLI or contacts GitHub.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home" PATH="$tmp/bin:$PATH"
mkdir -p "$tmp/bin" "$HOME/.local/bin"
printf '%s\n' original > "$HOME/.local/bin/gsc"
printf '#!/bin/sh\ncase "$1" in -s) echo Linux;; -m) echo aarch64;; esac\n' > "$tmp/bin/uname"
cat > "$tmp/bin/curl" <<'EOF'
#!/bin/bash
set -eu
[[ $1 == *f* && $6 == */gsc-linux-arm64 ]]
case "$MODE" in
 missing) printf 404; exit 22 ;;
 broken) printf '#!/bin/sh\nexit 1\n' > "$5" ;;
 ok) printf '#!/bin/sh\ntest "$1" = --version && echo test-cli\n' > "$5" ;;
esac
printf 200
EOF
chmod +x "$tmp/bin/uname" "$tmp/bin/curl"
for MODE in missing broken; do
    export MODE
    if bash "$root/install.sh" > "$tmp/out" 2>&1; then echo "Unexpected success: $MODE" >&2; exit 1; fi
    test "$(<"$HOME/.local/bin/gsc")" = original
    if [ "$MODE" = missing ]; then grep -q 'No gsc-linux-arm64 binary' "$tmp/out"; fi
done
MODE=ok bash "$root/install.sh" > "$tmp/out"
test "$("$HOME/.local/bin/gsc" --version)" = test-cli
# The README starts before CLI installation; the installer hands off after it.
# Both should send the agent to the install guide embedded in the user's CLI.
for source in "$tmp/out" "$root/README.md"; do
    grep '^Get GitSense Chat running' "$source" | grep -Fq '`gsc docs install`'
done
printf 'Bootstrap tests passed.\n'
