# Compact system summary for interactive Kitty sessions.
if [[ -n ${KITTY_WINDOW_ID:-} && -t 1 && -z ${BASH_EXECUTION_STRING:-} && -z ${FASTFETCH_SHOWN:-} ]] && command -v fastfetch >/dev/null; then
    export FASTFETCH_SHOWN=1
    if (( COLUMNS >= 64 && LINES >= 13 )); then
        fastfetch
        printf '\n'
    elif (( COLUMNS >= 30 && LINES >= 8 )); then
        fastfetch --logo none --structure title:os:memory
        printf '\n'
    fi
fi

# Keep the host visible on remote sessions and the standard prompt outside Kitty.
if [[ -n ${KITTY_WINDOW_ID:-} && -z ${SSH_CONNECTION:-} && $TERM != dumb && $EUID -ne 0 ]]; then
    PS1='\[\e[38;5;247m\]\u\[\e[0m\]  \[\e[1;37m\]\w\[\e[0m\]  \[\e[38;5;249m\]❯\[\e[0m\] '
fi
