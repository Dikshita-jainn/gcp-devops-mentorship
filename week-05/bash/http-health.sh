#!/bin/bash

if systemctl is-active --quiet nginx
then
    echo "Nginx service is running"

    STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
    if [ "$STATUS" -eq 200 ]
      then
      echo "Application is healthy"
      exit 0
      else

      echo "Application is unhealthy"
      exit 1
    fi
else
    echo "Nginx service is down"
    exit 1
fi
