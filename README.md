# homebrew-tap

Homebrew formulae for [noelruault](https://github.com/noelruault)'s tools.

## Install

| Tool | What it does | Install |
|---|---|---|
| [lazyaws](https://github.com/noelruault/lazyaws) | Keyboard-driven terminal UI for AWS: ECS, EC2, S3, EKS, ECR, Secrets Manager and VPC networking in one dashboard | `brew install noelruault/tap/lazyaws` |
| [loopctl](https://github.com/noelruault/loopctl) | Runs a coding agent over a backlog, one task at a time, until it is done | `brew install noelruault/tap/loopctl` |
| [pixelize](https://github.com/noelruault/pixelize) | Resizes images and reduces their colors to a palette | `brew install noelruault/tap/pixelize` |
| [router](https://github.com/noelruault/router) | Runs a markdown checklist with Claude Code, picking a model for each item by its difficulty | `brew install noelruault/tap/router` |
| [taptics](https://github.com/noelruault/taptics) | Mac menu bar app for trackpad gestures, window layouts and clicking with the keyboard | `brew install noelruault/tap/taptics` |

That is the whole install. Naming the formula in full taps this repository and trusts the formula in one step, so there is no `brew tap` and no `brew trust` to run. Later, `brew upgrade <tool>` moves you to the next release.

lazyaws and pixelize install a prebuilt binary for macOS and Linux on both arm64 and amd64. loopctl and router are compiled on your machine: Homebrew downloads Go for that by itself. taptics is compiled too, with Apple's command line tools, and needs macOS 14 or later.

## If you tap by hand instead

Homebrew 6 will not load formulae from an untrusted third-party tap, and tapping by hand does not grant that trust the way naming the formula does. So this route is three commands rather than one:

```sh
brew tap noelruault/tap
brew trust noelruault/tap
brew install lazyaws
```

If some *other* untrusted tap is what Homebrew complains about, that is your machine rather than this tap: `brew trust <tap>` the ones you use, or `brew untap` the ones you do not. It blocks every `brew install` until resolved, not only this one.

## About the formulae

The hashes of the prebuilt tools are the ones published with each release. The lazyaws formula is generated: see `make brew-formula` in its repository. Report issues against the tool, not the tap.
