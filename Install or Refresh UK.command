#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "$(dirname "$0")"
if [[ $(sw_vers -buildVersion) != 26C91 || $(uname -m) != arm64 ]]; then echo 'Different OS build or hardware. Stop for compatibility review.'; exit 1; fi
if ! csrutil status | grep -Eq 'Kext Signing:[[:space:]]*disabled'; then echo 'Stopped. This package requires the custom kext exception in Recovery. Nothing installed.'; exit 1; fi
dest=/Library/Extensions/RegionSpoof.kext
if [[ -L "$dest" ]]; then exit 1; fi
if [[ ! -e "$dest" ]]; then
  temp=$(sudo mktemp -d /Library/Extensions/.ukstage.XXXXXXXX)
  sudo mkdir -p "$temp/Contents/MacOS" "$temp/Contents/_CodeSignature"
  for part in Info.plist MacOS/RegionSpoof _CodeSignature/CodeResources; do
    sudo install -o root -g wheel -m 644 "Payload/Contents/$part" "$temp/Contents/$part"
  done
  sudo chmod 755 "$temp/Contents/MacOS/RegionSpoof"
  sudo /bin/bash -c 'cd "$1" && /usr/bin/shasum -a 256 -c -' verify "$temp" <<'HASH'
6686de10a28a2fe11b36cbb86dcbacc827cfc4ea116b4dabf1845e5aee629e9b  Contents/_CodeSignature/CodeResources
e91f0febb97f67ba659400156ee1fb1b06a31ff3b7be19af355298c40e08d427  Contents/MacOS/RegionSpoof
49ed6d53e580744be68a4abd8c4cfcb0c5293d9386d20570eebb6b854ae7b3b6  Contents/Info.plist
HASH
  sudo chmod 755 "$temp"
  sudo mv "$temp" "$dest"
fi
[[ $(shasum -a 256 "$dest/Contents/MacOS/RegionSpoof" | cut -d' ' -f1) == e91f0febb97f67ba659400156ee1fb1b06a31ff3b7be19af355298c40e08d427 ]] || { echo 'Another version is installed. Stopping.'; exit 1; }
codesign --verify --strict "$dest"
uk_active() { ioreg -rd1 -c IOPlatformExpertDevice | grep '"region-info" = <422f4100' >/dev/null; }
if ! uk_active; then
  sudo kmutil load -p "$dest" || echo 'Check the macOS message above for approval or restart instructions.'
  sleep 3
fi
if ! uk_active; then echo 'UK region is not active. Check Privacy & Security, restart if requested, then run this tool again.'; exit 1; fi
sudo killall -TERM eligibilityd || echo 'Eligibility service was idle or could not be stopped.'
sleep 2
notifyutil -p AppleLanguagePreferencesChangedNotification
sleep 4
/bin/bash 'Check UK.command'
