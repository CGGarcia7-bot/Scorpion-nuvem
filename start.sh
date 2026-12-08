#!/usr/bin/env bash
set -euo pipefail
: "${R2_ENDPOINT:?}" "${R2_ACCESS_KEY_ID:?}" "${R2_SECRET_ACCESS_KEY:?}" "${R2_BUCKET:?}"
export RCLONE_CONFIG_R2_TYPE=s3
export RCLONE_CONFIG_R2_PROVIDER=Cloudflare
export RCLONE_CONFIG_R2_ACCESS_KEY_ID="$R2_ACCESS_KEY_ID"
export RCLONE_CONFIG_R2_SECRET_ACCESS_KEY="$R2_SECRET_ACCESS_KEY"
export RCLONE_CONFIG_R2_ENDPOINT="$R2_ENDPOINT"
mkdir -p /app/Scorpion /app/.config/scorpion
if ! rclone copy "r2:$R2_BUCKET/codigo/atual.tar.zst" /app/ --progress; then
  rclone copy "r2:$R2_BUCKET/codigo/anterior.tar.zst" /app/ --progress
  mv /app/anterior.tar.zst /app/atual.tar.zst
fi
tar --zstd -xf /app/atual.tar.zst -C /app/Scorpion
rclone copy "r2:$R2_BUCKET/dados/" /app/.config/scorpion/ --exclude "pc/**" --progress || true
rclone copy "r2:$R2_BUCKET/dados/memoria/" /app/Scorpion/memoria/ --progress || true
pip install --no-cache-dir -r /app/Scorpion/requirements-nuvem.txt
cd /app/Scorpion
exec python -m nuvem.servico
