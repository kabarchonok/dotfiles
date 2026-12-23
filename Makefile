.PHONY: all install uninstall plugins fff

PLUGINS := $(HOME)/.local/share/zsh/plugins

# Default: stow all packages
all:
	mkdir -p $(HOME)/.config
	stow --verbose --target=$(HOME) --ignore="\.DS_Store" --restow */
	@if command -v bat >/dev/null; then bat cache --build; fi

# Install all dotfiles
install: plugins all fff

# Zsh plugins, pinned so every machine gets the same versions
plugins:
	@$(call plugin,romkatv/powerlevel10k,v1.20.0)
	@$(call plugin,zsh-users/zsh-autosuggestions,v0.7.1)
	@$(call plugin,zsh-users/zsh-syntax-highlighting,0.8.0)

# same steps install and update: bump the tag above and rerun
define plugin
set -e; d="$(PLUGINS)/$(notdir $(1))"; git init -q "$$d"; \
git -C "$$d" fetch -q --depth 1 https://github.com/$(1) refs/tags/$(2); \
git -C "$$d" -c advice.detachedHead=false checkout -q FETCH_HEAD
endef

# fff MCP server (file search for AI agents). Official installer pinned by commit,
# it installs exactly FFF_VERSION: bump both together.
# Registered in Claude Code / Codex when they are installed.
FFF_VERSION := 0.12.1
FFF_INSTALLER := https://raw.githubusercontent.com/dmtrKovalenko/fff/3a8d621eaaa938c72724d9b9c280cf9bbb749c0b/install-mcp.sh
FFF_BIN := $(HOME)/.local/bin/fff-mcp

fff:
	@"$(FFF_BIN)" --version 2>/dev/null | grep -qF " $(FFF_VERSION) " || { s="$$(curl -fsSL $(FFF_INSTALLER))" && bash -c "$$s"; }
	@if command -v claude >/dev/null; then claude mcp get fff >/dev/null 2>&1 || claude mcp add -s user fff -- "$(FFF_BIN)"; fi
	@if command -v codex >/dev/null; then codex mcp get fff >/dev/null 2>&1 || codex mcp add fff -- "$(FFF_BIN)"; fi

# Remove all symlinks
uninstall:
	stow --verbose --target=$(HOME) --delete */
