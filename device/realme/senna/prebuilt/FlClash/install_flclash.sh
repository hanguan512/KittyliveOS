#!/system/bin/sh
# Install FlClash as a regular user app on first boot.
#
# The marker lives on /data, so:
#  - normal reboots do not reinstall the app;
#  - if the user uninstalls it, it stays uninstalled;
#  - a factory reset wipes /data and the ROM's copy is installed again.

MARKER=/data/local/tmp/flclash_preinstalled
LOG=/data/local/tmp/flclash_install.log

if [ -f "$MARKER" ]; then
    exit 0
fi

mkdir -p /data/local/tmp
/system/bin/cp /product/etc/flclash/FlClash.apk.bin /data/local/tmp/FlClash.apk
/system/bin/pm install -r --user 0 --skip-verification \
    /data/local/tmp/FlClash.apk >> "$LOG" 2>&1

if [ $? -eq 0 ]; then
    /system/bin/touch "$MARKER"
    /system/bin/rm -f /data/local/tmp/FlClash.apk
fi
