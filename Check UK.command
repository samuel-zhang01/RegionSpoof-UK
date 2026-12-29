#!/bin/bash
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
csrutil status
ioreg -rd1 -c IOPlatformExpertDevice | sed -n 's/.*"region-info" = <\([0-9a-f]*\)>.*/\1/p' | xxd -r -p | tr -d '\000'
echo ' (expected B/A for this build)'
kmutil showloaded --list-only 2>/dev/null | grep -F com.local.RegionSpoof || echo 'RegionSpoof is not loaded.'
for name in GREYMATTER SIRI_WITH_APP_INTENTS FOUNDATION_MODELS; do
  echo "$name (4 means eligible)"
  /usr/libexec/PlistBuddy -c "Print :OS_ELIGIBILITY_DOMAIN_${name}:os_eligibility_answer_t" /private/var/db/eligibilityd/eligibility.plist
done
xcrun swift -e 'import FoundationModels; print(SystemLanguageModel.default.availability)'
