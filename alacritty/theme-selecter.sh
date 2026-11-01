#!/usr/bin/env bash

VAULT_DIR="$HOME/.config/alacritty/themes/themes"
MASTER="$HOME/.config/alacritty/master.toml"
TARGET_CONFIG="$HOME/.config/alacritty/alacritty.toml"

if [ -z "$1" ]; then
	echo "Errror:::type an actual theme name!"
	echo "Available themes are:"
	ls -1 "$VAULT_DIR" | sed 's/\.toml//'
	exit 1
fi

SELECTED_FILE="$VAULT_DIR/$1.toml"

if [ -f "$SELECTED_FILE" ]; then
	cat "$SELECTED_FILE" > "$TARGET_CONFIG"
	echo -e "\n\n#---seperatorr---" >> "$TARGET_CONFIG"
	cat "$MASTER" >> "$TARGET_CONFIG"
else
	echo "Theme not found in themes folder !!!"
	echo "Available themes are:"
	ls -1 "$VAULT_DIR" | sed 's/\.toml//'
fi
