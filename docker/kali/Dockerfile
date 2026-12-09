# Custom Kali (Kasm) image, pre-configured for pentesting convenience:
#   - searchsploit (exploitdb)
#   - passwordless sudo for kasm-user
#   - Metasploit database initialized at build time
#   - PostgreSQL auto-started on every boot (no systemd in this container)
FROM kasmweb/kali-rolling-desktop:1.16.0

USER root

# Tools + sudo grant. (metasploit-framework and postgresql are already in the base image.)
RUN apt-get update \
 && apt-get install -y --no-install-recommends exploitdb sudo openvpn openresolv \
 && rm -rf /var/lib/apt/lists/* \
 && echo "kasm-user ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/kasm-user \
 && chmod 0440 /etc/sudoers.d/kasm-user \
 && usermod -aG sudo kasm-user \
 && mkdir -p /home/kasm-user/.msf4 \
 && chown -R 1000:1000 /home/kasm-user/.msf4

# Initialize the Metasploit database at build time so it is baked into the image.
# Postgres has no systemd here, so start the cluster directly for the init.
RUN PGVER="$(ls /etc/postgresql | head -1)" \
 && pg_ctlcluster "$PGVER" main start \
 && msfdb init \
 && pg_ctlcluster "$PGVER" main stop \
 && chown -R 1000:1000 /home/kasm-user/.msf4

# Start PostgreSQL on every container boot (Kasm runs this hook if present+executable).
COPY custom_startup.sh /dockerstartup/custom_startup.sh
RUN chmod +x /dockerstartup/custom_startup.sh

USER 1000
