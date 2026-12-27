#!/bin/sh
set -eu
cd "$(dirname "$0")"

cache=${XDG_CACHE_HOME:-"$HOME/.cache"}/blood-rain
sdk=${BLOOD_RAIN_SDK:-"$cache/sdk"}
if [ ! -f "$sdk/sdk/lib/um/x86_64/kernel32.lib" ]; then
    if [ "${XWIN_ACCEPT_LICENSE:-}" != 1 ]; then
        echo 'Set XWIN_ACCEPT_LICENSE=1 to accept the Microsoft SDK license and fetch the SDK with xwin.' >&2
        exit 1
    fi
    temp=$(mktemp -d)
    trap 'rm -rf "$temp"' EXIT
    version=0.10.0
    url="https://github.com/Jake-Shadle/xwin/releases/download/$version/xwin-$version-x86_64-unknown-linux-musl.tar.gz"
    curl -fLsS --retry 2 "$url" -o "$temp/xwin.tar.gz"
    tar -xzf "$temp/xwin.tar.gz" -C "$temp" --strip-components=1
    "$temp/xwin" --accept-license --cache-dir "$cache/xwin" splat --output "$sdk"
fi

export LIB="$sdk/crt/lib/x86_64;$sdk/sdk/lib/um/x86_64;$sdk/sdk/lib/ucrt/x86_64"
export BLOOD_CPU=-march=x86-64
cd src
# Keep Blood's normal main and CRT initialization without opening a console.
LINK=/ENTRY:mainCRTStartup blood build --target x86_64-pc-windows-msvc --release --opt z --lto thin -o BloodRain.scr
