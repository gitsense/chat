#!/bin/bash
# Install the gsc CLI for the current user. App setup is a separate step.
set -eu

case "$(uname -s)" in
    Darwin) os=darwin ;;
    Linux) os=linux ;;
    MINGW*|MSYS*|CYGWIN*) os=windows ;;
    *) echo 'Unsupported operating system.' >&2; exit 1 ;;
esac
case "$(uname -m)" in
    x86_64|amd64) arch=amd64 ;;
    arm64|aarch64) arch=arm64 ;;
    *) echo 'Unsupported CPU architecture.' >&2; exit 1 ;;
esac

name=gsc
install_dir="$HOME/.local/bin"
asset="gsc-$os-$arch"
if [ "$os" = windows ]; then
    name=gsc.exe
    install_dir="${USERPROFILE:?}/bin"
    asset="$asset.exe"
fi
url="https://github.com/gitsense/chat/releases/latest/download/$asset"
mkdir -p "$install_dir"
# Stage beside the destination so a failed download or version check cannot
# overwrite a working CLI. Keep the .exe suffix for the Windows launch check.
stage=$(mktemp -d "$install_dir/.gsc-install.XXXXXXXX")
trap 'rm -rf "$stage"' EXIT
trap 'exit 1' HUP INT TERM
printf 'Downloading %s\n' "$url"
if ! status=$(curl -fsSL -w '%{http_code}' -o "$stage/$name" "$url"); then
    if [ "$status" = 404 ]; then
        echo "No $asset binary is available in the latest release. See https://github.com/gitsense/gsc-cli to build from source." >&2
    else
        echo "Could not download $asset. Check your connection and retry." >&2
    fi
    exit 1
fi
chmod +x "$stage/$name"
if ! "$stage/$name" --version; then
    echo 'Downloaded CLI failed its version check. No binary was replaced.' >&2
    exit 1
fi
mv -f "$stage/$name" "$install_dir/$name"
printf 'Installed the GitSense CLI at %s/%s.\n' "$install_dir" "$name"
if ! command -v gsc >/dev/null || ! [ "$(command -v gsc)" -ef "$install_dir/$name" ]; then
    printf 'Add %s to the front of PATH in your agent terminal, or ask it to use %s/%s directly.\n' "$install_dir" "$install_dir" "$name"
fi
printf '\nAsk your coding agent:\n%s\n' 'Get GitSense Chat running locally for me. Start with `gsc docs install`. Check what is already installed, then give me the local URL once you have verified it opens. Leave API keys and model setup for later.'
