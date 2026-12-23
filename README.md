# Dotfiles

Personal configuration files managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Requirements

### Core Tools

- [GNU Stow](https://www.gnu.org/software/stow/) - Symlink farm manager for dotfiles
- macOS or Linux

### Package Dependencies

Different packages require different dependencies:

#### Neovim (`nvim/`)

- **Neovim** v0.9.0+ - Main editor
- **fzf** - Fuzzy finder (required for fzf-lua)
- **ripgrep (rg)** - Fast search tool (required for live grep)
- **bat** - Better cat with syntax highlighting (optional, for file preview)
- **Nerd Font** - Font with icons (e.g., JetBrains Mono Nerd Font)

```bash
brew install neovim fzf ripgrep bat
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font
```

#### ZSH (`zsh/`)

- **zsh**, **git**, **make**, **curl** - required; Oh My Zsh is not used
- **fnm** - optional, enabled only when installed

```bash
# macOS
brew install stow

# Debian / Ubuntu
sudo apt install zsh stow make git curl
chsh -s "$(command -v zsh)"
```

#### Git, Lazygit, bat (`git/`, `lazygit/`, `bat/`)

- **git-delta** - diff pager; without it git falls back to `less`
- **lazygit** - its diff view needs delta and the theme/syntax from `bat/`
- **bat** - builds the cache that delta reads them from (`make install` does it)

```bash
brew install git-delta lazygit bat
```

Name, email and signing key are per machine, in `~/.gitconfig.local` (not in git).
Repositories in `~/hb-projects` also read `~/.gitconfig-hb`.

## Usage

```bash
# Zsh plugins + all packages + fff MCP server
make install

# Only zsh plugins / only fff
make plugins
make fff

# Remove all symlinks
make uninstall

# Install specific package
stow <package-name>

# Remove specific package
stow -D <package-name>

# Restow (useful after updates)
stow -R <package-name>
```

## ZSH

The same prompt, completion and key bindings on macOS and Linux:

- **`.zshrc`** - shared config, versioned here
- **`.p10k.zsh`** - Powerlevel10k prompt, versioned here
- **`~/.zshrc.local`** - this machine only (extra `PATH`, tokens, hooks), **not in git**, sourced last

`make plugins` puts Powerlevel10k, zsh-autosuggestions and zsh-syntax-highlighting into
`~/.local/share/zsh/plugins` at the versions pinned in the `Makefile`. To update, change the version and rerun it.

Stow never overwrites files. If the machine already has its own `~/.zshrc` or `~/.p10k.zsh`, rename them
before `make install` and move the machine-specific lines to `~/.zshrc.local`.

## fff

`make fff` installs the [fff](https://github.com/dmtrKovalenko/fff) MCP server to `~/.local/bin/fff-mcp`
and registers it in Claude Code and Codex if they are installed.

## Resources

- [GNU Stow Manual](https://www.gnu.org/software/stow/manual/stow.html)
- [Managing Dotfiles with GNU Stow](https://systemcrafters.net/managing-your-dotfiles/using-gnu-stow/)
