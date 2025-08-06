#!/bin/bash

is_exist=$(mdfind "kMDItemKind == 'Application'"| grep -i wechat)
if [ -z "$is_exist" ]; then
  exit 0
fi

wechat=(
	update_freq=10
  label.width=32
  label.align=left
	script="$PLUGIN_DIR/app_status.sh"
	click_script="open -a Wechat"
)

sketchybar --add item wechat right \
	--set wechat "${wechat[@]}"
