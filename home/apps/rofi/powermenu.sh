#!/bin/bash
set -euo pipefail

chosen=$(printf "Lock\nSuspend\nHibernate\nLogout\nReboot\nShutdown\n" | rofi -dmenu -i -p "Power")

case "$chosen" in
  Lock)     dm-tool lock ;;
  Suspend)  systemctl suspend ;;
  Hibernate) systemctl hibernate ;;
  Logout)   bspc quit ;;
  Reboot)   systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
  *)        exit 0 ;;
esac

