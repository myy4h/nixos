unsetopt BEEP

eval "$(devenv hook zsh)"

mpvp() {
    mpv --playlist-start=$(( $1 - 1 )) .
}

function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
        rm -f -- "$tmp"
}

toggle-sink() {
    local cur
    cur=$(wpctl inspect @DEFAULT_AUDIO_SINK@ | awk 'NR==1{gsub(",","",$2); print $2}')
    if [[ $cur == 56 ]]; then
        wpctl set-default 58
    else
        wpctl set-default 56
    fi
}
