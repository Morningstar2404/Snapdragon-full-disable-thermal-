🔥 Snapdragon Full Thermal Disable & UserSpace v5.3

Author: @Morningstar2404 | Compatibility: Qualcomm Snapdragon (MIUI / HyperOS / AOSP & CAF) | Root: Magisk / KernelSU / APatch

📖 What Does This Module Do?

By default, Android slows down your phone’s processor, graphics, and charging speed whenever the device gets warm—causing sudden FPS drops in games. This module removes all software-based heat limits so your Snapdragon device delivers full, consistent performance at all times.

⚙️ Technical Breakdown (8-Layer Full Override)

For advanced users, this module eliminates throttling across every software and kernel layer:
• Kernel Thermal Subsystem: Sets thermal_zone*/mode to disabled, switches policy to user_space, and resets cooling_device*/cur_state to 0.
• Qualcomm Thermal Drivers: Disables msm_thermal, core_control, and vdd_restriction so big CPU cores stay online under load.
• CPU & DDR Bus Unlock: Restores CPU scaling_max_freq to hardware cpuinfo_max_freq and unlocks peak devfreq frequencies for DDR RAM and memory buses.
• Adreno GPU (kgsl-3d0): Forces thermal_pwrlevel=0, max_pwrlevel=0, disables throttling flags, and continuously restores peak max_gpuclk.
• Thermal Profiles & Charging: Resets thermal_message/sconfig to 0 and sets battery system_temp_level=0 to keep fast charging unrestricted.
• System & Vendor Layer: Overlays /vendor/etc and /odm/etc thermal configs, stops thermal-engine / mi_thermald / HAL services, forces Android thermalservice status to 0, and disables PowerKeeper and Joyose.
• Clean Revert: Automatically restores system services and packages upon uninstall.

📥 Installation & Revert

1. Download the .zip file from the Releases section on the right.
2. Flash the .zip file in Magisk / KernelSU / APatch and reboot.
3. To return to stock behavior, simply toggle off or uninstall the module and reboot.

⚠️ Important Warnings (Read First!)

• DWYOR (Do With Your Own Risk): You are responsible for any hardware wear or battery degradation.
• Snapdragon Only: Do not flash on MediaTek devices.
• Use a Phone Cooler: External cooling is strongly recommended during heavy gaming.
• Avoid Gaming While Charging: Prevents excessive battery heat buildup.
