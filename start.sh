#!/bin/sh
set -e
export PANEL_SECRET_PATH="${PANEL_SECRET_PATH:-admin-hub}"
export WS_SECRET_PATH="${WS_SECRET_PATH:-api/v2/stream}"
export XUI_INIT_WEB_BASE_PATH="/${PANEL_SECRET_PATH}/"
export XUI_IN_DOCKER="true"
export XUI_MAIN_FOLDER="$(pwd)"
export XUI_ENABLE_FAIL2BAN="false"
export XUI_BIN_FOLDER="$(pwd)/bin"
export XUI_DB_FOLDER="$(pwd)/db"
mkdir -p bin db
if [ ! -x bin/xray-linux-amd64 ]; then
  curl -sfL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/v26.7.28/Xray-linux-64.zip"
  cd bin && unzip -o /tmp/xray.zip >/dev/null && mv xray xray-linux-amd64 && chmod +x xray-linux-amd64 && cd ..
  curl -sfL -o bin/geoip.dat https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat || true
  curl -sfL -o bin/geosite.dat https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat || true
fi
./x-ui &
exec ./gateway-bin
