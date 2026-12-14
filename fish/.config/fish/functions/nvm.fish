# Run the existing Bash-based NVM and apply its selected Node version to Fish.
function nvm --description 'Manage Node versions using the existing NVM installation'
    if not set -q NVM_DIR
        set -gx NVM_DIR "$HOME/.nvm"
    end
    if not test -s "$NVM_DIR/nvm.sh"
        printf 'nvm: installation not found at %s\n' "$NVM_DIR" >&2
        return 127
    end

    set -l state_file (mktemp -t fish-nvm.XXXXXXXXXX)
    or return 1
    command bash -c '
        state_file=$1
        shift
        source "$NVM_DIR/nvm.sh" --no-use || exit $?
        nvm "$@"
        result=$?
        printf "%s\n" "$NVM_BIN" > "$state_file"
        exit "$result"
    ' fish-nvm "$state_file" $argv
    set -l result $status
    set -l node_bin (string collect < "$state_file")
    command unlink "$state_file"

    if test $result -eq 0
        set -g fish_user_paths (string match -v -- "$NVM_DIR/versions/node/*/bin" $fish_user_paths)
        set -gx PATH (string match -v -- "$NVM_DIR/versions/node/*/bin" $PATH)
        if test -n "$node_bin"
            set -gx NVM_BIN "$node_bin"
            set -gx NVM_INC (string replace -r '/bin$' /include/node -- "$node_bin")
            fish_add_path --global --path --move "$node_bin"
        else
            set -e NVM_BIN
            set -e NVM_INC
        end
    end
    return $result
end
