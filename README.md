# Gabriel’s Homebrew tap

## Build an Apple app with both tools

On Apple Silicon with macOS 15 or newer, install Xcode with Swift 6.3 or
newer and the Mac and iOS SDKs. Then run the following commands.

```sh
brew install gabriel/tap/project-kit gabriel/tap/swiftdepot
project-kit new apple Notes --bundle-id com.example.Notes
cd Notes
mise install
mise build
mise test
```

If mise requests trust, review `mise.toml` and run `mise trust`. New Apple apps
pin SwiftDepot through mise, so installing only Project Kit also works.
The Homebrew `swiftdepot` command is available outside those projects.
Both can use `~/Library/Caches/swiftdepot` as the shared cache.

A new app needs no `Package.resolved`. After changing dependencies, run
`mise resolve` and commit any lockfiles that SwiftPM or Xcode creates.
After the first build, try `SWIFTDEPOT_OFFLINE=1 mise build` with the same
toolchain and packages.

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

## Project Kit

Install [Project Kit](https://github.com/gabriel/project-kit) to create Mac
apps, iOS apps and Rust command-line tools with ready-to-run mise tasks.

```sh
brew install gabriel/tap/project-kit
project-kit --version
```

### Create a project

Choose one of these starters. Apple projects need Xcode with the SDKs for
your platforms.

```sh
project-kit new mac Notes
project-kit new ios Pocket
project-kit new apple Sketch --bundle-id com.example.Sketch
project-kit new rust note-tool
```

In the new project directory, run `mise install`, `mise build` and `mise test`.
Mac starters include `mise beta`. iOS starters include `mise testflight`.
See the [Project Kit guide](https://github.com/gabriel/project-kit#mac-betas)
for signing, TestFlight setup and adding these tasks to existing apps.

### Add SwiftDepot to an existing app

From a trusted checkout, use the installed CLI to generate a standalone task.

```sh
project-kit add swiftdepot
mise swiftdepot build
```

Review and commit `mise-tasks/swiftdepot`. Your current build tasks and tool
pins stay in place. See the [adoption guide](https://github.com/gabriel/project-kit#use-swiftdepot-in-an-existing-app)
for explicit Xcode schemes, workspaces, local packages and offline restores.

### Upgrade or verify

```sh
brew upgrade gabriel/tap/project-kit
brew test gabriel/tap/project-kit
```
