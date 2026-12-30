# Gabriel’s Homebrew tap

## SwiftDepot

[SwiftDepot](https://github.com/gabriel/swift-depot) restores locked Swift dependencies
into private Xcode and SwiftPM workspaces. The formula installs the Apple Silicon
release binary and checks its SHA-256. Restoring packages requires macOS 15 or newer,
Git and Xcode with Swift 6.3 or newer.

```sh
brew install gabriel/tap/swiftdepot
swiftdepot --version
```

Homebrew adds this tap as part of the install. To check or upgrade your copy, run

```sh
brew test gabriel/tap/swiftdepot
brew update
brew upgrade gabriel/tap/swiftdepot
```

See [the SwiftDepot examples](https://github.com/gabriel/swift-depot#use-it)
for Xcode projects, workspaces and Swift packages.
