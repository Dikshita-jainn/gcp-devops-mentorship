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
FAILED=0
for SERVICE_NAME in nginx ssh cron
do
   check_service "$SERVICE_NAME" || FAILED=1
done
if [ "$FAILED" -eq 0 ]; then
    echo "Overall Status: HEALTHY"
else
    echo "Overall Status: UNHEALTHY"
fi

exit "$FAILED"
