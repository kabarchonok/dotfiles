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

- **Oh My Zsh** - ZSH configuration framework
- **Gruvbox theme** - Color scheme for ZSH
- **zsh-syntax-highlighting** - Syntax highlighting plugin
- **zsh-autosuggestions** - Auto-suggestions plugin
- **fnm** - Fast Node Manager (optional)

```bash
# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Install Gruvbox theme
curl -L https://raw.githubusercontent.com/sbugzu/gruvbox-zsh/master/gruvbox.zsh-theme -o ~/.oh-my-zsh/custom/themes/gruvbox.zsh-theme

# Install plugins
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# Install fnm (optional, for Node.js version management)
brew install fnm
```

#### Colorls (`colorls/`)

- **Ruby** - Programming language
- **colorls gem** - Enhanced ls with colors and icons
- **Nerd Font** - Required for icons to display correctly

```bash
# macOS
brew install ruby
gem install colorls

# Install a Nerd Font (if not already installed)
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font
```

**Important:** After installing, configure your terminal to use a Nerd Font for icons to display properly.

## Usage

```bash
# Install all packages
make install

# Remove all symlinks
make uninstall

# Install specific package
stow <package-name>

# Remove specific package
stow -D <package-name>

# Restow (useful after updates)
stow -R <package-name>
```

## Colorls Gruvbox Theme

Custom Gruvbox color scheme for [colorls](https://github.com/athityakumar/colorls).

Both dark and light variants are included:

- `dark_colors.yaml` - Gruvbox Dark
- `light_colors.yaml` - Gruvbox Light

## ZSH Modular Configuration

The ZSH configuration uses a modular approach:

- **`.zshrc`** - Stays local on your machine (Oh My Zsh installation, machine-specific settings)
- **`.zshrc.local`** - Managed in dotfiles, contains portable configurations synced across machines

The main `.zshrc` sources `.zshrc.local` at the end, allowing you to:

- Keep personal configurations in version control
- Maintain machine-specific settings locally
- Add new aliases/functions to `.zshrc.local` and sync across machines

### Setup Instructions

1. **Add the sourcing line to your local `.zshrc`:**

```bash
echo '[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local' >> ~/.zshrc
```

2. **Reload your shell:**

```bash
source ~/.zshrc
```

### What's Included in `.zshrc.local`

- **Environment Variables**: `XDG_CONFIG_HOME` (for lazygit and other XDG-compliant apps)
- **Oh My Zsh Theme**: Gruvbox theme configuration
- **Oh My Zsh Plugins**: git, zsh-syntax-highlighting, zsh-autosuggestions
- **Ruby Environment**: Homebrew Ruby and gem paths
- **Node.js Environment**: fnm (Fast Node Manager) setup
- **Aliases**: colorls with Gruvbox theme

## Resources

- [GNU Stow Manual](https://www.gnu.org/software/stow/manual/stow.html)
- [Managing Dotfiles with GNU Stow](https://systemcrafters.net/managing-your-dotfiles/using-gnu-stow/)
- [Gruvbox Color Scheme](https://github.com/morhetz/gruvbox)
