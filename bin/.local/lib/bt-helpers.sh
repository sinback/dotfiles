# Bluetooth helper functions. Source from .bashrc; also sourced directly by
# convenience-key scripts (connect-C16, disconnect-C16, ...) so they don't
# need to pull in the rest of the interactive shell.

# Look up the MAC of a paired device by name fragment (case-insensitive,
# matched against device names only, not MACs). Prints the MAC to stdout.
# Refuses to guess: fails with a message on stderr if no name is given, if
# nothing matches, or if several devices match (unless one name matches the
# fragment exactly).
# usage: `btmac "C16"`
btmac() {
    local query=${1-}
    if [[ -z $query ]]; then
        echo "${FUNCNAME[1]:-btmac}: need a device name, e.g. ${FUNCNAME[1]:-btmac} \"C16\"" >&2
        return 2
    fi

    # "Device AA:BB:CC:DD:EE:FF Some Name" -> "AA:BB:CC:DD:EE:FF<TAB>Some Name"
    local matches
    matches=$(bluetoothctl devices | awk -v q="$query" '
        $1 == "Device" {
            name = $0
            sub(/^Device [^ ]+ /, "", name)
            if (index(tolower(name), tolower(q))) print $2 "\t" name
        }')

    if [[ -z $matches ]]; then
        echo "No paired device matching: $query" >&2
        return 1
    fi

    if [[ $(wc -l <<<"$matches") -gt 1 ]]; then
        local exact
        exact=$(awk -F'\t' -v q="$query" 'tolower($2) == tolower(q)' <<<"$matches")
        if [[ -n $exact && $(wc -l <<<"$exact") -eq 1 ]]; then
            matches=$exact
        else
            echo "Several paired devices match '$query'; be more specific:" >&2
            sed 's/^/  /' <<<"$matches" >&2
            return 1
        fi
    fi

    cut -f1 <<<"$matches"
}

# usage: `btconnect "MX Master"`, `btconnect "C16"`, etc.
btconnect() {
    local mac
    mac=$(btmac "$@") || return
    bluetoothctl connect "$mac"
}

# usage: `btdisconnect "C16"`, etc.
btdisconnect() {
    local mac
    mac=$(btmac "$@") || return
    bluetoothctl disconnect "$mac"
}
