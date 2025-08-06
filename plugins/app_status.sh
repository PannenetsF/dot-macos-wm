#!/bin/bash

if lsappinfo -all list | grep $NAME >>/dev/null; then
	LABEL=$(lsappinfo -all list | grep $NAME | egrep -o "\"StatusLabel\"=\{ \"label\"=\"?(.*?)\"? \}" | sed 's/\"StatusLabel\"={ \"label\"=\(.*\) }/\1/g')
	if [[ $LABEL =~ ^\".*\"$ ]]; then
		LABEL=$(echo $LABEL | sed 's/^"//' | sed 's/"$//')
		if [ -z "$LABEL" ]; then
			LABEL=0
		fi
	else
		LABEL=0
	fi
else
	LABEL="?"
fi

ICON_LABEL="  :$NAME:"
echo $ICON_LABEL >> ~/aaaa
sketchybar --set $NAME label="$ICON_LABEL" label.font="sketchybar-app-font:Regular:16.00" icon="$LABEL" label.drawing=on
