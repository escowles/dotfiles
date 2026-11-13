#!/bin/sh

BT=$(ioreg -r -l -k BatteryPercent | grep "BatteryPercent\" = \|DeviceAddress\"")
#echo "$BT"
MACOS_VER=$(sw_vers --productVersion | sed -e 's/\..*//')

function get_level {
  BT1="$1"
  BT2="$2"
  LVL=$(get_level_2 $BT1)
  if [ "$LVL" ]; then
    echo $LVL
  else
    get_level_2 $BT2
  fi
}
function get_level_2 {
  BTID="$1"
  if [ $MACOS_VER -gt 26 ]; then
    echo "$BT" | grep -B 1 "$BTID" | grep "BatteryPercent" | sed -e's/.* = //'
  else
    echo "$BT" | grep -A 1 "$BTID" | grep "BatteryPercent" | sed -e's/.* = //'
  fi
}

KLEVEL=$(get_level "68-fe-f7-4f-ad-6b" "1c-1d-d3-7b-5b-19")
MLEVEL=$(get_level "a8-91-3d-3f-7c-f0" "94-21-57-de-ad-7f")
echo "keyboard: $KLEVEL%, mouse: $MLEVEL%"
