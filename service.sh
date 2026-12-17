#!/system/bin/sh
MODDIR=${0%/*}

while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 3
done

# Disable MIUI/HyperOS performance-limiting packages if present
pm disable-user --user 0 com.miui.powerkeeper 2>/dev/null
pm disable-user --user 0 com.xiaomi.joyose 2>/dev/null

while true; do
  # 1. Override Android Framework IThermalService to level 0 (NONE)
  cmd thermalservice override-status 0 2>/dev/null

  # 2. Stop thermal daemons & HAL services if restarted
  for svc in thermal-engine mi_thermald vendor.thermal-hal-1-0 vendor.thermal-hal-2-0 vendor.thermal-service; do
    stop "$svc" 2>/dev/null
  done

  # 3. Kernel Thermal Zone: mode disabled & policy user_space
  for tz in /sys/class/thermal/thermal_zone*; do
    echo "disabled" > "$tz/mode" 2>/dev/null
    echo "user_space" > "$tz/policy" 2>/dev/null
  done

  # 4. Reset all Cooling Devices to 0
  for cd in /sys/class/thermal/cooling_device*; do
    echo "0" > "$cd/cur_state" 2>/dev/null
  done

  # 5. Disable msm_thermal & per-cluster core_control
  echo "N" > /sys/module/msm_thermal/parameters/enabled 2>/dev/null
  echo "0" > /sys/module/msm_thermal/parameters/enabled 2>/dev/null
  echo "0" > /sys/module/msm_thermal/core_control/enabled 2>/dev/null
  echo "0" > /sys/module/msm_thermal/vdd_restriction/enabled 2>/dev/null
  for cc in /sys/devices/system/cpu/cpu*/core_control/enable; do
    echo "0" > "$cc" 2>/dev/null
  done

  # 6. Restore CPU peak frequencies (scaling_max_freq -> cpuinfo_max_freq)
  for pol in /sys/devices/system/cpu/cpufreq/policy*; do
    if [ -f "$pol/cpuinfo_max_freq" ] && [ -f "$pol/scaling_max_freq" ]; then
      max_cpu=$(cat "$pol/cpuinfo_max_freq" 2>/dev/null)
      [ -n "$max_cpu" ] && echo "$max_cpu" > "$pol/scaling_max_freq" 2>/dev/null
    fi
  done

  # 7. Unlock Adreno GPU (kgsl-3d0) & restore peak max_gpuclk
  if [ -d /sys/class/kgsl/kgsl-3d0 ]; then
    echo "0" > /sys/class/kgsl/kgsl-3d0/thermal_pwrlevel 2>/dev/null
    echo "0" > /sys/class/kgsl/kgsl-3d0/max_pwrlevel 2>/dev/null
    echo "0" > /sys/class/kgsl/kgsl-3d0/throttling 2>/dev/null
    if [ -f /sys/class/kgsl/kgsl-3d0/gpu_available_frequencies ]; then
      max_gpu=$(tr ' ' '\n' < /sys/class/kgsl/kgsl-3d0/gpu_available_frequencies | sort -nr | head -n 1)
      [ -n "$max_gpu" ] && echo "$max_gpu" > /sys/class/kgsl/kgsl-3d0/max_gpuclk 2>/dev/null
    fi
  fi

  # 8. Unlock DDR RAM & Memory Bus frequencies (devfreq)
  for df in /sys/class/devfreq/*; do
    if [ -f "$df/available_frequencies" ] && [ -f "$df/max_freq" ]; then
      max_df=$(tr ' ' '\n' < "$df/available_frequencies" | sort -nr | head -n 1)
      [ -n "$max_df" ] && echo "$max_df" > "$df/max_freq" 2>/dev/null
    fi
  done

  # 9. Reset thermal message sconfig & bypass battery charging thermal limits
  echo "0" > /sys/class/thermal/thermal_message/sconfig 2>/dev/null
  echo "0" > /sys/class/power_supply/battery/system_temp_level 2>/dev/null

  sleep 15
done &
