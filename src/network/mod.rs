// Modified by Iqbal Uddin Khan, 2026. See NOTICE.
//! Networking layer for the `iukwire` binary.
//!
//! The analysis core lives in the [`iukwire_core`] library crate. Modules used
//! by the binary are re-exported here to keep its `crate::network::*` paths
//! concise.
//!
//! Process lookup lives in [`iukwire_host`]; [`privileges`] holds the preflight
//! check. libpcap-based capture lives in [`iukwire_capture`] and is re-exported
//! here as [`capture`]; sandboxing and the root uid drop live in `iukwire-sandbox`.

pub mod containers;

#[cfg(feature = "kubernetes")]
pub mod kubernetes;
pub mod privileges;

// Re-exported under the historical path.
pub use iukwire_capture as capture;

// Re-export the analysis modules used by the binary and its tests.
pub use iukwire_core::network::{
    bogon, dns, dns_analytics, dpi, findings, geoip, interface_stats, link_layer, neighbors, oui,
    parser, process_activity, services, tcp_attempts, time_window, tracker, types, util,
};
