#!/bin/bash

# تثبيت الحزم إذا لم تكن موجودة
if ! command -v xfce4-session &> /dev/null; then
    echo "Installing GUI packages..."
    sudo apt update && sudo apt install -y xfce4 xfce4-goodies tightvncserver novnc websockify
    mkdir -p ~/.vnc
    echo "12345678" | vncpasswd -f > ~/.vnc/passwd
    chmod 600 ~/.vnc/passwd
fi

# إعادة تشغيل السيرفرات في الخلفية
vncserver -kill :1 2>/dev/null
vncserver :1 -geometry 1280x720 -depth 24
nohup /usr/share/novnc/utils/novnc_proxy --vnc localhost:5901 --listen 6080 > /dev/null 2>&1 &
