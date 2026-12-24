#!/bin/bash
while true; do
    echo "$(date): heartbeat service is running" >> /tmp/heartbeat.log
    sleep 10
done
