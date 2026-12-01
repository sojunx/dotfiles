# dotfiles

macOS setup managed with [GNU Stow](https://www.gnu.org/software/stow/). Each folder is a package mirroring `~`.

| Package   | Links                                   |
| --------- | --------------------------------------- |
| `zsh`     | `~/.zshrc`, `~/.zshenv`, `~/.hushlogin` |
| `git`     | `~/.gitconfig`, `~/.config/git/ignore`  |
| `vim`     | `~/.vimrc`                              |
| `ghostty` | `~/.config/ghostty/config`              |

## Install

### New Mac

```sh
git clone <repo> ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` does, in order:

1. Installs Homebrew (if missing).
2. Installs everything in `Brewfile` (`brew bundle`).
3. Symlinks every package folder into `~` with stow.
4. Applies macOS defaults (Dock, Finder, keyboard, trackpad, screenshots) and restarts Dock/Finder.

Log out and back in once for the keyboard repeat settings to apply.

### Mac that already has config files

Stow will not overwrite real files. Back them up first, then run the installer:

```sh
cd ~
for f in .zshrc .zshenv .gitconfig .vimrc .hushlogin .config/ghostty/config; do
  [ -f "$f" ] && [ ! -L "$f" ] && mv "$f" "$f.bak"
done
~/dotfiles/install.sh
```

### Check it worked

```sh
ls -l ~/.zshrc          # should point to dotfiles/zsh/.zshrc
time zsh -ic exit       # new shell should start in ~0.1s
```

## What's configured

### Shell (zsh, no framework)

No oh-my-zsh: the few useful parts are a handful of lines, and the shell starts in ~0.1s.

- **Prompt:** [Starship](https://starship.rs) — fast Rust prompt (git branch, language versions, command time). Style it with `~/.config/starship.toml` or `starship preset`.
- **Plugins** (from Homebrew): `zsh-autosuggestions` (grey suggestion from history) and `zsh-syntax-highlighting` (colors commands as you type; loaded last on purpose).
- **Completion:** Tab opens a menu you move through with arrow keys; matching ignores case.
- **History:** 10,000 lines in `~/.zhistory`, shared between open terminals, duplicates skipped.
- **Jumping:** `zoxide` replaces `cd` — `cd foo` jumps to the most used folder matching `foo`; normal paths, `cd -` and `cd ..` still work.
- **Fuzzy search:** `fzf` — Ctrl+R history, Ctrl+T insert a file path, Option+C jump to a subfolder.
- **Completion cache:** `compinit` does its full check once a day and reuses `~/.zcompdump` otherwise. If new completions don't show up, `rm ~/.zcompdump` and open a new shell.
- **Runtimes:** `mise` manages language versions (node, python, …), via shims for fast startup. Shims don't load `[env]` vars from `mise.toml`; use `mise exec`/`mise run` if you need them.

### Keys

Emacs-style line editing (zsh's default).

| Key                         | Action                                       |
| --------------------------- | -------------------------------------------- |
| ↑ / ↓                       | History entries starting with what you typed |
| Option + ← / →              | Move one word                                |
| Home / End, Ctrl+A / Ctrl+E | Start / end of line                          |
| Option+Backspace, Ctrl+W    | Delete word before cursor                    |
| Ctrl+U                      | Delete to start of line                      |
| → or End or Ctrl+Space      | Accept the grey suggestion                   |
| Ctrl+R                      | Fuzzy-search history (fzf)                   |

### Ghostty

Font size 13, translucent blurred background, and `macos-option-as-alt` so Option shortcuts work in the shell (side effect: Option no longer types special characters like `ø`).

### Git

`main` as default branch, push sets upstream automatically, fetch prunes deleted branches, credentials in the macOS keychain. `pull` rebases your local commits on top (no merge commits) and auto-stashes uncommitted changes. Conflicts use `zdiff3` markers, diffs use the `histogram` algorithm. Commits use the GitHub noreply email. `~/.config/git/ignore` ignores `.DS_Store` in every repo.

Aliases (in `.zshrc`):

| Alias | Command | Alias | Command |
| --- | --- | --- | --- |
| `g` | `git` | `gd` | `git diff` |
| `gst` | `git status` | `gds` | `git diff --staged` |
| `ga` | `git add` | `gl` | `git pull` |
| `gaa` | `git add --all` | `gp` | `git push` |
| `gc` | `git commit -v` | `glog` | `git log --oneline --decorate --graph` |
| `gcmsg` | `git commit -m` | `gb` | `git branch` |
| `gco` | `git checkout` | `grb` | `git rebase` |
| `gcb` | `git checkout -b` | `gsta` | `git stash push` |
| `gsw` | `git switch` | `gstp` | `git stash pop` |

### Vim

2-space indentation with spaces.

## Add a tool

Create `<tool>/` with paths relative to `~` (e.g. `starship/.config/starship.toml`), then:

```sh
cd ~/dotfiles && stow --no-folding -t ~ <tool>
```

`install.sh` picks up new package folders automatically.
