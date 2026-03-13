#!/bin/bash
set -e

export DISPLAY=:1

mkdir -p /tmp/.X11-unix
chmod 1777 /tmp/.X11-unix

# start X server
Xvfb :1 -screen 0 1280x800x24 &

sleep 2

# start desktop session
dbus-launch xfce4-session &

# start VNC server
x11vnc \
  -display :1 \
  -rfbport 5901 \
  -rfbauth /tmp/vncpass \
  -forever \
  -shared &

# start web VNC
websockify --web=/usr/share/novnc 6080 localhost:5901