#!/usr/bin/env bash
# IUKWire installer for Linux (Debian/Ubuntu/Kali and Fedora).
# Usage: ./install.sh [--setcap]
set -euo pipefail

SETCAP=0
case "${1:-}" in
    "") ;;
    --setcap) SETCAP=1 ;;
    -h|--help) echo "Usage: ./install.sh [--setcap]"; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
esac

step() { printf '\n==> %s\n' "$1"; }
cd "$(dirname "$(readlink -f "$0")")"
[ -f Cargo.toml ] || { echo "Run this script from the IUKWire repository." >&2; exit 1; }

# Running the whole script with sudo would leave root-owned build files.
if [ "$(id -u)" -eq 0 ] && [ -n "${SUDO_USER:-}" ]; then
    echo "Run ./install.sh without sudo. It asks for your password when needed." >&2
    exit 1
fi
SUDO=""
[ "$(id -u)" -eq 0 ] || SUDO="sudo"

step "Installing build dependencies"
if command -v apt-get >/dev/null; then
    $SUDO apt-get update
    $SUDO apt-get install -y curl ca-certificates build-essential pkg-config clang \
        libpcap-dev libelf-dev zlib1g-dev libcap2-bin
elif command -v dnf >/dev/null; then
    $SUDO dnf install -y curl ca-certificates gcc make pkgconf-pkg-config clang \
        libpcap-devel elfutils-libelf-devel zlib-devel libcap
else
    echo "Unsupported distribution. See USER_MANUAL.md." >&2
    exit 1
fi

step "Checking Rust (1.88 or newer)"
export PATH="$HOME/.cargo/bin:$PATH"
rust_ok() {
    command -v cargo >/dev/null && command -v rustc >/dev/null &&
        [ "$(printf '1.88.0\n%s\n' "$(rustc --version | awk '{print $2}')" | sort -V | head -n1)" = "1.88.0" ]
}
if ! rust_ok; then
    if command -v rustup >/dev/null; then
        rustup toolchain install stable --profile minimal
        rustup default stable
    else
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
            sh -s -- -y --profile minimal
    fi
    hash -r
    rust_ok || { echo "Rust 1.88 or newer is still not available." >&2; exit 1; }
fi
rustc --version

step "Building IUKWire (this can take several minutes)"
cargo build --release --locked

step "Installing to /usr/local/bin"
BIN="${CARGO_TARGET_DIR:-target}/release/iukwire"
$SUDO install -m 755 "$BIN" /usr/local/bin/iukwire

if [ "$SETCAP" -eq 1 ]; then
    step "Granting capture capabilities (any local user can then capture traffic)"
    $SUDO setcap 'cap_net_raw,cap_bpf,cap_perfmon+eip' /usr/local/bin/iukwire
    RUN="iukwire"
else
    RUN="sudo iukwire"
fi

step "Done"
/usr/local/bin/iukwire --version
echo "Check the setup:  $RUN --doctor"
echo "Start IUKWire:    $RUN"
