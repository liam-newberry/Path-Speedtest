#!/bin/bash
# Offline check: fakes the network tools. Run: ./test.sh
cd "$(dirname "$0")" || exit 1
fake=$(mktemp -d)
trap 'rm -rf "$fake"' EXIT

cat >"$fake/networksetup" <<'EOF'
#!/bin/sh
printf 'Hardware Port: USB 10/100/1000 LAN\nDevice: en7\n\nHardware Port: Wi-Fi\nDevice: en0\n'
EOF
# Only Wi-Fi has an address, like a Mac with no cable.
cat >"$fake/ipconfig" <<'EOF'
#!/bin/sh
[ "$2" = en0 ]
EOF
cat >"$fake/networkQuality" <<'EOF'
#!/bin/sh
echo "$*" >"$(dirname "$0")/args"
[ -n "${BROKEN:-}" ] && { echo '{"error_code": -1009}'; exit; }
echo '{"base_rtt": 20.4, "dl_throughput": 160000000, "ul_throughput": 40000000}'
EOF
chmod +x "$fake"/*
export PATH="$fake:$PATH"

check() { case "$1" in *"$2"*) ;; *) echo "FAIL: wanted '$2', got '$1'"; exit 1 ;; esac; }

out=$(./pathspeed wifi)
check "$out" "wifi (en0)"
check "$out" "Ping:     20 ms"
check "$out" "Download: 160.0 Mbps"
check "$out" "Upload:   40.0 Mbps"
check "$(cat "$fake/args")" "-c -s -M 10 -I en0"
check "$(./pathspeed 10)" "current connection"
check "$(cat "$fake/args")" "-M 20"
check "$(./pathspeed ethernet 2>&1)" "no active ethernet connection"
for bad in nope 0 2.5 08 "wifi x"; do
  check "$(./pathspeed $bad 2>&1)" "usage:"
done
check "$(BROKEN=1 ./pathspeed 2>&1)" "test failed"
echo "all checks passed"
