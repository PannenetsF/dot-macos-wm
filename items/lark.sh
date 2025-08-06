#!/bin/bash

is_exist=$(mdfind "kMDItemKind == 'Application'"| grep -i lark)
if [ -z "$is_exist" ]; then
  exit 0
fi

wechat=(
	update_freq=10
  label.width=32
  label.align=left
	script="$PLUGIN_DIR/app_status.sh"
	click_script="open -a Lark"
  font="sketchybar-app-font:Regular:16.00"
)

sketchybar --add item feishu right \
	--set feishu "${wechat[@]}"
