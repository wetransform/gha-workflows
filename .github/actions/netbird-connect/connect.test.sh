#!/usr/bin/env bash
# Tests for connect.sh and how action.yml calls it.
#
# `docker` and the connection to the port are stubs. So is the clock: whatever takes
# time moves it on, so a minute of waiting takes no time. PATH holds only the stubs and
# a few harmless tools, so nothing here can start NetBird or reach a private address.
# shellcheck disable=SC2016  # the $(...) are inputs, not code
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
bin="$tmp/bin"
export STUB="$tmp/stub"
mkdir "$bin" "$STUB"

ln -s "$(command -v cat)" "$(command -v sed)" "$bin/"

# The stubs note calls that connect.sh must not make in $STUB/unexpected.
#
# STUB_RUN_FAILS       `docker run` fails
# STUB_STARTED_AFTER   the second from which NetBird is connected
# STUB_STATUS_TAKES    seconds until `netbird status` answers, as long as NetBird is not connected
# STUB_ANSWERS_AFTER   the second from which the port answers
# STUB_PORT_SILENT     until then, connections are not refused, but get no reply
# $STUB/netbird.log    what `docker logs` prints
cat >"$bin/docker" <<'EOS'
#!/usr/bin/env bash
echo "$*" >>"$STUB/docker.log"
now="$(cat "$STUB/clock")"
case "$*" in
  "run "*)
    printf '%s' "${NB_SETUP_KEY:-}" >"$STUB/key"
    printf '%s' "${NB_HOSTNAME:-}" >"$STUB/hostname"
    [ -z "${STUB_RUN_FAILS:-}" ] || { echo "docker: Error response from daemon: NB_SETUP_KEY=${NB_SETUP_KEY:-}" >&2; exit 125; }
    echo 0123456789abcdef ;;
  "exec netbird-ci netbird status --check startup")
    [ -z "${NB_SETUP_KEY:-}" ] || echo "docker exec got the setup key" >>"$STUB/unexpected"
    [ "$now" -lt "${STUB_STARTED_AFTER:-0}" ] || exit 0
    echo $((now + ${STUB_STATUS_TAKES:-0})) >"$STUB/clock"
    echo "Error: startup check: management not connected, key $(cat "$STUB/key")" >&2
    exit 1 ;;
  "logs --tail 40 netbird-ci") cat "$STUB/netbird.log" >&2 ;;
  *) echo "docker $*" >>"$STUB/unexpected"; exit 99 ;;
esac
EOS

# connect.sh opens the connection with `bash -c <code> _ <address> <port>`. So `bash -c`
# goes to a stub. Everything else goes to the real bash, which also runs the scripts here.
bash="$(command -v bash)"
cat >"$bin/bash" <<EOS
#!$bash
[ "\${1:-}" != -c ] || exec "$bin/connection" "\${@:2}"
exec "$bash" "\$@"
EOS
# A real connection gives up after about 130 seconds without a reply.
cat >"$bin/connection" <<'EOS'
#!/usr/bin/env bash
[ -z "${NB_SETUP_KEY:-}" ] || echo "bash -c got the setup key" >>"$STUB/unexpected"
printf '%s' "$1" >"$STUB/code"
echo "${*:2}" >>"$STUB/connections.log"
now="$(cat "$STUB/clock")"
[ "$now" -lt "${STUB_ANSWERS_AFTER:-0}" ] || exit 0
[ -z "${STUB_PORT_SILENT:-}" ] || echo $((now + 130)) >"$STUB/clock"
echo "bash: connect: Connection refused" >&2
exit 1
EOS

# Ends a command that takes longer on the stub clock than its limit. No limit at all is
# what the real one makes of 0.
cat >"$bin/timeout" <<'EOS'
#!/usr/bin/env bash
end=$(($(cat "$STUB/clock") + $1))
[ "$1" -gt 0 ] || { echo "timeout $*" >>"$STUB/unexpected"; exit 99; }
shift
rc=0
"$@" || rc=$?
[ "$(cat "$STUB/clock")" -le "$end" ] || { echo "$end" >"$STUB/clock"; exit 124; }
exit "$rc"
EOS
cat >"$bin/date" <<'EOS'
#!/usr/bin/env bash
[ "$*" = +%s ] && cat "$STUB/clock"
EOS
cat >"$bin/sleep" <<'EOS'
#!/usr/bin/env bash
echo $(($(cat "$STUB/clock") + $1)) >"$STUB/clock"
EOS
chmod +x "$bin"/{bash,connection,docker,timeout,date,sleep}

