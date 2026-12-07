#!/system/bin/sh
# HyperOS NavTweaks boot runner - Made by Raisul
MODDIR="${0%/*}"
LOG="/data/local/tmp/hyperos_navtweaks.log"

log() {
    echo "[$(date '+%F %T' 2>/dev/null)] $*" >> "$LOG"
}

{
    echo ""
    echo "╔══════════════════════════════════════════╗"
    echo "║            HYPEROS NAVTWEAKS             ║"
    echo "║                Made by Raisul            ║"
    echo "╚══════════════════════════════════════════╝"
} >> "$LOG"

log "Waiting for Android boot completion."
while [ "$(getprop sys.boot_completed | tr -d '\r')" != "1" ]; do
    sleep 2
done
sleep 4

log "Applying persistent gesture-line setting."
i=0
while [ "$i" -lt 12 ]; do
    settings delete global hide_gesture_line >/dev/null 2>&1
    i=$((i + 1))
    sleep 5
done

OVERLAYS="
com.android.internal.systemui.navobar.gestural
dan.overlaya
dan.overlayb
dan.overlayd
dan.overlaye
dan.aosp
dan.overlayf
dan.overlayg
dan.sonymobile
dan.oneplus
dan.nothing
com.dan.overlayi
dan.transsion
"
for overlay in $OVERLAYS; do
    cmd overlay enable "$overlay" >/dev/null 2>&1
done

log "Boot tasks completed."
exit 0
