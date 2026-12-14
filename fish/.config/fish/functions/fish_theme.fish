function fish_theme --description 'Choose an installed Fish prompt'
    set -l choices arrows tide starship hydro pure
    if test (count $argv) -eq 0; or contains -- $argv[1] --list --help -h
        printf 'Installed prompts: %s' (string join ', ' $choices)
        echo
        printf 'Active prompt: %s' $fish_theme_current
        echo
        echo 'Switch with: fish_theme tide (or another name above)'
        return
    end
    if test (count $argv) -ne 1; or not contains -- $argv[1] $choices
        echo 'Usage: fish_theme [arrows|tide|starship|hydro|pure]' >&2
        return 2
    end
    if test "$argv[1]" = starship; and not command -q starship
        echo 'Starship is not installed.' >&2
        return 1
    end
    if not status is-interactive
        echo 'Switch prompts from an interactive Fish shell.' >&2
        return 1
    end
    echo $argv[1] > $__fish_config_dir/theme-selection
    or return 1
    set -l fish_binary (status fish-path)
    exec $fish_binary
end
