#!/bin/sh
# Builds "Blood of Argus.app": ./make-app.sh [folder] [universal]. Run it on a Mac with Blood 0.0.28 on the PATH.
# Run the universal build on an Intel Mac: the Intel half is a plain build for this machine.
set -eu
cd "$(dirname "$0")"
out=${1:-build}
mkdir -p "$out"
app="$out/Blood of Argus.app/Contents"
mkdir -p "$app/MacOS" "$app/Resources/fonts"
if [ "${2:-}" = universal ]; then
    blood build blood_of_argus.app.main --release --target macos-arm64 -o "$out/arm64"
    blood build blood_of_argus.app.main --release -o "$out/x86_64"
    lipo -create "$out/arm64" "$out/x86_64" -output "$app/MacOS/blood-of-argus"
else
    blood build blood_of_argus.app.main --release -o "$app/MacOS/blood-of-argus"
fi
if [ -f art/icon.png ]; then
    set="$out/icon.iconset"
    mkdir -p "$set"
    for n in 16 32 128 256 512; do
        sips -z $n $n art/icon.png --out "$set/icon_${n}x${n}.png" >/dev/null
        sips -z $((n * 2)) $((n * 2)) art/icon.png --out "$set/icon_${n}x${n}@2x.png" >/dev/null
    done
    iconutil -c icns "$set" -o "$app/Resources/icon.icns"
fi
cp LICENSE "$app/Resources/" 2>/dev/null || true
cp art/fonts/Fell.ttf art/fonts/Fell-Italic.ttf art/fonts/Mono.ttf art/fonts/OFL.txt "$app/Resources/fonts/"
cat > "$app/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Blood of Argus</string>
<key>CFBundleDisplayName</key><string>Blood of Argus</string>
<key>CFBundleIdentifier</key><string>io.github.lordr-dev.blood-of-argus</string>
<key>CFBundleExecutable</key><string>blood-of-argus</string>
<key>CFBundleIconFile</key><string>icon</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
P
codesign --force --sign - "$out/Blood of Argus.app"
echo "Built $out/Blood of Argus.app"
