#!/usr/bin/env bash
# macOS/Linux: 用「带远程调试端口 + 独立 profile」的方式启动 Chrome。
set -euo pipefail
PORT="${1:-9222}"
DEFAULT_PROFILE="$HOME/.skill-chrome-profile"
LEGACY_PROFILE="$HOME/.money-chrome-profile"
PROFILE="${BOSS_CHROME_PROFILE:-$DEFAULT_PROFILE}"
LOG="/tmp/cheat-on-skill-boss-chrome.log"

if [[ ! -d "$PROFILE" && -d "$LEGACY_PROFILE" && -z "${BOSS_CHROME_PROFILE:-}" ]]; then
  PROFILE="$LEGACY_PROFILE"
  echo "检测到旧 profile: $LEGACY_PROFILE"
fi

mkdir -p "$PROFILE"
echo "启动 Chrome(调试端口 $PORT, profile=$PROFILE)"
echo "→ 在打开的窗口里扫码登录 BOSS直聘,保持窗口开着"

if command -v open >/dev/null 2>&1; then
  : > "$LOG"
  open -na "Google Chrome" --args \
    --remote-debugging-port="$PORT" \
    --user-data-dir="$PROFILE" \
    --no-first-run \
    --no-default-browser-check \
    "https://www.zhipin.com" >>"$LOG" 2>&1
  echo "Chrome 已通过 open 启动。日志: $LOG"
else
  CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  nohup "$CHROME" \
    --remote-debugging-port="$PORT" \
    --user-data-dir="$PROFILE" \
    --no-first-run \
    --no-default-browser-check \
    "https://www.zhipin.com" >"$LOG" 2>&1 &
  disown "$PID" 2>/dev/null || true
fi
echo "关闭 Chrome 窗口才会结束登录态会话。"

for _ in {1..20}; do
  if node -e "require('node:http').get('http://127.0.0.1:$PORT/json/version', r => process.exit(r.statusCode === 200 ? 0 : 1)).on('error', () => process.exit(1))" >/dev/null 2>&1; then
    echo "Chrome 调试端口已就绪: 127.0.0.1:$PORT"
    exit 0
  fi
  sleep 0.5
done

echo "Chrome 已尝试启动，但 127.0.0.1:$PORT 暂不可读。"
echo "→ 可查看日志: $LOG"
exit 1
