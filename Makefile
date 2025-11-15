.PHONY: all install uninstall

# Default: stow all packages
all:
	stow --verbose --target=$$HOME --restow */

# Install all dotfiles
install: all

# Remove all symlinks
uninstall:
	stow --verbose --target=$$HOME --delete */
