#!/usr/bin/env bash
# This test suite does not call a package manager or change system settings.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd -P)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
umask 077
if [[ -f /etc/redhat-release ]]; then cat /etc/redhat-release; fi
printf 'one\ntwo\n' > 'two words'
printf 'three\n' > '-file'
report=(bash "$root/scripts/file-report.sh")
[[ $("${report[@]}" 'two words' '-file') == $'2\ttwo words\n1\t-file' ]]
expect_status() {
  local expected=$1 rc=0
  shift
  "$@" >out 2>err || rc=$?
  [[ $rc == "$expected" && -s err ]]
}
expect_status 2 "${report[@]}"
expect_status 1 "${report[@]}" missing 'two words'
[[ $(cat out) == $'2\ttwo words' ]]
expect_status 1 bash "$root/scripts/check-disk.sh" /invalid INVALID
grep -Fq 'unexpected device' err
expect_status 1 bash "$root/scripts/add-mount.sh" bad /invalid
grep -Fq 'not a supported' err
ln 'two words' preserved
ln -s 'two words' current
[[ preserved -ef current && $(stat -c %a preserved) == 600 ]]
rm -- 'two words'
[[ -L current && ! -e current && -s preserved ]]
printf 'ERROR 12\nINFO ERROR\nWARN 42\n' > events
[[ $(grep -Ec '^(ERROR|WARN) [0-9]{2}$' events) == 2 ]]
printf 'liz\nali\nali\n' | LC_ALL=C sort | uniq -c > counts
grep -Eq '^ *2 ali$' counts
if cat events absent >good 2>errors; then exit 1; fi
[[ -s errors && $(wc -l <good) -eq 3 ]]
echo "PASS file reports, negative guards, links, permissions, matching, pipelines and streams"
if command -v tar >/dev/null && command -v gzip >/dev/null && command -v bzip2 >/dev/null; then
  mkdir gz bz
  sha256sum events > manifest
  tar -czf sample.gz events
  tar -cjf sample.bz events
  tar -xzf sample.gz -C gz
  tar -xjf sample.bz -C bz
  (cd gz && sha256sum -c ../manifest)
  (cd bz && sha256sum -c ../manifest)
  echo 'PASS gzip and bzip2 archive round trips'
else
  echo 'SKIP optional archive round trips: tar, gzip or bzip2 missing'
fi
