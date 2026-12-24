# Bluetooth helper functions. Source from .bashrc; also sourced directly by
# convenience-key scripts (connect-C16, disconnect-C16, ...) so they don't
# need to pull in the rest of the interactive shell.

# usage: `btconnect "MX Master"`, `btconnect "C16"`, etc.
btconnect() {
    local mac=$(bluetoothctl devices | grep -i "$1" | awk '{print $2}' | head -1)
    if [[ -z "$mac" ]]; then
        echo "No paired device matching: $1"
        return 1
    fi
    bluetoothctl connect "$mac"
}

# usage: `btdisconnect "C16"`, etc.
btdisconnect() {
    local mac=$(bluetoothctl devices | grep -i "$1" | awk '{print $2}' | head -1)
    if [[ -z "$mac" ]]; then
        echo "No paired device matching: $1"
        return 1
    fi
    bluetoothctl disconnect "$mac"
}

# Look up the MAC of a paired device by name fragment (case-insensitive).
# Prints the MAC to stdout, returns nonzero if not found.
btmac() {
    local mac=$(bluetoothctl devices | grep -i "$1" | awk '{print $2}' | head -1)
    [[ -z "$mac" ]] && return 1
    echo "$mac"
}
