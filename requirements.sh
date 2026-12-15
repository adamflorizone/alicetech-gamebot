#!/usr/bin/env bash
set -Eeuo pipefail

# sudo pacman -S openbox xorg-server tk gnome-screenshot scrot
# DISPLAY=:0 XAUTHORITY="$(echo /run/user/1000/xauth_*)" scrot ~/screenshot.png
# grep -E 'HandleLidSwitch' /etc/systemd/logind.conf
echo '
[Login]
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
HandleLidSwitchDocked=ignore
'

mkdir -p ~/.config/openbox
cat <<'EOF' > ~/.config/openbox/autostart
#!/usr/bin/env bash

systemctl --user start app-dev.lizardbyte.app.Sunshine.service &
systemctl --user start "$1.service" &

steam &
EOF

mkdir -p ~/.config/systemd/user
cat <<'EOF' > ~/.config/systemd/user/"$1.service"
[Unit]
Description=AliceTech GameBot Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
# Replace with the actual path to your bot binary, script, or virtual environment
WorkingDirectory=%h/Documents/repos/remote/alicetech-gamebot
ExecStart=/bin/sh -c 'source ./.venv/bin/activate && PYTHONUNBUFFERED=1 python3 .'
Restart=on-failure
RestartSec=5

[Install]
WantedBy=default.target
EOF

systemctl --user daemon-reload
systemctl --user enable "$1.service"
systemctl --user start "$1.service"
systemctl --user status "$1.service"
journalctl --user -u "$1.service" -n 30 --no-pager
