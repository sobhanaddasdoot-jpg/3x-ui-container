#!/bin/sh
set -e
mkdir -p /run/nginx
nginx -t
nginx
cd /app
exec /app/DockerEntrypoint.sh
