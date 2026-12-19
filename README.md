# wifi-speed-tests

Wi-Fi speed and signal comparison, run from a Mac mini (M4) on 2026-12-19 in Bangkok, Thailand (country code TH), on the TOT internet network.

Each network was tested with `networkQuality -s -M 20` (macOS) and `system_profiler SPAirPortDataType`
for link details. Raw numbers are in [`results.csv`](results.csv).

| Network | Band | Ch | Signal | Down | Up | Idle latency | Down resp. |
|---|---|---|---|---|---|---|---|
| Network A 5G | 5 GHz | 153 | -62 dBm | **215 Mbps** | 69 Mbps | 63 ms | 108 ms |
| Network B 5G | 5 GHz | 44 | -74 dBm | 90 Mbps | **133 Mbps** | 89 ms | 220 ms |
| Network A 2.4G | 2.4 GHz | 10 | -48 dBm | 23 Mbps | 41 Mbps | 65 ms | 407 ms |
| Network B 2.4G | 2.4 GHz | 9 | -59 dBm | 22 Mbps | 32 Mbps | 133 ms | 373 ms |

## Findings

- 2.4 GHz is congested (many neighbouring networks on channels 9-10): about 22 Mbps on both
  routers regardless of signal strength.
- 5 GHz is 4-10x faster even at weaker signal.
- Network A 5 GHz is best for download and latency; Network B 5 GHz is best for upload.
- macOS preferred-network order put `Network A 2.4G` first, so it auto-joined the slow band.
  Move the 5 GHz network to the top and disable auto-join for the 2.4 GHz ones.

## Scan

`scan.swift` lists nearby networks with signal, band and channel via CoreWLAN
(`swiftc scan.swift -o scan && ./scan`). SSIDs show as hidden unless the terminal app has
Location Services permission.

Nearby networks at time of test (strongest first, dBm / band / channel): -50 2.4G ch10,
-56 5G ch153, -58 2.4G ch9, -69 2.4G ch5, -73 2.4G ch9, -73 5G ch44, then weaker.

## Preferred network order

`reorder-networks.sh` is the `networksetup` remove-and-re-add approach used to reorder the
preferred networks. It did not work reliably: the list came out alphabetical. Drag the entries
in System Settings > Wi-Fi > Advanced instead; see the caveats in the script header.
