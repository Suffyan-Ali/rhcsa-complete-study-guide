# Solution 05 · Shared evidence and recovery

[Question paper](05.md) · [Scoring rules](README.md)

One implementation follows. Read each check before typing. Commands marked by host or reboot comments belong in different console sessions. Do not paste whole blocks. Stop on identity or device mismatches. Re-export `GUIDE` after reconnecting if needed.

## Task 1

On node2 build /srv/export/guide with the single line release-7, owner root, directory mode 755 and file mode 644.

Confirm readable content and root ownership without permitting client writes.

```bash
sudo mkdir /srv/export
echo release-7 | sudo tee /srv/export/guide
sudo chmod 755 /srv/export
sudo chmod 644 /srv/export/guide
stat -c '%U %a' /srv/export /srv/export/guide
```

## Task 2

Export that directory read-only only to 192.168.77.11 and retain root squashing. Start the service persistently.

The effective export must show the expected client and read-only, root-squashed access. The supplied file uses a single client address.

```bash
sudo install -m644 "$GUIDE/configurations/lab.exports" /etc/exports.d/lab.exports
sudo systemctl enable --now nfs-server
sudo exportfs -rav
sudo exportfs -v
```

## Task 3

Allow NFSv4 through the private server zone now and after reboot. Verify the listener.

Check the zone assignment before the change. Require a TCP listener on 2049. Do not expose unrelated RPC services.

```bash
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --zone=internal --add-service=nfs
sudo firewall-cmd --permanent --zone=internal --add-service=nfs
sudo ss -ltn 'sport = :2049'
```

## Task 4

On node1 mount the share read-only at /mnt/audit, verify the source, record a digest and unmount.

Expect release-7 and the exported server path. The saved digest will identify the same content under a different path.

```bash
sudo mkdir /mnt/audit
sudo mount -t nfs -o vers=4,ro,nodev,nosuid node2.lab.test:/srv/export /mnt/audit
findmnt /mnt/audit
sha256sum /mnt/audit/guide > ~/manual.sum
cat /mnt/audit/guide
sudo umount /mnt/audit
```

## Task 5

On node1 configure /shares/manual as an indirect automount with an idle limit of 60 seconds.

The master map defines the parent and timeout. The second file supplies the manual key. Inspect the map for the actual server path.

```bash
sudo install -m644 "$GUIDE/configurations/study.autofs" /etc/auto.master.d/study.autofs
sudo install -m644 "$GUIDE/configurations/auto.study" /etc/auto.study
sudo systemctl enable --now autofs
sudo systemctl reload autofs
sudo automount -m
```

## Task 6

Trigger the mount, compare checksums and show that an idle mount can expire.

Compare the first field, since paths differ. Close open references. Polling may delay expiration. A missing child at idle is expected. Do not access the key while waiting.

```bash
sha256sum /shares/manual/guide
cat ~/manual.sum
findmnt -T /shares/manual/guide
cd "$HOME"
sleep 130
findmnt -t nfs,nfs4
```

## Task 7

On node1 create auditor and a root-only /srv/evidence containing a copy of guide. Prove the initial read fails as auditor.

Expect permission denied because the parent lacks traversal for auditor. The local copy is separate from the read-only export.

```bash
sudo useradd -m auditor
sudo install -d -m 0700 /srv/evidence
sudo install -m 0644 /shares/manual/guide /srv/evidence/guide
sudo -u auditor cat /srv/evidence/guide
namei -l /srv/evidence/guide
```

## Task 8

Grant auditor traversal only on the parent plus read access to guide. Remove access for other non-owners. Prove reading works and writing fails.

A named ACL and its mask should allow only the required operations. Expect release-7 followed by protected.

```bash
sudo chmod 600 /srv/evidence/guide
sudo setfacl -m u:auditor:--x /srv/evidence
sudo setfacl -m u:auditor:r-- /srv/evidence/guide
sudo getfacl /srv/evidence/guide
sudo -u auditor cat /srv/evidence/guide
sudo -u auditor test ! -w /srv/evidence/guide && echo protected
```

## Task 9

As student preserve the downloaded guide using bzip2 tar. Restore into a new empty directory and compare it with the server copy.

Inspect the listing before extraction. Require verified. The independent restore proves more than a successful archive listing.

```bash
mkdir -p ~/proof ~/restored
cp /shares/manual/guide ~/proof/guide
tar -cjf ~/evidence.tbz -C ~/proof guide
tar -tjf ~/evidence.tbz
tar -xjf ~/evidence.tbz -C ~/restored
cmp ~/restored/guide /shares/manual/guide && echo verified
```

## Task 10

Use a small Bash program to report the first field from the saved digest only when the supplied file is readable. Return 2 on missing arguments.

Expect the digest alone for a valid file and 2 for missing input. The program uses the first field and consumes the remaining path separately.

```bash
cat > ~/digest.sh <<'SH'
#!/usr/bin/env bash
[[ $# == 1 ]] || exit 2
[[ -f "$1" && -r "$1" ]] || exit 1
read -r digest rest < "$1" || exit 1
echo "$digest"
SH
bash ~/digest.sh ~/manual.sum
bash ~/digest.sh || echo "$?"
```

## Task 11

At node1's authorized console choose rescue mode for a single boot, inspect root mount flags and return to the original default.

At GRUB press e, append systemd.unit=rescue.target to the linux line and boot with Ctrl+X. Use the known root password. Reboot normally after checking the root source. Do not save the override.

```bash
systemctl get-default
sudo systemctl reboot
# In the authenticated rescue console
findmnt -no SOURCE,OPTIONS /
systemctl --failed
systemctl reboot
```

## Task 12

After a controlled restart of node2, prove persistent export and client behavior from a normal node1 boot.

Start the first reboot on node2. Require the saved export, private rule, original node1 target, autofs enablement and two matching reads. Restore the private pair together.

```bash
sudo systemctl reboot
# On node2 after restart
sudo exportfs -v
sudo firewall-cmd --zone=internal --query-service=nfs
# Once node2 is ready, on node1 reboot again and check after login.
sudo systemctl reboot
# On node1 after login
systemctl get-default
systemctl is-enabled autofs
cat /shares/manual/guide
sudo -u auditor cat /srv/evidence/guide
```

## Reset

Keep only non-sensitive observations outside the lab. Power off and restore the original guest checkpoint, including all training disks and both guests where applicable. Check the baseline before the next attempt.
