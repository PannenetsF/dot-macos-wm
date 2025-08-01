#! /bin/bash 

mode_icon=(
  script="$PLUGIN_DIR/mode.sh"
  padding_left=10
  icon.align=left
  icon.color=$GREY
  icon.font="$FONT:Regular:14.0"
  label.width=25
  label.align=left
  label.font="$FONT:Regular:14.0"
)

status_bracket=(
  background.color=$TRANSPARENT
  background.border_color=$TRANSPARENT
)

sketchybar --add bracket status mode_icon \
           --set status "${status_bracket[@]}"

