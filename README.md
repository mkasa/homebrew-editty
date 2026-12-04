> **This tap is retired.** editty now lives in [mkasa/homebrew-tap](https://github.com/mkasa/homebrew-tap):
>
> ```sh
> brew uninstall mkasa/editty/editty   # if installed from this tap
> brew untap mkasa/editty
> brew tap mkasa/tap && brew trust mkasa/tap && brew install mkasa/tap/editty
> ```

# homebrew-editty

Homebrew tap for [editty](https://github.com/mkasa/editty), a terminal video editor using the kitty graphics protocol.

## Install

```sh
brew tap mkasa/editty
brew install editty
```

editty renders video with the kitty graphics protocol, so run it in a bare
[kitty](https://sw.kovidgoyal.net/kitty/) terminal window — not inside tmux/screen.
