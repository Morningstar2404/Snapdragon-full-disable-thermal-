#!/system/bin/sh
ui_print "************************************************"
ui_print " Snapdragon Full Thermal Disable & UserSpace    "
ui_print "               v5.3 (Final)                     "
ui_print "             by @Morningstar2404                "
ui_print "************************************************"
ui_print "- Scanning vendor & odm thermal configs..."

for dir in /vendor/etc /system/vendor/etc /odm/etc; do
  if [ -d "$dir" ]; then
    find "$dir" -type f \( -name "*thermal*.conf" -o -name "*thermal*.xml" \) 2>/dev/null | while read -r file; do
      target="$MODPATH$file"
      mkdir -p "$(dirname "$target")"
      touch "$target"
    done
  fi
done

ui_print "- Setting script execution permissions..."
set_perm_recursive $MODPATH 0 0 0755 0644
set_perm $MODPATH/post-fs-data.sh 0 0 0755
set_perm $MODPATH/service.sh 0 0 0755
set_perm $MODPATH/uninstall.sh 0 0 0755
ui_print "- Done! Please reboot your device."
