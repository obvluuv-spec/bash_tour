#! /bin/bash

banner() {
    printf '\033[36m'
    cat <<'EOF'
 ____ ____  _   _ __  __ _____ _   _ _   _
/ ___/ ___|| | | |  \/  | ____| \ | | | | |
\___ \___ \| |_| | |\/| |  _| |  \| | | | |
 ___) |__) |  _  | |  | | |___| |\  | |_| |
|____/____/|_| |_|_|  |_|_____|_| \_|\___/
EOF
    printf '\033[90m%43s\033[0m\n\n' "by obvLuuv"
}
clear
banner

targets=()

while IFS='=,' read -r nr target name; do
    [[ -z $nr || $nr == \#* ]] && continue
    targets[nr]=$target
    echo "$nr) $name --> $target"
done < "$(dirname "$0")/.env"

read -rp "Choose a Server: " choice

if [[ $choice =~ ^[0-9]+$ && -n ${targets[10#$choice]} ]]; then
    target=${targets[10#$choice]}
    host=${target#*@}

    if ping -c 1 "$host" >/dev/null 2>&1; then
        ssh "$target"
    else
        echo "Error: $host is not reachable" >&2
        exit 1
    fi
else
    echo "Error: invalid choice"
fi
