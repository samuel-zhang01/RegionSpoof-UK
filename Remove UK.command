#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
dest=/Library/Extensions/RegionSpoof.kext
[[ -d "$dest" && ! -L "$dest" ]] || { echo 'No matching installation.'; exit 1; }
[[ $(shasum -a 256 "$dest/Contents/MacOS/RegionSpoof" | cut -d' ' -f1) == e91f0febb97f67ba659400156ee1fb1b06a31ff3b7be19af355298c40e08d427 ]] || { echo 'Different version installed. Stopping.'; exit 1; }
backup=$(sudo mktemp -d /private/var/root/RegionSpoof-backup.XXXXXXXX)
sudo mv "$dest" "$backup/"
echo "Moved extension to $backup. Restart into Recovery to restore SIP and Full Security."
