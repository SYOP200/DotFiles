#!/usr/bin/env bash
# Usage: tile.sh left|right|top|bottom|max|center
# Moves and resizes the frontmost window. No yabai required.

MENU_BAR=30   # pixels reserved for the menu bar; raise to ~38 on notched MacBooks

# Screen size of the primary display, in points
read -r W H < <(
  osascript -e 'tell application "Finder" to get bounds of window of desktop' \
    | awk -F', ' '{print $3, $4}'
)

AH=$((H - MENU_BAR))   # usable height

case "$1" in
  left)   X=0;           Y=$MENU_BAR;                 WW=$((W / 2)); HH=$AH ;;
  right)  X=$((W / 2));  Y=$MENU_BAR;                 WW=$((W / 2)); HH=$AH ;;
  top)    X=0;           Y=$MENU_BAR;                 WW=$W;         HH=$((AH / 2)) ;;
  bottom) X=0;           Y=$((MENU_BAR + AH / 2));    WW=$W;         HH=$((AH / 2)) ;;
  max)    X=0;           Y=$MENU_BAR;                 WW=$W;         HH=$AH ;;
  center) WW=$((W * 2 / 3)); HH=$((AH * 2 / 3))
          X=$(((W - WW) / 2)); Y=$((MENU_BAR + (AH - HH) / 2)) ;;
  *) echo "usage: tile.sh left|right|top|bottom|max|center" >&2; exit 1 ;;
esac

osascript <<EOF
tell application "System Events"
  set p to first application process whose frontmost is true
  tell p
    set position of window 1 to {$X, $Y}
    set size of window 1 to {$WW, $HH}
  end tell
end tell
EOF
