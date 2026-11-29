# TERM 可用性检查与回退
# 若当前终端的 terminfo 条目不存在（例如 TERM=xterm-kitty 但系统未安装对应条目），
# 回退到兼容性最好的 xterm-256color，避免 tput / vim / less 等报 "unknown terminal"。
if test -n "$TERM"; and not command infocmp "$TERM" >/dev/null 2>&1
    set -gx TERM xterm-256color
end
