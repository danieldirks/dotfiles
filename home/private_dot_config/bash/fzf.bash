if command -v fzf >/dev/null 2>&1; then
    if _shell_fzf_integration="$(fzf --bash 2>/dev/null)" && [ -n "$_shell_fzf_integration" ]; then
        eval "$_shell_fzf_integration"
    else
        _shell_fzf_dir=
        for _shell_fzf_candidate in /usr/share/fzf /opt/homebrew/opt/fzf/shell /usr/local/opt/fzf/shell; do
            if [ -r "$_shell_fzf_candidate/key-bindings.bash" ]; then
                _shell_fzf_dir="$_shell_fzf_candidate"
                break
            fi
        done
        if [ -n "$_shell_fzf_dir" ]; then
            source "$_shell_fzf_dir/key-bindings.bash"
            if [ -r "$_shell_fzf_dir/completion.bash" ]; then
                source "$_shell_fzf_dir/completion.bash"
            fi
        fi
        unset _shell_fzf_dir _shell_fzf_candidate
    fi
    unset _shell_fzf_integration
fi