for tool in bash docker timeout date sleep; do
  found="$(PATH="$bin" "$bash" -c 'command -v "$1"' _ "$tool")"
  [ "$found" = "$bin/$tool" ] || fail "test setup: $tool is '$found', not the stub"
done
[ -z "$(PATH="$bin" "$bash" -c 'command -v netbird nc ssh curl' || true)" ] || fail "test setup: PATH holds more than it should"
echo "ok: only the stubs are in reach"

# ---- helpers -----------------------------------------------------------------

# Not a real key, but in NetBird's format.
GOOD_KEY=00000000-AAAA-4000-8000-BBBBBBBBBBBB

# reset: good inputs, and a NetBird that works.
reset() {
  KEY="$GOOD_KEY" HOST=ci-test REACH=100.64.0.10:22
  echo "INFO client/internal/connect.go: connecting" >"$STUB/netbird.log"
}

# run_connect: sets out, rc and waited (seconds on the stub clock). No run may show the
# key, whatever happens.
run_connect() {
  local file
  for file in docker.log connections.log unexpected code key hostname; do : >"$STUB/$file"; done
  echo 0 >"$STUB/clock"
  rc=0
  out="$(PATH="$bin" NB_SETUP_KEY="$KEY" NB_HOSTNAME="$HOST" NETBIRD_REACH="$REACH" ./connect.sh 2>&1 </dev/null)" || rc=$?
  waited="$(cat "$STUB/clock")"
  [ ! -s "$STUB/unexpected" ] || fail "unexpected call: $(cat "$STUB/unexpected")"
  if [ -n "$KEY" ]; then
    ! grep -qiF -e "$KEY" -e "${KEY//-/}" <<<"$out" || fail "the setup key is in the output"
    ! grep -qiF -e "$KEY" -e "${KEY//-/}" "$STUB/docker.log" "$STUB/connections.log" "$STUB/code" \
      || fail "the setup key is on a command line"
  fi
}

# expect_joined <description> <seconds>
expect_joined() {
  run_connect
  [ "$rc" -eq 0 ] || fail "$1: expected exit 0, got $rc: $out"
  [ "$waited" -eq "$2" ] || fail "$1: expected to wait $2 seconds, not $waited"
  [ "$out" = "Joined the private network as $HOST. $REACH answers." ] || fail "$1: unexpected output: $out"
  [ "$(tail -n 1 "$STUB/connections.log")" = "_ ${REACH%:*} ${REACH#*:}" ] \
    || fail "$1: address and port must be arguments: $(cat "$STUB/connections.log")"
  echo "ok: $1"
}
# expect_failure <description> <expected message>...
expect_failure() {
  local desc="$1" want
  shift
  run_connect
  [ "$rc" -eq 1 ] || fail "$desc: expected exit 1, got $rc: $out"
  for want; do grep -qF -- "$want" <<<"$out" || fail "$desc: expected '$want' in: $out"; done
  echo "ok: $desc"
}
# expect_refused <description> <expected message>...: before anything starts, with one
# line of output. More lines would mean that bash ran a part of the input.
expect_refused() {
  expect_failure "$@"
  [ "$(wc -l <<<"$out")" -eq 1 ] || fail "$1: expected one line of output: $out"
  [ ! -s "$STUB/docker.log" ] || fail "$1: docker was called: $(cat "$STUB/docker.log")"
  [ ! -s "$STUB/connections.log" ] || fail "$1: a connection was opened: $(cat "$STUB/connections.log")"
}

# ---- waiting -----------------------------------------------------------------

not_connected="NetBird did not connect within 60 seconds"
no_answer="NetBird is connected, but 100.64.0.10:22 did not answer within 60 seconds"

reset
expect_joined "everything answers at once" 0
STUB_STARTED_AFTER=30 STUB_ANSWERS_AFTER=40 expect_joined "NetBird connects after 30 seconds, the port answers after 40" 40
# Each of the two has 60 seconds of its own.
STUB_STARTED_AFTER=59 STUB_ANSWERS_AFTER=118 expect_joined "both take almost 60 seconds" 118
# An attempt without a reply ends early enough for the next one.
STUB_STARTED_AFTER=10 STUB_STATUS_TAKES=130 expect_joined "netbird status hangs at first" 11
STUB_ANSWERS_AFTER=10 STUB_PORT_SILENT=1 expect_joined "the port gives no reply at first" 12

