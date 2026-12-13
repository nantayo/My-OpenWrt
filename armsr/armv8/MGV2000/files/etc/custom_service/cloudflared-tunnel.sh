#!/bin/sh
# 开机自启：用 Cloudflare quick tunnel 反代内网集群 (10.165.28.196:13000)
# 由 /etc/rc.local 调用。新地址见系统日志：LuCI 状态 -> 系统日志，搜索 cloudflared
# 也写到 /tmp/cloudflared.url（内存，重启即清；不写 eMMC）

PROG=/usr/bin/cloudflared
TARGET=http://10.165.28.196:13000
LOG=/tmp/cloudflared.log
URLFILE=/tmp/cloudflared.url

[ -x "$PROG" ] || exit 0
pidof cloudflared >/dev/null 2>&1 && exit 0

# 等外网就绪（用百度确认，最多约 3 分钟）
n=0
while [ $n -lt 36 ]; do
	uclient-fetch -T 5 -O /dev/null http://www.baidu.com >/dev/null 2>&1 && break
	n=$((n + 1))
	sleep 5
done

# 起隧道；quick tunnel 有时会 429，失败则重试
while :; do
	$PROG --no-autoupdate tunnel --url "$TARGET" \
		--protocol http2 --edge-ip-version 4 >"$LOG" 2>&1 &
	cf_pid=$!

	url=""
	m=0
	while [ $m -lt 18 ]; do
		sleep 5
		url=$(grep -aoE 'https://[a-z0-9-]+\.trycloudflare\.com' "$LOG" | head -1)
		[ -n "$url" ] && break
		grep -aq '429' "$LOG" && break
		m=$((m + 1))
	done

	if [ -n "$url" ]; then
		echo "$url/v1" >"$URLFILE"
		logger -t cloudflared "quick tunnel up: $url/v1"
		break
	fi

	logger -t cloudflared "quick tunnel provisioning failed, retry in 60s"
	kill "$cf_pid" 2>/dev/null
	sleep 60
done
