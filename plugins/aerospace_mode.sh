#!/usr/bin/env bash

source "$CONFIG_DIR/colors.sh"

echo $MODE

if [ "$MODE" = "service" ]; then
    sketchybar \
      --set "$NAME" \
          background.color=$BACKGROUND_1 \
          label=2
else
    sketchybar \
      --set "$NAME" \
          background.color=$BACKGROUND_1 \
          label=1
fi
