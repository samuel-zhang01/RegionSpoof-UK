#!/bin/bash
set -eu
SDK="$(xcrun --show-sdk-path)"
flags=(-arch arm64e -isysroot "$SDK" -I"$SDK/System/Library/Frameworks/Kernel.framework/Headers" -DKERNEL -DKERNEL_PRIVATE -DAPPLE -fno-builtin -fno-common -fapple-kext -mkernel -O2)
cd "$(dirname "$0")"
out=$(mktemp -d /private/tmp/RegionSpoof-review.XXXXXXXX)
echo "Review build folder: $out"
mkdir -p "$out/RegionSpoof.kext/Contents/MacOS"
cp -RX src "$out/src"
cd "$out"
xcrun clang++ "${flags[@]}" -DDRIVER_PRIVATE -DNeXT -std=c++17 -fno-rtti -fno-exceptions -c src/RegionSpoof.cpp -o RegionSpoof.o
xcrun clang "${flags[@]}" -c src/kmod_info.c -o kmod_info.o
# Omit the source-only change notice to reproduce the archived plist.
sed "/^<!-- UK adaptation:/d" src/Info.plist > RegionSpoof.kext/Contents/Info.plist
xcrun clang++ -arch arm64e -isysroot "$SDK" -nostdlib -fapple-kext -Xlinker -kext -lkmod -lkmodc++ -lcc_kext -o RegionSpoof.kext/Contents/MacOS/RegionSpoof {RegionSpoof,kmod_info}.o
codesign -f -s - RegionSpoof.kext
codesign --verify --strict RegionSpoof.kext
