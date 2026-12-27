# dotfiles

How I set up my Macs. One command installs my apps and tools, links my configs
and changes the macOS settings I care about. [mise](https://mise.jdx.dev) does
most of the work. Apple Silicon only.

## Setting up a new Mac

Sign in to the App Store, then run:

```sh
curl -fsSL https://raw.githubusercontent.com/r-priyam/dotfiles/main/install.sh | bash
```

It asks if this is a MacBook or a desktop, and if it's for personal use or work.
Along the way it also asks for:

- your password, a few times
- a yes before some steps: press `y`, because Enter means no
- a GitHub sign-in, in the browser
- a passphrase for the key that signs your commits

If it stops, fix the problem and run `~/Documents/dotfiles/install.sh`. It skips
what's already done. If it complains that a file like `~/.zshrc` already exists,
add `--force-dotfiles`. Your old file is backed up.

Restart when it's finished, then do the rest by hand:

- Sign in to 1Password, Claude, Chrome, WhatsApp and Docker. Run `claude` once to
  sign in to Claude Code.
- Turn on Settings Sync in VS Code.
- Set Vicinae's shortcut to Cmd+Space.
- Pick what you want in Vorssaint. Leave window layout, clipboard history and
  Command Bar off, since Loop and Vicinae do those.
- Turn on Remote Control in Rex, then run `rex/settings.sh` in a Rex tab.
- Allow the permissions Vicinae, Vorssaint and Loop ask for.

Keep iCloud's "Desktop & Documents Folders" off. This repo lives in Documents,
and iCloud can move files out of there to save space.

## Everyday use

Run these from this folder:

| Command | What it does |
|---|---|
| `task update` | Updates all tools and apps. Check the changes, then commit them |
| `task sync` | Gets the latest from GitHub and applies it |
| `task setup` | Applies changes you made here |
| `task setup -- --ask` | Same, but asks the two questions again |
| `task status` | Shows what's missing or different on this Mac |
| `task github` | Signs in to GitHub and sets up signed commits |
| `task fmt` | Formats every file |

To add a tool or app, add a line to one of these and run `task setup`:

| File | What's in it |
|---|---|
| `mise/conf.d/tools.toml` | Languages and dev tools, with exact versions |
| `mise/conf.d/packages.toml` | Apps and other command-line tools |
| `mise/config.work.toml` | Tools for work Macs only |
| `mise/config.personal.toml` | Apps and Dock for personal Macs only |

To add a config file, put it in a folder here and add a line to
`mise/conf.d/dotfiles.toml`. macOS settings are in `mise/conf.d/macos.toml`, with
extras for MacBooks and desktops in `mise/config.macbook.toml` and
`mise/config.desktop.toml`.

Claude Code settings are copied, not linked. After changing them, run
`claude/settings.py save` to copy them back here.

## Private things

This repo is public, so these stay on each Mac:

- `~/.zshrc.local` for work aliases, hosts and tokens
- `~/.gitconfig.local` for the signing key and work email

Each Mac has its own signing key. If you get rid of a Mac, leave its key on
GitHub, or its old commits stop showing as Verified.

## Commit messages

They look like `feat(zsh): add an alias`. Anything else is rejected
([the rules](https://www.conventionalcommits.org)).
