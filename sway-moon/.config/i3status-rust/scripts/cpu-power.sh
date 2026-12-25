#!/usr/bin/env bash

# Just a thingy that apparently is worth adding, gotta learn why
set -euo pipefail

# Profile detection
profile=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)

# Icon Substitution
case $profile in
    powersave | low-power)
        icon="󰾆"
        ;;

    performance)
        icon="󰓅"
        ;;

    balanced | ondemand | schedutil)
        icon="󰾅"
        ;;

    *)
        icon="󰍛"
        ;;
esac



# Wattage detection
wraw=$(cat /sys/class/power_supply/BAT0/power_now)
wmediumrare=$(echo "$wraw" / 1000000 | bc -l)
watts=$(printf "%.1f W\n" $wmediumrare)

# Output
echo "<span size='large'>$icon</span>  $watts"
