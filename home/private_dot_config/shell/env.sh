export BROWSER='librewolf'
export EDITOR='nvim'
export PAGER='bat'

# locale, see `locale`
export LC_COLLATE=C  # sorting collation (uppercase before lowercase)
export LC_TIME=en_DK.UTF-8  # iso date
export TIME_STYLE=long-iso

# asdf
export ASDF_DATA_DIR="${ASDF_DATA_DIR:-$HOME/.asdf}"

# pass
export PASSWORD_STORE_GENERATED_LENGTH=64

# latex
export TEXMFHOME="${XDG_CONFIG_HOME:-$HOME/.config}/texmf"
