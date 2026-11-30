#!/bin/sh
# The rully installer: downloads the latest release binary for the current
# OS and architecture, verifies its checksum, and installs it in
# ~/.local/bin — adding that directory to the PATH when missing.
#
# Usage: curl -fsSL https://raw.githubusercontent.com/Lucasss12/Rully/main/install.sh | sh

set -eu

REPO="Lucasss12/Rully"
INSTALL_DIR="$HOME/.local/bin"

# --- Detect the platform ----------------------------------------------------

os="$(uname -s)"
arch="$(uname -m)"

case "$os" in
    Darwin) platform="apple-darwin" ;;
    Linux) platform="unknown-linux-musl" ;;
    *)
        echo "✗ rully does not auto-install on this system ($os)." >&2
        echo "  Download the binary manually: https://github.com/$REPO/releases/latest" >&2
        exit 1
        ;;
esac

case "$arch" in
    arm64 | aarch64) target="aarch64-$platform" ;;
    x86_64) target="x86_64-$platform" ;;
    *)
        echo "✗ Unsupported architecture: $arch" >&2
        echo "  Try cargo install rully instead." >&2
        exit 1
        ;;
esac

# --- Resolve the latest version ----------------------------------------------

# `releases/latest` redirects to the release page, whose URL carries the tag:
# following it avoids any API call, hence any rate limit.
version="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest" |
    sed 's|.*/tag/v||')"

if [ -z "$version" ]; then
    echo "✗ Could not resolve the latest rully release." >&2
    exit 1
fi

# --- Download and verify ------------------------------------------------------

# `sha256sum` does not exist on macOS: fall back to `shasum -a 256`.
if command -v sha256sum >/dev/null 2>&1; then
    digest() { sha256sum "$1" | cut -d' ' -f1; }
else
    digest() { shasum -a 256 "$1" | cut -d' ' -f1; }
fi

name="rully-v${version}-${target}"
url="https://github.com/$REPO/releases/download/v${version}/${name}.tar.gz"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "→ Downloading rully v${version} (${target})…"
curl -fsSL "$url" -o "$tmp/${name}.tar.gz"

echo "→ Verifying the checksum…"
expected="$(curl -fsSL "https://github.com/$REPO/releases/download/v${version}/checksums-sha256.txt" |
    grep "${name}.tar.gz" | cut -d' ' -f1)"
if [ "$expected" != "$(digest "$tmp/${name}.tar.gz")" ]; then
    echo "✗ Checksum mismatch, the download is corrupted — nothing installed." >&2
    exit 1
fi

# --- Install -------------------------------------------------------------------

mkdir -p "$INSTALL_DIR"
tar xzf "$tmp/${name}.tar.gz" -C "$tmp"
mv "$tmp/rully" "$INSTALL_DIR/rully"
chmod +x "$INSTALL_DIR/rully"

echo "✔ rully ${version} installed in ${INSTALL_DIR}"

# --- The PATH ------------------------------------------------------------------

case ":$PATH:" in
    *":$INSTALL_DIR:"*) ;;
    *)
        rc="$HOME/.zshrc"
        [ "$os" = "Linux" ] && rc="$HOME/.bashrc"
        printf '\nexport PATH="%s:$PATH"    # added by the rully installer\n' "$INSTALL_DIR" >> "$rc"
        echo "⚠ ${INSTALL_DIR} was missing from your PATH: appended to ${rc}"
        echo "  Open a new terminal or run: source ${rc}"
        ;;
esac

echo "→ Then run: rully"
