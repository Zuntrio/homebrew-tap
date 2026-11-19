# Zuntrio Homebrew tap

```sh
brew install --cask zuntrio/tap/zuntrio
```

If Homebrew refuses to load the cask from an untrusted tap, trust it once with `brew trust zuntrio/tap`.
Zuntrio is in beta: this tap ships GitHub pre-releases.

Zuntrio needs **Accessibility** access to move windows. Homebrew can't grant it; Zuntrio's welcome window
walks you through it on first launch. See the [Zuntrio README](https://github.com/Zuntrio/zuntrio#readme).

Uninstall with `brew uninstall --cask zuntrio`, or `brew uninstall --zap --cask zuntrio` to also remove
Zuntrio's settings. To also remove its Accessibility entry:
`tccutil reset Accessibility app.zuntrio.Zuntrio`.
