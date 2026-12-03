# Takopi Noir — simple Fish prompt with a blank line between commands.
function fish_prompt
    set -l last_status $status

    # Blank line between the previous command output and this prompt.
    printf '\n'

    # Current directory (full path, home shortened to ~).
    set_color C8C0C9
    printf '%s' (string replace -- "$HOME" '~' "$PWD")

    # Git branch when inside a repository.
    if command -q git
        set -l branch (command git branch --show-current 2>/dev/null)
        if test -n "$branch"
            set_color 928B92
            printf ' git:'
            set_color DCA6BC
            printf '%s' "$branch"
        end
    end

    printf ' '
    if test "$last_status" -eq 0
        set_color DCA6BC
    else
        set_color FF708D
    end
    printf '❯ '
    set_color normal
end
