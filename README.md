# Dotfiles

Stow packages: fastfetch, fish, gh, ghostty, herdr, lazygit, nvim, opencode.

Install GNU Stow, inspect the files, back up any existing configuration, then run:

    stow --no-folding --target="$HOME" fastfetch fish gh ghostty herdr lazygit nvim opencode

Fish loads optional secrets from ~/.config/fish/local-secrets.fish, which is not tracked. GitHub CLI authentication, Fish universal variables, application state, logs and installed dependencies are not tracked.

The live OpenCode config contains credentials and remains outside Stow. examples/opencode.jsonc replaces its API keys with environment references; review it before using it. OpenCode service credentials and its actively updated CLI state remain local.

The Ghostty shader directory is an existing separate Git checkout with local changes. Its active shader and license are copied to examples/ghostty-shaders; the live checkout is untouched. Ghostty currently uses a Mac-specific absolute shader path. On another machine, install the shader and update that path.

Neovim was copied from an existing checkout. The original checkout, including its .git history and uncommitted changes, is in the dotfiles backup created during installation. Its plugins must be installed on a new machine.

Fish includes macOS-specific paths, and other tools may contain machine-specific settings. Review before using on Linux.
