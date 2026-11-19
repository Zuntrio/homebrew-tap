# Zuntrio Homebrew tap

```sh
brew install --cask zuntrio/tap/zuntrio
```

Zuntrio needs **Accessibility** access to move windows. Homebrew can't grant it; Zuntrio's welcome window
walks you through it on first launch. See the [Zuntrio README](https://github.com/Zuntrio/zuntrio#readme).

Uninstall with `brew uninstall --cask zuntrio`, or `brew uninstall --zap --cask zuntrio` to also remove
Zuntrio's settings. To also remove its Accessibility entry:
`tccutil reset Accessibility app.zuntrio.Zuntrio`.
