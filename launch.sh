#!/usr/bin/env bash

# Terminar instancias en ejecución de polybar
killall -q polybar

# Esperar a que los procesos finalicen
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.2; done

# Lanzar Polybar en cada monitor conectado vía Xrandr
if type "xrandr" > /dev/null; then
  for m in $(xrandr --query | grep " connected" | cut -d" " -f1); do
    MONITOR=$m polybar --reload top &
  done
else
  polybar --reload top &
fi
