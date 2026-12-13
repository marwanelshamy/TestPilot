#!/usr/bin/env bash
# One-command deploy of TestPilot AI on a fresh Ubuntu cloud VM (Azure for Students, Oracle free tier, ...).
# Runs 24/7 independent of any laptop; the public link comes from the ngrok fixed domain.
#
#   curl -fsSL https://raw.githubusercontent.com/marwanelshamy/TestPilot/main/scripts/deploy-server.sh | bash
#
# It asks for the ngrok authtoken and domain (typed by you, never stored in git).
set -euo pipefail

REPO="https://github.com/marwanelshamy/TestPilot.git"
DIR="$HOME/TestPilot"

echo "== 1/4 Docker"
if ! command -v docker >/dev/null 2>&1; then
  curl -fsSL https://get.docker.com | sudo sh
fi
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER" || true
DOCKER="sudo docker"

echo "== 2/4 Code"
if [ -d "$DIR/.git" ]; then git -C "$DIR" pull --ff-only; else git clone "$REPO" "$DIR"; fi
cd "$DIR"

echo "== 3/4 Settings (.env, local to this server)"
if [ ! -f .env ]; then
  cp .env.example .env
  rnd() { head -c 32 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c "$1"; }
  sed -i "s|^POSTGRES_PASSWORD=.*|POSTGRES_PASSWORD=$(rnd 24)|; s|^RABBITMQ_PASSWORD=.*|RABBITMQ_PASSWORD=$(rnd 24)|; s|^JWT_SECRET=.*|JWT_SECRET=$(rnd 48)|" .env
fi
if ! grep -qE '^NGROK_AUTHTOKEN=\S{20,}' .env; then
  read -r -p "ngrok authtoken: " TOKEN < /dev/tty
  read -r -p "ngrok domain (e.g. name.ngrok-free.dev): " DOMAIN < /dev/tty
  sed -i "s|^NGROK_AUTHTOKEN=.*|NGROK_AUTHTOKEN=${TOKEN// /}|; s|^NGROK_DOMAIN=.*|NGROK_DOMAIN=${DOMAIN// /}|" .env
fi
chmod 600 .env

echo "== 4/4 Start (first build takes a few minutes)"
$DOCKER compose --profile public up --build -d
DOMAIN=$(grep '^NGROK_DOMAIN=' .env | cut -d= -f2)
for i in $(seq 1 60); do
  curl -fs -H "ngrok-skip-browser-warning: 1" "https://$DOMAIN/api/health" >/dev/null 2>&1 && break
  sleep 5
done
echo
echo "TestPilot AI is live: https://$DOMAIN"
echo "It restarts by itself after a server reboot (Docker restart policy)."
