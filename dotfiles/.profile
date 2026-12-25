# NOTE: Decluttering changes below 
# MOVED XDM/nvidia/npm config OUT of $HOME so ~ stays clean.
# These env vars tell the programs WHERE their data now lives.

# NVIDIA CUDA/OpenCL driver JIT compile cache (was ~/.nv/ComputeCache)
export CUDA_CACHE_PATH="$HOME/.cache/nvidia/cuda"

# npm user config file (was ~/.npmrc, moved to XDG config location)
export NPM_CONFIG_USERCONFIG="$HOME/.config/npm/npmrc"

# Common dev-tool dirs (kept out of $HOME). Also set in ~/.config/environment.d.
export BUN_INSTALL="$HOME/.local/share/bun"
export DENO_INSTALL="$HOME/.local/share/deno"
export PNPM_HOME="$HOME/.local/share/pnpm"
export ANDROID_USER_HOME="$HOME/.local/share/android"
export ANDROID_AVD_HOME="$HOME/.local/share/android/avd"
export NODE_REPL_HISTORY="$HOME/.local/state/node/repl_history"

# Load the Bash XDG configuration for login Bash shells.
# The BASH_VERSION guard keeps this correct for POSIX sh and other shells.
if [ -n "${BASH_VERSION:-}" ]; then
    _bash_xdg="${XDG_CONFIG_HOME:-$HOME/.config}/bash/.bashrc"
    [ -r "$_bash_xdg" ] && . "$_bash_xdg"
    unset _bash_xdg
fi
XDG_DATA_DIRS="/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share:/usr/local/share:/usr/share"
