#!/usr/bin/env sh

killall -q polybar

# Espera a que se cierre completamente
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.5; done

# Inicia una barra por cada monitor
for m in $(polybar -m | cut -d: -f1); do
  MONITOR=$m polybar --reload mainbar-bspwm -c ~/.config/polybar/config.ini &
done
