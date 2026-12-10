#!/usr/bin/env bash

SERVICE="nginx"

if [ "$SERVICE" = "nginx" ]; then
    echo "Checking Nginx"
else
    echo "Unknown service"
fi
