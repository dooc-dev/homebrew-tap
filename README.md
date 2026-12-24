# dooc Homebrew tap

```sh
brew install dooc-dev/tap/dooc
```

Upgrade with `brew update && brew upgrade dooc`.

The Update workflow points `Formula/dooc.rb` at the latest [dooc release](https://github.com/dooc-dev/dooc/releases/latest) every hour, using that release's `SHA256SUMS`. To update sooner, run `gh workflow run update.yml -R dooc-dev/homebrew-tap`. Edit anything else in the formula here.
