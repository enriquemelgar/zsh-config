# Zsh configuration

Personal Zsh configuration managed with [Zim](https://zimfw.sh/) and versioned with [Jujutsu](https://martinvonz.github.io/jj/).

## Install

```sh
git clone https://github.com/enriquemelgar/zsh-config.git
cd zsh-config
./install.sh
```

The installer backs up existing `.zshrc`, `.zimrc`, `.zprofile`, and `.local/bin/env` files under `~/.zsh-config-backups/` before replacing them.

The configuration is intended for macOS/Homebrew. Zim bootstraps itself on first shell startup if it is not already installed.
