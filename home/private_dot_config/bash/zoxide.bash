if command -v zoxide >/dev/null 2>&1; then
    if _shell_zoxide_integration="$(zoxide init bash 2>/dev/null)" && [ -n "$_shell_zoxide_integration" ]; then
        eval "$_shell_zoxide_integration"
    fi
    unset _shell_zoxide_integration
fi
