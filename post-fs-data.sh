#!/system/bin/sh
MODDIR=${0%/*}

echo "N" > /sys/module/msm_thermal/parameters/enabled 2>/dev/null
echo "0" > /sys/module/msm_thermal/parameters/enabled 2>/dev/null
echo "0" > /sys/module/msm_thermal/core_control/enabled 2>/dev/null
echo "0" > /sys/module/msm_thermal/vdd_restriction/enabled 2>/dev/null

for svc in thermal-engine mi_thermald vendor.thermal-hal-1-0 vendor.thermal-hal-2-0 vendor.thermal-service; do
  stop "$svc" 2>/dev/null
  resetprop "init.svc.$svc" stopped 2>/dev/null
done

echo "0" > /sys/class/thermal/thermal_message/sconfig 2>/dev/null
