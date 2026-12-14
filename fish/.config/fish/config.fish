# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/I779248/.docker/bin"
# End of Docker Desktop section.

# Tool paths migrated from ~/.zshrc and ~/.zprofile.
fish_add_path --global --path --append "$HOME/.docker/bin"
set -gx NVM_DIR "$HOME/.nvm"
if test -s "$NVM_DIR/nvm.sh"
    nvm use --silent default >/dev/null
end
fish_add_path --global --path --move \
    /opt/homebrew/bin \
    /opt/homebrew/sbin \
    "$HOME/.local/bin" \
    /opt/homebrew/opt/openjdk@21/bin \
    "$HOME/.platformio/penv/bin"

if status is-interactive
    if type -q fzf
        fzf --fish | source
        # Ctrl+F opens the directory picker.
        bind \cf fzf-cd-widget
        bind -M insert \cf fzf-cd-widget
        bind --erase \ec
        bind --erase -M insert \ec
    end

    if type -q fastfetch
        fastfetch
    end

    if type -q eza
        alias ls 'eza -lh --no-user --icons=auto'
    end
end

# Hermes Agent command
fish_add_path "$HOME/.local/bin"
test -f "$__fish_config_dir/local-secrets.fish"; and source "$__fish_config_dir/local-secrets.fish"

# Keep local npm tools after system tools to avoid command-name collisions.
fish_add_path --path --move --append "$HOME/node_modules/.bin"

abbr --add of onefetch
abbr --add lg lazygit

