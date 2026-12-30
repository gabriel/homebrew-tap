# Gabriel's Homebrew tap

Install [Project Kit](https://github.com/gabriel/project-kit) to create Mac
apps, iOS apps and Rust command-line tools with ready-to-run mise tasks.

```sh
brew install gabriel/tap/project-kit
project-kit --version
```

## Create a project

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

## Upgrade or verify

```sh
brew upgrade gabriel/tap/project-kit
brew test gabriel/tap/project-kit
```
