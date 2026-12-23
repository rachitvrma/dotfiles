#!/usr/bin/env bash
set -euo pipefail

systemctl --user daemon-reload
systemctl --user enable trash-empty.timer aria2d.service udiskie.service batsignal.service
systemctl --user restart trash-empty.timer aria2d.service

if systemctl --user is-active --quiet graphical-session.target; then
    systemctl --user restart udiskie.service batsignal.service
fi
