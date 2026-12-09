#!/usr/bin/env bash
# Runs on every Kasm container boot (invoked by /dockerstartup/vnc_startup.sh).
# Kasm SUPERVISES this script as a long-running service and restarts it if it
# exits, so we start PostgreSQL (which daemonizes) and then block forever to
# keep the hook alive. This container has no systemd, so start the cluster
# directly instead of via systemctl.
sudo pg_ctlcluster "$(ls /etc/postgresql | head -1)" main start 2>/dev/null || true

# Block so Kasm's supervisor doesn't treat this hook as a crashed service.
exec sleep infinity
