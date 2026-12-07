#!/system/bin/sh
# HyperOS NavTweaks - Made by Raisul
# Fixed profile for HyperOS 3 gesture navigation.
# No interactive volume-key prompts: install settings are explicit below.

ui_print ""
ui_print "  ╔══════════════════════════════════════╗"
ui_print "  ║          HYPEROS NAVTWEAKS            ║"
ui_print "  ║              Made by Raisul          ║"
ui_print "  ╠══════════════════════════════════════╣"
ui_print "  ║  PROFILE: HYPEROS 3 / GESTURE NAV     ║"
ui_print "  ║  MODE:    HIDDEN NAV BAR              ║"
ui_print "  ╚══════════════════════════════════════╝"
ui_print ""
ui_print "  [1/4] Applying navigation dimensions..."

# The bottom inset is controlled primarily by the navigation bar and frame
# dimensions. Keep the gesture touch-height resource nonzero for swipe input.
BH=0.0
FH=0.0
GS=32.0

# Do not alter keyboard dimensions or disable system back gestures.
HKB=false
DBG=false
SD=b
HD=false
GCAM=false
SS=true
HIDE=true

# Do not copy optional manufacturer-specific add-ons.
VAR3=a
VAR4=a
VAR5=a

# Persist the selected profile because compile_overlays.sh reads this file.
cat > /data/adb/HideNavBar_config.sh <<'CONFIG'
GS=32.0
BH=0.0
FH=0.0
HKB=false
DBG=false
SD=b
HD=false
VAR3=a
VAR4=a
VAR5=a
GCAM=false
CONFIG

ui_print "  [2/4] Keeping gesture touch region at 32dp..."
ui_print "  [3/4] Compiling Android and HyperOS overlays..."

sh "$MODPATH"/compile_overlays.sh
if [ "$?" != "0" ]; then
    abort "! Overlay compilation failed. Check the installer log."
fi

# The original installer copies the service runner from tools/.
cp -f "$MODPATH"/tools/service.sh "$MODPATH"/service.sh

ui_print "  [4/4] Installation profile prepared."
ui_print ""
ui_print "  ┌──────────────────────────────────────┐"
ui_print "  │  INSTALLATION FILES READY             │"
ui_print "  │  Reboot required to apply overlays    │"
ui_print "  └──────────────────────────────────────┘"
ui_print ""
ui_print "  Made by Raisul"
