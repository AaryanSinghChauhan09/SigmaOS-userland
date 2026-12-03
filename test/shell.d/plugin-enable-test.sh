#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT
mkdir -p "$TMPDIR/home" "$TMPDIR/bin"
calls="$TMPDIR/calls"

cat >"$TMPDIR/bin/sigmaos-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SIGMAOS_TEST_CALLS"
printf 'ok\n'
SH
chmod +x "$TMPDIR/bin/sigmaos-shell"

run_enable() {
  HOME="$TMPDIR/home" \
    SIGMAOS_PATH="$ROOT" \
    SIGMAOS_TEST_CALLS="$calls" \
    PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    sigmaos-plugin-enable "$@"
}

run_enable sigmaos.active-window --section right >/dev/null
grep -Fqx 'shell enablePlugin sigmaos.active-window {"section":"right"}' "$calls" ||
  fail "plugin enable did not combine activation and placement"
pass "plugin enable combines activation and placement in one shell mutation"

run_enable sigmaos.clock --before sigmaos.weather >/dev/null
grep -Fqx 'shell enablePlugin sigmaos.clock {"before":"sigmaos.weather"}' "$calls" ||
  fail "plugin enable did not preserve relative placement"
pass "plugin enable forwards relative placement"

run_enable sigmaos.dropbox >/dev/null
grep -Fqx 'shell enablePlugin sigmaos.dropbox {}' "$calls" ||
  fail "plugin enable did not use manifest-default placement"
pass "plugin enable leaves default placement to the registry"

if run_enable sigmaos.bar --section right >/dev/null 2>&1; then
  fail "plugin enable accepted placement for a full bar"
fi
pass "plugin enable rejects placement for full bars"
