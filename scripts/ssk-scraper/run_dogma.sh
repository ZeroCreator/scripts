#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

umask 077
exec >> "$SCRIPT_DIR/run_dogma.log" 2>&1
printf '[%s] Запуск parse_dogma\n' "$(date -Is)"

"$SCRIPT_DIR/run_remote.sh" '"$HOME/.local/bin/uv" run --no-sync python manage.py parse_dogma'
