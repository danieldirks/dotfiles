if command -v asdf >/dev/null 2>&1; then
    if _shell_asdf_completion="$(asdf completion bash 2>/dev/null)" && [ -n "$_shell_asdf_completion" ]; then
        eval "$_shell_asdf_completion"
    elif [ -r "${ASDF_DATA_DIR:-$HOME/.asdf}/asdf.sh" ]; then
        source "${ASDF_DATA_DIR:-$HOME/.asdf}/asdf.sh"
    fi
    unset _shell_asdf_completion
fi
