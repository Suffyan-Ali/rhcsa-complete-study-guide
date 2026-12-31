#!/usr/bin/env bash
# Interactive, append-only practice helper. Never formats, mounts or reboots.
set -euo pipefail
umask 077
stop() { printf 'STOP: %s\n' "$1" >&2; exit 1; }
[[ $# == 2 ]] || stop "expected type and approved LV path"
case "$1:$2" in
  xfs:/dev/vgstudy/data) dest=/srv/labdata; label=LABDATA; flags='defaults 0 0' ;;
  ext4:/dev/vgstudy/records) dest=/srv/records; label=LABREC; flags='defaults 0 2' ;;
  swap:/dev/vgstudy/lab_swap) dest=none; label=''; flags='sw 0 0' ;;
  *) stop "not a supported exercise volume" ;;
esac
[[ $EUID == 0 && -t 0 ]] || stop "use sudo from the guest console"
[[ $(systemd-detect-virt --vm) == kvm ]] || stop "KVM guest only"
[[ -f /etc/fstab && ! -L /etc/fstab && -b $2 ]] || stop "unexpected system layout"
[[ $(lsblk -dnro TYPE "$2") == lvm ]] || stop "expected an LV"
[[ $(blkid -s TYPE -o value "$2") == "$1" ]] || stop "type mismatch"
[[ $(lsblk -nr -o MOUNTPOINTS "$2") == "" ]] || stop "volume already active"
uuid=$(blkid -s UUID -o value "$2")
[[ $uuid =~ ^[[:xdigit:]-]+$ ]] || stop "invalid UUID"
src="UUID=$uuid"
if [[ $1 != swap ]]; then
  [[ $(blkid -s LABEL -o value "$2") == "$label" ]] || stop "expected lab label"
  [[ -d $dest && $(realpath "$dest") == "$dest" ]] || stop "check mount point"
  [[ -z $(ls -A "$dest") ]] || stop "directory contains data"
  if mountpoint -q "$dest"; then stop "already a mount point"; fi
fi
if [[ $1 == ext4 ]]; then src="LABEL=$label"; fi
matches=$(blkid -c /dev/null -t "$src" -o device)
[[ -n $matches && $matches != *$'\n'* && $(readlink -f "$matches") == "$(readlink -f "$2")" ]] || stop "missing or duplicate identifier"
if findmnt --fstab --evaluate --source "$2" >/dev/null || grep -Fq "$src" /etc/fstab; then
  stop "already configured"
fi
if [[ $dest != none ]] && findmnt --fstab --mountpoint "$dest" >/dev/null; then
  stop "destination already configured"
fi
work=$(mktemp -d)
trap 'rm -f "$work/before" "$work/candidate"; rmdir "$work"' EXIT
cp /etc/fstab "$work/before"
cp "$work/before" "$work/candidate"
printf '\n%s %s %s %s\n' "$src" "$dest" "$1" "$flags" | tee -a "$work/candidate"
findmnt --verify --verbose --tab-file "$work/candidate"
read -r -p "Review the proposed row. Type APPEND to add it in this guest: " answer
[[ $answer == APPEND ]] || stop "no changes made"
cmp -s /etc/fstab "$work/before" || stop "table changed, review again"
backup=$(mktemp /root/study-fstab.XXXXXXXX)
cp -p /etc/fstab "$backup"
printf 'Backup: %s\n' "$backup"
printf '\n%s %s %s %s\n' "$src" "$dest" "$1" "$flags" >> /etc/fstab
if ! findmnt --verify --verbose; then
  cp -p "$backup" /etc/fstab
  stop "validation failed, original table restored"
fi
systemctl daemon-reload
printf 'Check the individual mount or swap before reboot.\n'
