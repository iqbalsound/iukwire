# IUKWire User Manual

Version 1.0.0 · Iqbal Uddin Khan, Assistant Professor, DIT, Hamdard University · iqbalsound@yahoo.com

## 1. What IUKWire does

IUKWire watches traffic on your machine without sending probe packets. It shows each connection with its process, protocol, state and data rate. It does not decrypt encrypted traffic.

Only monitor systems and networks you own or have written permission to monitor. Captures can contain sensitive data.

## 2. Installation

You need Rust 1.88 or newer (https://rustup.rs) to build from source.

### Ubuntu / Debian / Kali

```bash
sudo apt install build-essential pkg-config clang libpcap-dev libelf-dev zlib1g-dev
cargo build --release
sudo install -m 755 target/release/iukwire /usr/local/bin/
```

### macOS

```bash
xcode-select --install
cargo build --release
sudo ./target/release/iukwire
```

### Windows

Install [Npcap](https://npcap.com) and the Rust MSVC toolchain, then run `cargo build --release` and start `target\release\iukwire.exe`.

## 3. Permissions (Linux)

Run with `sudo iukwire`, or grant capabilities once (kernel 5.8+):

```bash
sudo setcap 'cap_net_raw,cap_bpf,cap_perfmon+eip' /usr/local/bin/iukwire
iukwire
```

Run `iukwire --doctor` to check privileges, interface, process attribution and sandboxing.

## 4. Running

| Command | Purpose |
|---|---|
| `iukwire` | Start on the default interface |
| `iukwire --list-interfaces` | List capture interfaces |
| `iukwire -i eth0` | Monitor one interface |
| `iukwire --no-resolve-dns` | Turn off reverse DNS lookups |
| `iukwire -f "tcp port 443"` | Capture with a BPF filter |
| `iukwire --theme tokyo-night` | Choose a colour theme |
| `iukwire --help` | All options |

## 5. The five views

Press `1` to `5`, or `Tab` / `Shift+Tab`.

1. **Overview:** live connections and traffic.
2. **Details:** everything known about the selected connection.
3. **Activity:** traffic by process.
4. **Graph:** traffic charts.
5. **Health & Host:** findings, listening sockets, interfaces and DNS.

## 6. Keys

| Key | Action |
|---|---|
| `↑`/`k`, `↓`/`j` | Move up or down |
| `g` / `G` | First or last connection |
| `Enter` | Open details |
| `/` | Filter |
| `Esc` | Go back or clear the filter |
| `a` | Group by process |
| `t` | Show or hide closed connections |
| `c` | Copy the remote address |
| `p` | Service names or port numbers |
| `h` | Help for the current view |
| `q` | Quit |

## 7. Filters

Press `/` and type. Plain text searches all fields. Keywords narrow the search:

| Filter | Finds |
|---|---|
| `process:firefox` | A process |
| `port:22` | An exact port |
| `dport:443` | A destination port |
| `src:192.168` | A source address |
| `dst:example.com` | A destination |
| `sni:api` | A TLS or attributed hostname |
| `app:ssh` | A detected application protocol |
| `state:established` | A connection state |
| `proto:udp` | TCP or UDP |

## 8. Saving evidence

```bash
sudo iukwire --pcap-export capture.pcap        # packets for Wireshark
sudo iukwire --pcapng-export capture.pcapng    # annotated capture
sudo iukwire --json-log events.json            # connection events
sudo iukwire --headless --duration 60 --output json > snapshot.json
```

For forensic work, record the date, host, interface and command, then hash each file:

```bash
sha256sum capture.pcap > capture.pcap.sha256
```

## 9. Lab exercises

1. **Who is talking?** Start IUKWire, browse a site, and identify the process, remote address and protocol.
2. **DNS:** Run `nslookup example.com` and find the query under `app:dns` and in Health & Host.
3. **Refused connection:** Run `curl http://127.0.0.1:9` with `--show-localhost` and find the failed handshake.
4. **Cleartext and encrypted:** Compare what Details shows for an HTTP and an HTTPS request.
5. **Evidence:** Export a PCAP, hash it, and open it in Wireshark.

## 10. Troubleshooting

| Problem | What to try |
|---|---|
| Permission denied | Use `sudo`, or set capabilities (section 3) |
| No connections shown | Check the interface with `--list-interfaces` |
| Process shows as unknown | Run `iukwire --doctor` |
| Build cannot find libpcap | Install `libpcap-dev` |
| Capabilities have no effect | Move the binary off a `nosuid` mount |

Logs are written only when you pass `--log-level`, for example `--log-level debug`.
