# homebrew-tap

Homebrew formulae for [noelruault](https://github.com/noelruault)'s tools.

## Install

```sh
brew install noelruault/tap/lazyaws
```

That is the whole install. Naming the formula in full taps this repository and trusts the formula in one step, so there is no `brew tap` and no `brew trust` to run. Later, `brew upgrade lazyaws` moves you to the next release.

[lazyaws](https://github.com/noelruault/lazyaws) is a keyboard-driven terminal UI for AWS: ECS, EC2, S3, EKS, ECR, Secrets Manager and VPC networking in one dashboard. The formula installs a prebuilt binary for macOS and Linux on both arm64 and amd64, so no Go toolchain is needed.

## If you tap by hand instead

Homebrew 6 will not load formulae from an untrusted third-party tap, and tapping by hand does not grant that trust the way naming the formula does. So this route is three commands rather than one:

```sh
brew tap noelruault/tap
brew trust noelruault/tap
brew install lazyaws
```

If some *other* untrusted tap is what Homebrew complains about, that is your machine rather than this tap: `brew trust <tap>` the ones you use, or `brew untap` the ones you do not. It blocks every `brew install` until resolved, not only this one.

## About the formulae

Each formula is generated from the release it describes, with hashes read out of that release's own `SHA256SUMS` rather than typed by hand; see `make brew-formula` in the tool's repository. Report issues against the tool, not the tap.
