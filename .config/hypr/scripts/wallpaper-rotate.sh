#!/usr/bin/env bash
# Rotate the HyDE wallpaper every INTERVAL seconds (default 120).
# Usage: wallpaper-rotate.sh [start|stop|status] ; no arg = run in foreground
# MODE=next|random (default next), INTERVAL=<seconds>
INTERVAL="${INTERVAL:-120}"
MODE="${MODE:-next}"
LOCK="${XDG_RUNTIME_DIR:-/tmp}/wallpaper-rotate.pid"
SELF="$(readlink -f "$0")"

running() { [[ -f $LOCK ]] && kill -0 "$(<"$LOCK")" 2>/dev/null; }

case "${1:-run}" in
start)
	running && { echo "already running (pid $(<"$LOCK"))"; exit 0; }
	nohup "$SELF" run >/dev/null 2>&1 &
	disown; echo "started"; exit 0 ;;
stop)
	running && kill "$(<"$LOCK")" && rm -f "$LOCK" && echo "stopped" || echo "not running"
	exit 0 ;;
status)
	running && echo "running (pid $(<"$LOCK"))" || echo "not running"
	exit 0 ;;
run) ;;
*) echo "usage: $0 [start|stop|status]"; exit 1 ;;
esac

running && exit 0
echo $$ >"$LOCK"
trap 'rm -f "$LOCK"; exit' INT TERM EXIT

while true; do
	sleep "$INTERVAL"
	# Skip if the Hyprland session is gone
	[[ -n $HYPRLAND_INSTANCE_SIGNATURE ]] || exit 0
	hyde-shell wallpaper "--$MODE" --global || echo "wallpaper change failed" >&2
done
