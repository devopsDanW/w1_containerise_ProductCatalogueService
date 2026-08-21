#!/bin/sh
# busybox shell, no bash in alpine
echo "starting nginx at $(date)"
# nginx PID=1 rather than shell
exec nginx -g "daemon off;"
