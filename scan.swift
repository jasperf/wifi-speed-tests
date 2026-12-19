import CoreWLAN
let c = CWWiFiClient.shared().interface()
print("Current:", c?.ssid() ?? "nil", "RSSI", c?.rssiValue() ?? 0, "ch", c?.wlanChannel()?.channelNumber ?? 0, "rate", c?.transmitRate() ?? 0)
do {
  let n = try c!.scanForNetworks(withName: nil)
  for x in n.sorted(by: { $0.rssiValue > $1.rssiValue }) {
    let band = x.wlanChannel?.channelBand.rawValue ?? 0
    print(x.rssiValue, "dBm", "ch", x.wlanChannel?.channelNumber ?? 0, band == 1 ? "2.4G" : band == 2 ? "5G" : "6G", x.ssid ?? "(hidden)", x.bssid ?? "")
  }
} catch { print("scan error", error) }
