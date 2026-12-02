#!/bin/bash

install_miniforge() (
    version=26.9.4-2
    system=$(uname -s)
    if [[ "$system" == Darwin ]]; then
        system=MacOSX
    fi
    installer="Miniforge3-$version-$system-$(uname -m).sh"
    download_dir=$(mktemp -d) || exit 1
    trap 'rm -rf "$download_dir"' EXIT
    cd "$download_dir" || exit 1

    url="https://github.com/conda-forge/miniforge/releases/download/$version/$installer"
    if command -v sha256sum >/dev/null; then
        checksum=(sha256sum)
    else
        checksum=(shasum -a 256)
    fi
    curl -fsSLO "$url" &&
        curl -fsSLO "$url.sha256" &&
        "${checksum[@]}" -c "$installer.sha256" &&
        bash "$installer" -b -p "$1"
)

install_miniforge "$HOME/miniconda3" || return 1 2>/dev/null || exit 1
export PATH="$HOME/miniconda3/bin:$PATH"
