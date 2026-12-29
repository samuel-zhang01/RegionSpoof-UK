# RegionSpoof UK

Experimental UK build **1.0.1** for an Apple M4 Pro running **macOS 27.3.1 (26C91)**. The installed kernel extension reports the UK sales code `B/A` in memory and leaves the manufacturing country alone. It does not change the Apple Account, language, physical location or firmware.

[Region codes and test results](REGIONS.md) · **UK only.** No other target is selectable in this release.

**Already installed?** Start with [Check UK.command](<Check UK.command>). If the region is B/A, all three answers are 4 and the model says available, no refresh is needed.

[Phone guide](UK-RegionSpoof-Guide.pdf) · [Source](src) · [Checksums](SHA256SUMS) · [Restore full security](#restore-full-security)

The phone guide was written before testing. Use the root of your clone in place of its example folder. The results below supersede its pre-install status.

## What was verified

After approval and restart, macOS loaded `com.local.RegionSpoof` 1.0.1. All three eligibility answers were 4. Once downloads completed, the local Foundation Models framework answered a test prompt and the Siri AI app correctly answered a typed calculation. Voice activation and every cloud feature were not tested. No separate startup daemon is bundled.

**Security trade-off.** The UK code provides no security benefit. This unofficial, locally signed extension runs in the kernel. The tested configuration disables kext signing and kernel integrity protections, and can leave the boot policy Permissive. Some iPhone or iPad apps may stop working. Restoring full protection is expected to prevent this build loading. Keep a current backup before changing startup policy.

## Restore a clean copy

Use an empty destination and GitHub CLI. Skip cloning if this folder already exists.

```sh
mkdir -p ~/GitHub
gh repo clone samuel-zhang01/RegionSpoof-UK ~/GitHub/RegionSpoof-UK
cd ~/GitHub/RegionSpoof-UK
shasum -a 256 -c SHA256SUMS
sw_vers
/bin/bash 'Check UK.command'
```

The checksum list detects changes relative to this snapshot. Verify the repository and revision independently before trusting privileged code. Stop on a mismatch. Keep the scripts, src and Payload together. Xcode with the FoundationModels SDK is needed for the Swift availability check. The other diagnostics can still print if Swift is unavailable.

## Installation on the tested build

1. Check the build number. The installer deliberately stops on a different build or architecture. Do not overwrite a different installed version. Review the scripts and source first.
2. If the custom policy is already set, skip to step 4. Otherwise shut down, hold the power button until startup options appear, choose **Options > Continue** and authenticate. In **Utilities > Startup Security Utility**, select the current macOS disk and open **Security Policy**. Select **Reduced Security** and allow user management of kernel extensions from identified developers. Leave remote management unchecked. Confirm.
3. In the same Recovery session open **Utilities > Terminal**. Run `csrutil enable --without kext` after changing the startup policy. If rejected, stop and restore security below. Restart normally. Check `csrutil status`. The tested configuration shows Kext Signing and Kernel Integrity Protections disabled, with filesystem, NVRAM, debugging and authenticated root protections enabled. Do not disable all SIP.
4. From the project root, run `/bin/bash 'Install or Refresh UK.command'` or double-click the file in Finder. Enter the administrator password only in the local system prompt or Terminal. The installer stages the bundled files, checks their hashes and installs to `/Library/Extensions/RegionSpoof.kext`. It requests a load if needed. When B/A is active it restarts the eligibility service and posts a language preferences notification to trigger a new check.
5. If macOS reports approval required (error 27), open **System Settings > Privacy & Security**. Approve only the expected extension and restart when prompted. Run the checker first. If the region is active but eligibility is stale, run the installer once more to refresh.
6. Keep macOS and Siri on English (United Kingdom). Leave the Mac on power and Wi-Fi during downloads. Reopen **System Settings > Siri** and test a typed request in Siri AI. Test “Hey Siri” separately.

## Reading the results

| Check | Expected | If different |
| --- | --- | --- |
| Region and loaded extension | B/A and version 1.0.1 | CH/A means the UK override is absent. Check approval, build and reboot status. |
| GREYMATTER | 4 | Check language, account and region. This result alone does not establish Siri availability. |
| SIRI_WITH_APP_INTENTS and FOUNDATION_MODELS | Both 4 | A 2 means ineligible. Check the device region and refresh once on the supported build. |
| SystemLanguageModel | available | modelNotReady can mean downloads are pending. deviceNotEligible indicates an eligibility issue. |
| Siri AI | Answers a new request | Check Settings and network connectivity. ChatGPT is optional and separate. |

After an OS update, run the checker before making any changes. A new build requires a compatibility review. Do not remove the version check or assume a reinstall is required. Do not edit or lock Apple's eligibility files. If a check fails, retain the exact error locally.

## Restore full security

1. From the project root run `/bin/bash 'Remove UK.command'`. It matches the installed executable by hash and moves the bundle into a private root backup folder. It stops if another version is installed. Save the printed location. Moving files does not unload running code.
2. Shut down and hold power for startup options. Choose **Options > Continue**. In Recovery Terminal run `csrutil enable` and confirm. In Startup Security Utility select the startup disk, choose **Full Security**, authenticate and restart.
3. Run `csrutil status` and `csrutil authenticated-root status`. Both should report enabled. Confirm Full Security separately in Startup Security Utility. Run the checker to confirm the extension is absent and the original region has returned. If the Mac cannot start normally, use Recovery to restore Full Security and seek Apple support.

## Source and maintenance

Adapted from [SkyBlue997/enableMacosAI](https://github.com/SkyBlue997/enableMacosAI/tree/b196fd966662a7c5ea0ee91be8c21c9759e0d12c) under [Apache 2.0](LICENSE). Local changes replace LL/A with B/A, omit the country-of-origin override, check property writes, bump the version and provide manual installation, checking and removal. The original US loader is excluded.

The archived Payload contains the exact installed executable, Info.plist and ad-hoc signature resources. [build.sh](build.sh) compiles a separate review copy with Xcode and Apple Silicon kernel headers. Run `/bin/bash build.sh` from the project root. It never installs or replaces the archive. Compiler, SDK and signing differences can change the output. The install and removal tools pin the archived hashes. Reassess compatibility, update checksums in both tools and verify a new build independently before packaging another revision.

[Apple kernel security](https://support.apple.com/guide/security/securely-extending-the-kernel-sec8e454101b/web) · [Apple SIP recovery](https://developer.apple.com/documentation/security/disabling-and-enabling-system-integrity-protection)
