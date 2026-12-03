#!/usr/bin/env bash
# Preview an SDDM theme without touching /usr (no sudo).
# Usage: sddm-preview.sh                      list themes
#        sddm-preview.sh <theme>              e.g. catppuccin-mocha-mauve
#        sddm-preview.sh <theme> <variant>    e.g. silent catppuccin-mocha
#                                             (astronaut: Themes/<v>.conf, silent: configs/<v>.conf)
ROOT=/usr/share/sddm/themes
DST="$HOME/.cache/sddm-preview/theme"

if [[ -z $1 ]]; then ls "$ROOT"; exit 0; fi
SRC="$ROOT/$1"
[[ -d $SRC ]] || { echo "unknown theme: $1"; exit 1; }

if [[ -n $2 ]]; then
	if   [[ -f $SRC/configs/$2.conf ]]; then CF="configs/$2.conf"
	elif [[ -f $SRC/Themes/$2.conf  ]]; then CF="Themes/$2.conf"
	else echo "unknown variant: $2"; ls "$SRC/configs" "$SRC/Themes" 2>/dev/null; exit 1; fi
fi

pkill -x sddm-greeter-qt 2>/dev/null
rm -rf "$HOME/.cache/sddm-preview"; mkdir -p "$(dirname "$DST")"
cp -r "$SRC" "$DST"
[[ -n $CF ]] && sed -i "s|^ConfigFile=.*|ConfigFile=$CF|" "$DST/metadata.desktop"
exec sddm-greeter-qt6 --test-mode --theme "$DST"
