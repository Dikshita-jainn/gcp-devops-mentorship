#!/usr/bin/env bash
check_service() {
    local SERVICE="$1"
    if systemctl is-active --quiet "$SERVICE"; then
        echo "[OK] $SERVICE is running"
        return 0
    else
        echo "[FAIL] $SERVICE is down or unavailable"
        return 1
    fi
}
check_service nginx
