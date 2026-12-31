#!/usr/bin/env bash
# Read-only sanity check for the two virtual drives described in SETUP.md.
set -euo pipefail
stop() { printf 'STOP: %s\n' "$1" >&2; exit 1; }
[[ $# == 2 ]] || stop "supply a device and its expected serial"
case "$1:$2" in
  /dev/vdb:TRAIN-A|/dev/vdc:TRAIN-B) ;;
  *) stop "unexpected device or serial" ;;
esac
[[ -b "$1" ]] || stop "block device missing"
[[ $(systemd-detect-virt --vm) == kvm ]] || stop "expected the KVM training guest"
[[ $(lsblk -dnro SERIAL "$1") == "$2" ]] || stop "serial mismatch"
[[ $(lsblk -bdnro SIZE "$1") == 8589934592 ]] || stop "expected exactly eight GiB"
[[ $(lsblk -nr -o TYPE "$1") == disk ]] || stop "children present or wrong type"
mounts=$(lsblk -nr -o MOUNTPOINTS "$1")
[[ -z $mounts ]] || stop "mount or swap detected"
holders=$(ls -A "/sys/class/block/${1##*/}/holders")
[[ -z $holders ]] || stop "active holders detected"
signatures=$(sudo wipefs --no-act --noheadings --output TYPE "$1")
[[ -z $signatures ]] || stop "signature detected"
printf 'No recognized use on %s (%s). Confirm provenance in virt-manager separately.\n' "$1" "$2"
