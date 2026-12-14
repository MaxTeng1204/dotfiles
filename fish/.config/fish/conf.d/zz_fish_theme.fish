# Load one prompt at a time; fish_theme changes the selection.
set -g fish_theme_current arrows
if test -f $__fish_config_dir/theme-selection
    read -l selected_theme < $__fish_config_dir/theme-selection
    if contains -- $selected_theme arrows tide starship hydro pure
        set -g fish_theme_current $selected_theme
    end
end

if test "$fish_theme_current" != starship
    set -l theme_dir $__fish_config_dir/themes/$fish_theme_current
    if test -d $theme_dir/functions
        set -p fish_function_path $theme_dir/functions
    end
    if test -d $theme_dir/completions
        set -p fish_complete_path $theme_dir/completions
    end
    if status is-interactive
        for file in $theme_dir/conf.d/*.fish
            source $file
        end
        if test "$fish_theme_current" = tide; and not set -q tide_left_prompt_items
            source $theme_dir/functions/_tide_sub_configure.fish
            _load_config lean
            _tide_finish
        end
    end
else if status is-interactive; and command -q starship
    starship init fish | source
end
