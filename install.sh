#!/bin/sh
# Lore Dev one-line install for Mac and Linux:
#   curl -fsSL https://raw.githubusercontent.com/so-what-llc/lore-dev/main/install.sh | sh
# Downloads the programs of the latest release, checks each SHA-256 against the release manifest, then runs the installer.
set -eu
main() {
    base=${LORE_INSTALL_BASE:-https://github.com/so-what-llc/lore-dev/releases/latest/download}
    case "$(uname -s)" in
        Darwin) os=macos ;;
        Linux) os=linux ;;
        *) echo 'Lore Dev runs on Windows, Mac and Linux.' >&2; exit 1 ;;
    esac
    case "$(uname -m)" in
        arm64|aarch64) arch=aarch64 ;;
        x86_64|amd64) arch=x86_64 ;;
        *) echo "Lore Dev has no version for this processor ($(uname -m))." >&2; exit 1 ;;
    esac
    # A terminal running under Rosetta reports an Intel processor on an Apple one.
    if [ "$os" = macos ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ]; then arch=aarch64; fi
    command -v curl >/dev/null || { echo 'Lore Dev needs curl.' >&2; exit 1; }
    if command -v sha256sum >/dev/null; then sum='sha256sum'; else sum='shasum -a 256'; fi

    dir=$(mktemp -d "${TMPDIR:-/tmp}/lore-dev.XXXXXX")
    trap 'rm -rf "$dir"' EXIT
    trap 'exit 1' INT TERM
    curl -fsSL "$base/manifest.json" -o "$dir/manifest.json"
    flat=$(tr -d ' \r\n\t' < "$dir/manifest.json")
    echo 'Downloading Lore Dev ...'
    for name in lore lore-hook lore-mcp lore-server lorejob lore-watch lore-extract-sandbox lore-cell; do
        key="$name-$os-$arch"
        entry=$(printf '%s' "$flat" | sed -n "s/.*\"$key\":{\([^}]*\)}.*/\1/p")
        url=$(printf '%s' "$entry" | sed -n 's/.*"url":"\([^"]*\)".*/\1/p')
        want=$(printf '%s' "$entry" | sed -n 's/.*"sha256":"\([^"]*\)".*/\1/p')
        [ -n "$url" ] && [ -n "$want" ] || { echo "This release has no version for $os $arch." >&2; exit 1; }
        curl -fsSL "$url" -o "$dir/$name"
        got=$($sum "$dir/$name" | cut -d' ' -f1)
        [ "$got" = "$want" ] || { echo 'Checksum mismatch. Nothing was installed.' >&2; exit 1; }
        chmod 755 "$dir/$name"
    done
    "$dir/lore-cell" install "$@" </dev/null
    echo 'Lore Dev is installed. Restart your coding agent.'
}
main "$@"
