# xdg (keep the session type set by the display manager, e.g. wayland)
export XDG_SESSION_TYPE="${XDG_SESSION_TYPE:-x11}"

# ssh
export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/ssh-agent.socket"


# TODO: move to ~/.config/environment.d later

# theme
export XCURSOR_THEME=catppuccin-mocha-rosewater-cursors
export XCURSOR_SIZE=16

if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
    # input method - set for x11 in ~/.xprofile
    export XMODIFIERS=@im=fcitx
    unset GTK_IM_MODULE QT_IM_MODULE SDK_IM_MODULE

    # wayland renderer, hdr, proton
    export WLR_RENDERER=vulkan
    export ENABLE_HDR_WSI=1
    export PROTON_ENABLE_WAYLAND_DRIVER=1
    export PROTON_ENABLE_HDR=1
    export PROTON_ENABLE_WAYLAND=1
fi
