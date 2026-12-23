if command -v dircolors > /dev/null; then
    [ -r "$HOME/.dir_colors" ] && eval "$(dircolors "$HOME/.dir_colors")"
else
    export CLICOLOR=1
fi
