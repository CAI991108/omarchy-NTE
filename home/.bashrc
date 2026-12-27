# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'
#
#
# 静默探针：只 stat（mtime/size），有漂移才吐一行；无漂移静默退出
~/文档/deepseek-harness/default-workspace/scripts/machine-changes whisper

# 宝可梦像素风终端显示（-r随机，-s 闪光）
command -v pokemon-colorscripts >/dev/null 2>&1 && pokemon-colorscripts -r
. "$HOME/.cargo/env"
