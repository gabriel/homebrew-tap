#!/bin/bash
# Use the installed tools and a fresh cache. No signing credentials or uploads.
set -euo pipefail
unset PROJECT_KIT_SWIFTDEPOT SWIFTDEPOT_OFFLINE
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export SWIFTDEPOT_CACHE="$work/shared cache"
depot="$(brew --prefix gabriel/tap/swiftdepot)/bin/swiftdepot"
kit="$(brew --prefix gabriel/tap/project-kit)/bin/project-kit"

selected=""
for developer in "${DEVELOPER_DIR:-$(xcode-select -p)}" /Applications/Xcode*.app/Contents/Developer; do
  if DEVELOPER_DIR="$developer" xcrun swift --version | grep -Eq 'Swift version (6\.([3-9]|[1-9][0-9]+)|[7-9]\.|[1-9][0-9]+\.)'; then
    selected="$developer"
    break
  fi
done
test -n "$selected" || { echo "Swift 6.3 or newer is required" >&2; exit 1; }
export DEVELOPER_DIR="$selected"
xcodebuild -version
cd "$work"
"$kit" new apple Notes --bundle-id org.example.Notes
cd Notes
mise trust
mise install
mise setup
"$depot" --version
mise exec -- swiftdepot --version

# Populate both graphs with the formula binary, then let the project's pinned
# version restore them into separate build directories without a network fetch.
"$depot" --cache "$SWIFTDEPOT_CACHE" --scratch .build/brew-app xcode Notes.xcodeproj --scheme Notes
"$depot" --cache "$SWIFTDEPOT_CACHE" --scratch .build/brew-core package Core
SWIFTDEPOT_OFFLINE=1 mise build
SWIFTDEPOT_OFFLINE=1 mise test
test -d .build/mac/Build/Products/Debug/Notes.app
test -d .build/ios/Build/Products/Debug-iphonesimulator/Notes.app
for target in mac ios test; do
  test -f .build/swiftdepot/"$target"/*/workspace-state.json
done
test ! -e Core/Package.resolved
test ! -e Notes.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved

# Adopt an existing Xcode app and SwiftPM package using the installed CLI.
# Both restores must reuse the graphs populated by the Homebrew binary.
cp mise.toml "$work/original.toml"
"$kit" add swiftdepot
test -x mise-tasks/swiftdepot
mise swiftdepot --offline --incremental build -- -quiet -configuration Debug \
  -destination 'generic/platform=macOS' -derivedDataPath .build/adopted CODE_SIGNING_ALLOWED=NO
test -x .build/adopted/Build/Products/Debug/Notes.app/Contents/MacOS/Notes
"$kit" add swiftdepot Core
(cd Core && mise swiftdepot --offline test)
test ! -e Core/Package.resolved
test ! -e Notes.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved
cmp "$work/original.toml" mise.toml
