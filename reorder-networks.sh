#!/bin/sh
# Attempt to reorder macOS preferred Wi-Fi networks (first = highest priority).
#
# CAVEAT: on macOS 26 (Darwin 25.5) `networksetup` ignores the index argument and
# the list ends up alphabetical, so this does NOT reliably reorder. It also
# re-saves each entry as "WPA2/WPA3 Personal", and saved passwords may need to be
# re-entered. The dependable way is to drag entries in
# System Settings > Wi-Fi > Advanced > Known Networks.
#
# Usage: ./reorder-networks.sh en1 "NetworkA_5G" "NetworkB_5G" "NetworkB_2.4G" "NetworkA_2.4G"
#   en1  = Wi-Fi interface (find it with: networksetup -listallhardwareports)
#   then the networks in the order you want them, highest priority first.

iface="$1"; shift

# Show the current order.
networksetup -listpreferredwirelessnetworks "$iface"

# Remove every listed network, then add them back at index 0 in reverse order,
# so the first argument ends up on top (when the index is honoured).
for n in "$@"; do
  networksetup -removepreferredwirelessnetwork "$iface" "$n"
done
for n in $(printf '%s\n' "$@" | sed '1!G;h;$!d' | tr ' ' '_'); do :; done
i=$#
while [ "$i" -ge 1 ]; do
  eval "n=\${$i}"
  networksetup -addpreferredwirelessnetworkatindex "$iface" "$n" 0 WPA2
  i=$((i - 1))
done

networksetup -listpreferredwirelessnetworks "$iface"
