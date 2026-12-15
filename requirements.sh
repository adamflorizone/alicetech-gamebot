#!/usr/bin/env bash
set -Eeuo pipefail

# sudo pacman -S openbox xorg-server tk gnome-screenshot

mkdir -p ~/.config/openbox
cat <<'EOF' > ~/.config/openbox/autostart
#!/usr/bin/env bash

systemctl --user start app-dev.lizardbyte.app.Sunshine.service &
systemctl --user start alicetech.gamebot.service &

steam &
EOF

mkdir -p ~/.config/systemd/user
cat <<'EOF' > ~/.config/systemd/user/alicetech.gamebot.service
[Unit]
Description=AliceTech GameBot Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
# Replace with the actual path to your bot binary, script, or virtual environment
WorkingDirectory=%h/Documents/repos/remote/alicetech-gamebot/
ExecStart=sh -c "source ./.venv/bin/activate && python3 ."
Restart=on-failure
RestartSec=5

[Install]
WantedBy=default.target
EOF

systemctl --user daemon-reload
systemctl --user enable alicetech.gamebot.service
systemctl --user start alicetech.gamebot.service
systemctl --user status alicetech.gamebot.service
journalctl --user -u alicetech.gamebot.service -n 30 --no-pager
