#!/usr/bin/env bash

check_nginx() {
    if systemctl is-active --quiet nginx; then
        echo "Nginx is running"
        return 0
    else
        echo "Nginx is not running"
        return 1
    fi
}

check_nginx