STUB_STARTED_AFTER=999 expect_failure "NetBird does not connect" "$not_connected" "netbird: INFO client/internal/connect.go"
[ "$waited" -eq 60 ] || fail "NetBird does not connect: expected to wait 60 seconds, not $waited"
[ ! -s "$STUB/connections.log" ] || fail "NetBird does not connect: the port was tried anyway"
STUB_STARTED_AFTER=999 STUB_STATUS_TAKES=130 expect_failure "netbird status hangs" "$not_connected"
[ "$waited" -eq 60 ] || fail "netbird status hangs: expected to wait 60 seconds, not $waited"

STUB_STARTED_AFTER=30 STUB_ANSWERS_AFTER=999 expect_failure "the port refuses connections" "$no_answer" "netbird: INFO client/internal/connect.go"
[ "$waited" -eq 90 ] || fail "the port refuses connections: expected to wait 30 and 60 seconds, not $waited"
STUB_STARTED_AFTER=30 STUB_ANSWERS_AFTER=999 STUB_PORT_SILENT=1 expect_failure "the port gives no reply" "$no_answer"
[ "$waited" -eq 90 ] || fail "the port gives no reply: expected to wait 30 and 60 seconds, not $waited"

# ---- the connection ----------------------------------------------------------

# The stub does not run the code that opens the connection. So run it here, against a
# port of this machine that takes one connection and tells how much it received.
reset
run_connect
code="$(cat "$STUB/code")"
[[ "$code" != *[0-9].[0-9]* ]] || fail "an address in the code: $code"
exec 3< <(perl -MIO::Socket::INET -e '
  $| = 1;
  alarm 10;
  my $server = IO::Socket::INET->new(Listen => 1, LocalAddr => "127.0.0.1") or die "$!\n";
  print $server->sockport, "\n";
  my $received = sysread($server->accept, my $data, 100);
  print "received $received bytes\n";
')
read -r port <&3 || fail "test setup: no port to connect to"
timeout 10 bash -c "$code" _ 127.0.0.1 "$port" || fail "the code does not connect to an open port: $code"
read -r received <&3 || fail "the code opened no connection: $code"
[ "$received" = "received 0 bytes" ] || fail "the code must send nothing, but the port $received"
! timeout 10 bash -c "$code" _ 127.0.0.1 "$port" 2>/dev/null || fail "the code finds a closed port open: $code"
exec 3<&-
echo "ok: the code connects, and sends nothing"

# ---- the setup key -----------------------------------------------------------

# In every spelling NetBird's log might use.
reset
printf 'ERROR login failed: setup key %s is invalid\n{"key":"%s","short":"%s"}\n' \
  "$GOOD_KEY" "${GOOD_KEY,,}" "${GOOD_KEY//-/}" >"$STUB/netbird.log"
STUB_STARTED_AFTER=999 expect_failure "the key in NetBird's log" "ERROR login failed: setup key <removed> is invalid"
STUB_ANSWERS_AFTER=999 expect_failure "the key in NetBird's log, once connected" "ERROR login failed: setup key <removed> is invalid"
STUB_RUN_FAILS=1 expect_failure "docker does not start NetBird" "could not start NetBird" "Error response from daemon: NB_SETUP_KEY=<removed>"

reset
# In lower case, it is a valid name. GitHub would not mask it.
HOST="ci-${GOOD_KEY,,}"
run_connect
[ "$out" = "Joined the private network as ci-<removed>. $REACH answers." ] || fail "the key in the hostname: unexpected output: $out"
echo "ok: the key in the hostname"

reset
HOST="$GOOD_KEY" expect_refused "the key as hostname" "hostname" "<removed>"
REACH="$GOOD_KEY" expect_refused "the key as reach" "reach" "<removed>"

for KEY in "" "not a key" "${GOOD_KEY%?}" "${GOOD_KEY}0" "$GOOD_KEY"$'\nNB_X=1' " $GOOD_KEY" "$GOOD_KEY;id"; do
  expect_refused "setup key refused: $(printf %q "$KEY")" "setup-key"
done

# ---- what docker gets --------------------------------------------------------

reset
run_connect
[ "$(cat "$STUB/key")" = "$GOOD_KEY" ] || fail "docker did not get the setup key"
[ "$(cat "$STUB/hostname")" = ci-test ] || fail "docker did not get the hostname"
version="$(sed -n 's/^NETBIRD_VERSION=//p' connect.sh)"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "connect.sh must pin one version of NetBird, not '$version'"
want="run --detach --quiet --name netbird-ci --network host"
want+=" --cap-add NET_ADMIN --cap-add NET_RAW --cap-add BPF --device /dev/net/tun"
want+=" --env NB_SETUP_KEY --env NB_HOSTNAME --env NB_DISABLE_DNS=true --env NB_DISABLE_IPV6=true"
want+=" docker.io/netbirdio/netbird:$version"
[ "$(grep '^run ' "$STUB/docker.log")" = "$want" ] || fail "docker run: expected '$want', got: $(cat "$STUB/docker.log")"
echo "ok: the container's settings"

# Without this comment on the line above, Renovate does not find the version.
[ "$(sed -n '/^NETBIRD_VERSION=/{x;p};h' connect.sh)" = "# renovate: datasource=docker depName=netbirdio/netbird" ] \
  || fail "the comment for Renovate must be on the line above NETBIRD_VERSION"
echo "ok: the comment for Renovate"

# ---- inputs ------------------------------------------------------------------

long="$(printf 'a%.0s' {1..64})"
for HOST in "" ci_c "ci c" "ci-c;id" '$(id)' -ci ci- ci.c CI $'ci\nNB_X=1' "$long"; do
  expect_refused "hostname refused: $(printf %q "$HOST")" "hostname"
done

reset
for REACH in 100.64.0.0:1 100.99.200.10:443 100.127.255.255:65535; do
  expect_joined "reach accepted: $REACH" 0
done
for REACH in "" 100.64.0.10 100.64.0.10: :22 22 \
  100.64.0.10:0 100.64.0.10:022 100.64.0.10:65536 100.64.0.10:100000 100.64.0.10:ssh 100.64.0.10:-1 \
  100.64.0.10:22:22 100.64.0.10:22/tcp 100.64.0.10/22 \
  100.63.255.255:22 100.128.0.0:22 101.64.0.10:22 10.0.0.1:22 127.0.0.1:22 203.0.113.9:22 \
  100.64.0.256:22 100.64.0:22 100.64.0.1.2:22 1100.64.0.10:22 100.064.0.10:22 100x64.0.10:22 \
  localhost:22 server.example.net:22 '[fd00::1]:22' \
  '100.64.0.10:22;id' '100.64.0.10;id:22' '100.64.0.10:$(id)' '$(id):22' '100.64.0.10:22$(id)' '100.64.0.10:`id`' '100.64.0.10:x[$(id)]' \
  "100.64.0.10:22 " " 100.64.0.10:22" "100.64.0.10 :22" $'100.64.0.10:22\n' $'100.64.0.10:22\n100.64.0.11:22'; do
  expect_refused "reach refused: $(printf %q "$REACH")" "reach"
done

# ---- the runner and action.yml -----------------------------------------------

reset
mv "$bin/docker" "$tmp/docker"
expect_refused "docker is missing" "docker is not installed on this runner"
mv "$tmp/docker" "$bin/docker"

# An input inside `run` would be part of the script, not a value.
step='.runs.steps[0]'
[ "$(yq '.runs.steps | length' action.yml)" = 1 ] || fail "action.yml: expected one step"
[ "$(yq "$step.run" action.yml)" = '"$GITHUB_ACTION_PATH/connect.sh"' ] || fail "action.yml: run must only call connect.sh"
[ "$(yq "$step.env" action.yml)" = 'NB_SETUP_KEY: ${{ inputs.setup-key }}
NB_HOSTNAME: ${{ inputs.hostname }}
NETBIRD_REACH: ${{ inputs.reach }}' ] || fail "action.yml: the inputs must be passed through env"
[ "$(yq '.inputs | map_values(.required) | to_entries | map(.key + "=" + .value) | join(" ")' action.yml)" \
  = "setup-key=true hostname=true reach=true" ] || fail "action.yml: expected three required inputs"
[ "$(yq '.outputs' action.yml)" = null ] || fail "action.yml: expected no outputs"
for want in "if: always()" "run: docker rm -f netbird-ci"; do
  [[ "$(yq '.description' action.yml)" == *"$want"* ]] || fail "action.yml: the description does not show the step that leaves: $want"
done
echo "ok: action.yml"

echo "PASS"
