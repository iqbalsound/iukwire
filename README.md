<p align="center"><img src="assets/iukwire-512.png" alt="IUKWire" width="160"></p>

# IUKWire

**See which processes are talking on the network, where the traffic goes, and when connections break, from your terminal.**

IUKWire is a passive, local-first network monitor for Linux, macOS, Windows and FreeBSD. It tracks live TCP, UDP and QUIC connections, attributes them to processes, inspects common protocols, highlights problems, and exports PCAP/PCAPNG for Wireshark.

## Info

- **Author:** Iqbal Uddin Khan (`Assistant Professor | DIT | Hamdard University`)
- **Author Contact:** `iqbalsound@yahoo.com`
- **License:** MIT Open-Source License ([`LICENSE`](LICENSE), Open to You) for the author's additions. Includes Apache-2.0 code; see [`NOTICE`](NOTICE).

## Quick start (Ubuntu / Debian)

```bash
sudo apt install build-essential pkg-config clang libpcap-dev libelf-dev zlib1g-dev
# Rust 1.88 or newer is required: https://rustup.rs
cargo build --release
sudo ./target/release/iukwire
```

## Documentation

- [User manual](USER_MANUAL.md): install, run, controls, filters, lab exercises, troubleshooting
- [Usage reference](USAGE.md): every option in detail
- [Architecture](ARCHITECTURE.md)
- [Security](SECURITY.md)

Use IUKWire only on systems and networks you own or are authorised to monitor.
