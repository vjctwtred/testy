#!/bin/sh
set -x
export PANEL_SECRET_PATH="${PANEL_SECRET_PATH:-admin-hub}"
export WS_SECRET_PATH="${WS_SECRET_PATH:-api/v2/stream}"
export XUI_INIT_WEB_BASE_PATH="/${PANEL_SECRET_PATH}/"
export XUI_IN_DOCKER="true"
export XUI_MAIN_FOLDER="$(pwd)"
export XUI_ENABLE_FAIL2BAN="false"
export XUI_BIN_FOLDER="$(pwd)/bin"
export XUI_DB_FOLDER="$(pwd)/db"
mkdir -p bin db
ls -la
./x-ui &
exec ./gateway-bin
