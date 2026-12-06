#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

# The guard reads group membership from one `pacman -Sg` call; the stub
# answers only that, the way the real sync db would.
cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
[[ ${1:-} == "-Sg" ]] || exit 1
cat <<'GROUPS'
base base-devel
sigmaos-platform-apple-silicon sigmaos-mac sigmaos-mac-boot alsa-ucm-conf-aurora
sigmaos-platform-qualcomm asus-zenbook-a16-audio acer-aspire-16-ai-audio
sigmaos-platform-mystery future-gadget
core linux
GROUPS
STUB
chmod +x "$stub_bin/pacman"

set_platform() {
  cat >"$stub_bin/sigmaos-hw-platform" <<STUB
#!/bin/bash
echo "$1"
STUB
  chmod +x "$stub_bin/sigmaos-hw-platform"
}

guard() {
  printf '%s\n' "$1" | PATH="$stub_bin:$PATH" "$ROOT/default/libalpm/scripts/sigmaos-platform-guard"
}

set_platform aarch64-qualcomm

if guard "sigmaos-mac asus-zenbook-a16-audio linux" >"$test_tmp/mixed.out" 2>"$test_tmp/mixed.err"; then
  fail "platform guard refuses a transaction carrying another platform's package"
fi
grep -q 'sigmaos-mac' "$test_tmp/mixed.err" || fail "platform guard names the refused package"
grep -q 'aarch64-apple' "$test_tmp/mixed.err" || fail "platform guard names the required platform"
grep -q 'aarch64-qualcomm' "$test_tmp/mixed.err" || fail "platform guard names this machine's platform"
! grep -q 'asus-zenbook-a16-audio\|linux' "$test_tmp/mixed.err" || fail "platform guard does not flag matching or untagged packages"
pass "platform guard refuses off-platform packages and names them"

guard "asus-zenbook-a16-audio linux" >"$test_tmp/ok.out" 2>"$test_tmp/ok.err"
[[ ! -s $test_tmp/ok.err ]] || fail "platform guard flags packages for their own platform"
pass "platform guard allows packages tagged for this platform"

set_platform aarch64-apple
guard "sigmaos-mac sigmaos-mac-boot" >"$test_tmp/apple.out" 2>"$test_tmp/apple.err"
[[ ! -s $test_tmp/apple.err ]] || fail "platform guard flags Apple packages on Apple Silicon"
pass "platform guard allows Apple Silicon packages on aarch64-apple"

set_platform aarch64-qualcomm
if guard "future-gadget" >"$test_tmp/unknown.out" 2>"$test_tmp/unknown.err"; then
  fail "platform guard allows a package with an unmapped platform tag"
fi
grep -q 'no platform mapping' "$test_tmp/unknown.err" || fail "platform guard explains the unmapped tag"
pass "platform guard fails closed on unknown platform tags"

guard "" >"$test_tmp/empty.out" 2>"$test_tmp/empty.err"
pass "platform guard allows an empty transaction"
