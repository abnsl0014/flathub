#!/bin/sh
ulimit -S -c 0 2>/dev/null
{ echo 0x10 > /proc/self/coredump_filter; } 2>/dev/null
export LD_PRELOAD="/app/main/libblip-fc-preinit.so${LD_PRELOAD:+:$LD_PRELOAD}"
exec zypak-wrapper.sh /app/main/blip-ai --ozone-platform-hint=auto "$@"
