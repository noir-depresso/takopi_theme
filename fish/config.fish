# TAKOPI NOIR -- Fish shell configuration
# Put in ~/.config/fish/config.fish
# Global colors override old universal theme colors in active shells.

# Keep your fastfetch helper: temporarily disable line wrapping.
function ff
    printf '\e[?7l'
    command fastfetch
    printf '\e[?7h'
end

# Syntax: primary ivory / pink / rose / rare teal
set -g fish_color_normal FAF7F4
set -g fish_color_command DCA6BC
set -g fish_color_keyword E2657C
set -g fish_color_param FAF7F4
set -g fish_color_option C8C0C9
set -g fish_color_quote 89ADB7
set -g fish_color_operator C8C0C9
set -g fish_color_redirection DCA6BC
set -g fish_color_end E2657C
set -g fish_color_error FF708D
set -g fish_color_escape A4C9DE
set -g fish_color_comment 928B92
set -g fish_color_match DCA6BC
set -g fish_color_cancel E2657C
set -g fish_color_valid_path C8C0C9
set -g fish_color_autosuggestion 777077
set -g fish_color_selection --background=503A48
set -g fish_color_search_match --background=503A48

# Prevent legacy prompt/theme accents from remaining neon.
set -g fish_color_cwd C8C0C9
set -g fish_color_cwd_root FF708D
set -g fish_color_user DCA6BC
set -g fish_color_host 928B92
set -g fish_color_host_remote A4C9DE
set -g fish_color_status FF708D

# Completion pager
set -g fish_pager_color_prefix DCA6BC
set -g fish_pager_color_completion FAF7F4
set -g fish_pager_color_description 928B92
set -g fish_pager_color_progress 777077
set -g fish_pager_color_selected_background --background=503A48
set -g fish_pager_color_selected_prefix F1BED0
set -g fish_pager_color_selected_completion FAF7F4
set -g fish_pager_color_selected_description C8C0C9
