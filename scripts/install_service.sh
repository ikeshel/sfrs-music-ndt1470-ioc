#!/usr/bin/env bash
# Author: Irakli Keshelashvili <i.keshelashvili@gsi.de>
# Install only the MUSIC NDT1470 service using the shared Screen supervisor.
set -euo pipefail

if (( $# > 1 )) || [[ $# == 1 && $1 != --dry-run ]]; then
    echo "Usage: $0 [--dry-run]  (enable and start ioc_nhv on this MUSIC PC)"
    [[ $# == 1 && ( $1 == --help || $1 == -h ) ]] && exit 0
    exit 2
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
installer="$HOME/sfrs-mncl/scripts/install_ioc_services.py"
[[ -r "$installer" ]] || { echo "Missing supervisor installer: $installer" >&2; exit 1; }
[[ -x bin/linux-x86_64/musicNdt1470 ]] || { echo "Build the NDT1470 IOC with make first." >&2; exit 1; }
exec python3 -B "$installer" --project-ioc ioc_nhv "$@"
