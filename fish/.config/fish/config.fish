source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

if command -q code
    set -gx EDITOR "code --wait"
end
set -gx OPENCODE_EXPERIMENTAL_PLAN_MODE 1
set -gx WARP_ENABLE_WAYLAND 1
set -gx BUN_INSTALL ~/.bun
set -gx PNPM_HOME ~/.local/share/pnpm

# Missing directories are skipped
fish_add_path --path $PNPM_HOME/bin ~/.local/bin $BUN_INSTALL/bin ~/.opencode/bin

if status is-interactive
    set -gx GPG_TTY (tty)

    # Pure prompt
    set -g pure_color_git_branch pure_color_success
    set -g pure_color_git_dirty pure_color_warning
    set -g pure_show_numbered_git_indicator true
    set -g pure_show_exit_status true
    set -g pure_symbol_exit_status_prefix "✘ "
    set -g pure_show_jobs true
    set -g pure_color_jobs pure_color_info
    set -g pure_threshold_command_duration 2
end
