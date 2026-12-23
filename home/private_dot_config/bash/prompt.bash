__prompt_command() {
    local EXIT="$?"
    local R='\[\e[0;31m\]'
    local G='\[\e[0;32m\]'
    local Y='\[\e[0;33m\]'
    local B='\[\e[0;34m\]'
    local C='\[\e[0;36m\]'
    local CL='\[\e[0m\]'
    local file_count branch

    file_count=$(LANG=C ls -1 | wc -l | xargs)
    if branch=$(git symbolic-ref --short HEAD 2>/dev/null); then
        :
    elif branch=$(git rev-parse --short HEAD 2>/dev/null); then
        branch="(HEAD detached at $branch)"
    else
        branch=
    fi

    PS1="b ${B}\W${CL}:${C}${file_count}${CL}"
    if [ -n "$branch" ]; then
        PS1+="${Y} ${branch}${CL}"
    fi
    # color prompt based on last command
    if [[ $EXIT != 0 ]]; then
        PS1+=" ${R}"
    else
        PS1+=" ${G}"
    fi
    # show # if root and » otherwise
    if [[ $EUID -eq 0 ]]; then
        PS1+="#"
    else
        PS1+="»"
    fi
    PS1+="${CL} "
    PS2='› '
}

# Keep exit-status capture first without discarding existing hooks.
if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a"* ]]; then
    _shell_prompt_found=
    for _shell_hook in "${PROMPT_COMMAND[@]}"; do
        if [ "$_shell_hook" = __prompt_command ]; then
            _shell_prompt_found=1
            break
        fi
    done
    if [ -z "$_shell_prompt_found" ]; then
        PROMPT_COMMAND=(__prompt_command "${PROMPT_COMMAND[@]}")
    fi
    unset _shell_prompt_found _shell_hook
else
    _shell_prompt_compact="${PROMPT_COMMAND:-}"
    _shell_prompt_compact="${_shell_prompt_compact//[[:space:]]/}"
    if [[ ";$_shell_prompt_compact;" != *";__prompt_command;"* ]]; then
        PROMPT_COMMAND="__prompt_command${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
    fi
    unset _shell_prompt_compact
fi
