#!/usr/bin/env bash
# Joins a CI job to a private network (NetBird) and waits until one port in it answers.
# action.yml calls this and describes how to use it.
#
#   NB_SETUP_KEY    the setup key. docker gets it by this name, so that it is on no
#                   command line
#   NB_HOSTNAME     the job's name in NetBird
#   NETBIRD_REACH   what has to answer: <NetBird address>:<port>
#
# Exit code 1 if an input is invalid, or if NetBird or the port does not answer in time.
# The container may be running then. The calling job removes it.
set -euo pipefail
export LC_ALL=C # for the character ranges below

# renovate: datasource=docker depName=netbirdio/netbird
NETBIRD_VERSION=0.85.2

CONTAINER=netbird-ci
TIMEOUT=60 # seconds, for NetBird and again for the port

label='[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?'
# NetBird's range, 100.64.0.0/10.
byte='(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])'
address="100\\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\\.$byte\\.$byte"
# NetBird's setup keys are UUIDs. without_keys relies on that.
hex='[0-9A-Fa-f]'
key="${hex}{8}(-?${hex}{4}){3}-?${hex}{12}"

# without_keys: stdin without anything that looks like a setup key. Every message goes
# through this, because GitHub masks only the exact spelling of a secret.
without_keys() { sed -E "s/$key/<removed>/g"; }

die() { without_keys <<<"ERROR: $1" >&2; exit 1; }

# give_up <message>: exits and shows the end of NetBird's log.
give_up() {
  docker logs --tail 40 "$CONTAINER" 2>&1 | without_keys | sed 's/^/netbird: /' >&2 || true
  die "$1 (see NetBird's log above)"
}

# at_most <seconds>: prints how long the next step may take, so that it ends before the
# deadline of wait_until. Fails if no time is left.
at_most() {
  local left
  left=$((deadline - $(date +%s)))
  [ "$left" -gt 0 ] || return 1
  echo $((left < $1 ? left : $1))
}

# wait_until <command...>: runs it once a second until it succeeds. Fails after TIMEOUT
# seconds.
wait_until() {
  local deadline
  deadline=$(($(date +%s) + TIMEOUT))
  until "$@"; do
    at_most 1 >/dev/null || return 1
    sleep 1
  done
}

netbird_connected() {
  local limit
  limit="$(at_most 10)" || return 1
  timeout "$limit" docker exec "$CONTAINER" netbird status --check startup >/dev/null 2>&1
}

# port_answers <address> <port>: opens a connection and closes it again. It sends
# nothing. Address and port are arguments of the inner bash, not part of its code.
port_answers() {
  local limit
  limit="$(at_most 5)" || return 1
  timeout "$limit" bash -c 'exec 3<>"/dev/tcp/$1/$2"' _ "$1" "$2" 2>/dev/null
}

main() {
  local reach="${NETBIRD_REACH:-}" port error

  command -v docker >/dev/null || die "docker is not installed on this runner"

  [[ "${NB_SETUP_KEY:-}" =~ ^$key$ ]] || die "the input setup-key is empty or not a NetBird setup key. Does the job have the secret?"
  [[ "${NB_HOSTNAME:-}" =~ ^$label$ ]] \
    || die "the input hostname must be one part of a host name, in lower case: $(printf %q "${NB_HOSTNAME:-}")"
  port="${reach##*:}"
  [[ "$reach" =~ ^$address:[1-9][0-9]{0,4}$ && "$port" -le 65535 ]] \
    || die "the input reach must be <address>:<port>, with an address in 100.64.0.0/10: $(printf %q "$reach")"

  # NB_DISABLE_DNS: the job keeps the runner's DNS.
  error="$(docker run --detach --quiet --name "$CONTAINER" --network host \
    --cap-add NET_ADMIN --cap-add NET_RAW --cap-add BPF --device /dev/net/tun \
    --env NB_SETUP_KEY --env NB_HOSTNAME \
    --env NB_DISABLE_DNS=true --env NB_DISABLE_IPV6=true \
    "docker.io/netbirdio/netbird:$NETBIRD_VERSION" 2>&1)" \
    || die "could not start NetBird: $error"
  unset NB_SETUP_KEY

  wait_until netbird_connected || give_up "NetBird did not connect within $TIMEOUT seconds"
  wait_until port_answers "${reach%:*}" "$port" \
    || give_up "NetBird is connected, but $reach did not answer within $TIMEOUT seconds"

  without_keys <<<"Joined the private network as $NB_HOSTNAME. $reach answers."
}

main "$@"
