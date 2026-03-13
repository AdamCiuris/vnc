FROM debian:12
ARG VNC_PASSWORD
# arg gets passed in by the compose
# dunno how it works without compose right now. i think provided by cmd line
ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies \
    dbus-x11 \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    xterm \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /tmp && \
    x11vnc -storepasswd checkitz /tmp/vncpass
COPY start.sh /start.sh
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
# TODO FIX THE PASSWORD, it's behind cloudflare email auth right now but still dont know why password not set
RUN chmod +x /start.sh

# EXPOSE 6080

CMD ["/start.sh"]