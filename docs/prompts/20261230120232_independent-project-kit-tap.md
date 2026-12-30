# Start the independent Homebrew tap with Project Kit

## User requests

> make a command line tool and publish it

> (use homebrew with tap here)

> use github.com/gabriel/homebrew-tap as the tap

> completely clear [https://github.com/gabriel/homebrew-tap](https://github.com/gabriel/homebrew-tap) and start it over.. we dont want to use a fork.. don't care about existing stuff in there

## Delegated tap PR monitoring

Monitor the open PR on codex/project-kit-homebrew in gabriel/homebrew-tap using /Users/local/projects/homebrew-tap. Verify that GitHub Actions finishes on the latest pushed SHA and that the formula installs and passes its Homebrew test. Diagnose failures, commit and push any fixes needed for failures caused by this PR, and recheck each updated head. Report the final SHA and results. Do not merge, publish, change local Homebrew installations, start services or edit other repositories. Follow the user's AGENTS.md instructions. This prompt is logged in docs/prompts/20261230120232_independent-project-kit-tap.md.

### Follow-up during the tap review

I am integrating the newly merged SwiftDepot changes from main myself. Please wait for my merge commit on the PR branch, then monitor that new head and fix only subsequent CI failures. I will append this instruction to the same prompt log.
