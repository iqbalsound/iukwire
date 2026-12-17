<p align="center"><img src="assets/iukwire-512.png" alt="IUKWire" width="160"></p>

# IUKWire

**See which processes are talking on the network, where the traffic goes, and when connections break, from your terminal.**

IUKWire is a passive, local-first network monitor for Linux, macOS, Windows and FreeBSD. It tracks live TCP, UDP and QUIC connections, attributes them to processes, inspects common protocols, highlights problems, and exports PCAP/PCAPNG for Wireshark.

## Info

- **Author:** Iqbal Uddin Khan (`Assistant Professor | DIT | Hamdard University`)
- **Author Contact:** `iqbalsound@yahoo.com`
- **License:** MIT Open-Source License ([`LICENSE`](LICENSE), Open to You) for the author's additions. Includes Apache-2.0 code; see [`NOTICE`](NOTICE).

## Installation (Linux)

### One command

```bash
git clone https://github.com/iqbalsound/iukwire.git
cd iukwire
bash install.sh
sudo iukwire
```

The script installs the build tools and Rust if needed, builds IUKWire and installs it to `/usr/local/bin`. Run it without `sudo`. It works on Debian, Ubuntu, Kali and Fedora.

To run IUKWire without `sudo`, use `bash install.sh --setcap`. This needs Linux 5.8 or newer and lets any local user capture traffic, so avoid it on shared machines.

### Manual steps (Debian, Ubuntu, Kali)

```bash
# 1. Build tools
sudo apt update
sudo apt install -y git curl build-essential pkg-config clang libpcap-dev libelf-dev zlib1g-dev

# 2. Rust 1.88 or newer (skip if already installed)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"

# 3. Clone and build
git clone https://github.com/iqbalsound/iukwire.git
cd iukwire
cargo build --release --locked

# 4. Install and run
sudo install -m 755 target/release/iukwire /usr/local/bin/
sudo iukwire
```

### Update

```bash
cd iukwire
git pull
bash install.sh
```

## Documentation

- [User manual](USER_MANUAL.md): install, run, controls, filters, lab exercises, troubleshooting
- [Usage reference](USAGE.md): every option in detail
- [Architecture](ARCHITECTURE.md)
- [Security](SECURITY.md)

Use IUKWire only on systems and networks you own or are authorised to monitor.
