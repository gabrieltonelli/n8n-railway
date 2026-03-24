#!/bin/sh
set -e

echo "Fixing permissions on /data..."
mkdir -p /data
chown -R node:node /data

echo "Starting n8n..."
exec su node -c "n8n start"