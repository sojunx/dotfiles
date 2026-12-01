# dotfiles

My macOS setup. Each folder is linked into `~` with [GNU Stow](https://www.gnu.org/software/stow/).

## Install

```sh
git clone https://github.com/sojunx/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

This installs Homebrew and the `Brewfile`, links every folder into `~`, and sets macOS defaults. Log out and back in once afterwards.

If a config file already exists (e.g. `~/.zshrc`), stow won't overwrite it — move it away first.

## What's inside

- **zsh** — no framework, starts in ~0.1s. Starship prompt, autosuggestions, syntax highlighting, zoxide (`cd foo` jumps to folders), fzf (Ctrl+R history), mise (language versions).
- **git** — `main` by default, pull rebases, `.DS_Store` ignored everywhere. Short aliases: `gst`, `ga`, `gc`, `gcmsg`, `gco`, `gd`, `gl`, `gp`, `glog`, … (see `zsh/.zshrc`).
- **ghostty** — translucent background, Option works as Alt.
- **vim** — 2-space indentation.

## Add a tool

Put its config in `<tool>/` with paths relative to `~`, then:

```sh
cd ~/dotfiles && stow --no-folding -t ~ <tool>
```

## License

[MIT](LICENSE)
