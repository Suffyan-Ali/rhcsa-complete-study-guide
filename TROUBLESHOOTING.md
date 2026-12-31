# Incident handbook

[Home](README.md) · [Architecture](architecture-diagrams/README.md) · [Command reference](CHEAT-SHEET.md) · [Safety](SETUP.md)

Start with the symptom, affected users, time, impact and last change. Preserve relevant logs privately. Compare one working path with one failing path. Change one thing at a time. On a real system follow change control, backups, the service owner's recovery procedure and escalation rules. The repairs here belong to the isolated course guests.

## 01 · Boot stops at an emergency prompt

**Clue** · After a storage change the kernel loads but normal login never appears. A mandatory mount may be missing. If no installed root is visible, suspect an earlier initramfs, encryption or disk problem.

**Diagnose** · At the authorized console, identify the first failed dependency, then match its requested source to a real device.

```bash
systemctl --failed
journalctl -xb -p err --no-pager
lsblk -f
findmnt --verify --verbose
```

**Repair** · If the installed root is writable and the study row is wrong, compare it with the known backup. Correct only that row using `sudoedit /etc/fstab`. Validate again, reload definitions with `sudo systemctl daemon-reload` and mount the affected path by target. If the device is missing, restore its attachment or return to the known-good checkpoint. Never format it to clear the error.

**Verify and prevent** · Reboot at the console. Check `systemctl --failed` and read the marker from the actual device. Validate individual mounts before any planned restart.

## 02 · Forgotten local root password

**Clue** · The guest boots and student can still administer it. A locked root account may be intentional. A disk unlock failure is a different incident.

**Diagnose and repair** · Confirm ownership and expected account policy. On your own disposable guest use the second authorized administrator. Check privilege and status before changing the password interactively. Only reset an account intended to support local password login.

```bash
sudo -v
sudo passwd -S root
sudo passwd root
sudo passwd -S root
```

If the normal admin path is unavailable, use the [RHEL installation rescue procedure](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/interactively_installing_rhel_over_the_network/troubleshooting-after-installation) on your authorized offline VM. Snapshot first. Boot matching media, choose Troubleshooting and rescue, unlock your own encrypted storage and allow the installed system to mount read-write. Verify the correct OS and guest name before choosing the installed root. Stop if they differ.

```bash
findmnt -T /mnt/sysroot
cat /mnt/sysroot/etc/hostname
cat /mnt/sysroot/etc/redhat-release
```

From the rescue console, switch the command root to that verified installation. Reset the intended local credential. Schedule filesystem relabeling for the SELinux guest, leave the installed root and use the rescue menu to reboot from disk. Allow time for relabeling and a possible additional restart.

```bash
chroot /mnt/sysroot /bin/bash
passwd root
touch /.autorelabel
exit
```

**Verify and prevent** · Check a fresh local login, `getenforce` and normal admin access. Restore the original lock policy or snapshot. Keep a tested secondary administrator and protect console and boot access. Never collect passwords in logs or enable remote root login for recovery.

## 03 · Writes fail with no space left

**Clue** · A report writer stops even though some directories look small. Blocks may be full, an open deleted log may still occupy space or a quota may apply.

**Diagnose** · Compare the backing mount with reachable names and open deleted files. Scanning a large tree can cause load.

```bash
findmnt -T /var
df -hT /var
sudo du -xhd1 /var
sudo lsof +L1
```

**Repair** · Identify the owning service. Use its supported rotation and reopen procedure for a deleted log. Archive only reviewed, closed files outside the affected mount. If data is required, plan capacity growth using [09-4](labs/09.md#lab-09-4).

**Verify and prevent** · Recheck free blocks and a small application write. Monitor growth rate and retention. Never remove active database files.

## 04 · Free bytes remain but new files fail

**Clue** · Millions of tiny temporary files or a file-count quota can exhaust available inodes.

**Diagnose** · Compare block and inode counts on the same path. Use a bounded first-level inventory before exploring a single large directory.

```bash
df -h /var
df -i /var
sudo du --inodes -x -d 1 /var | sort -n
```

**Repair** · Pause the offending producer with the owner. Review age and examples within its exact spool. Apply its documented expiration process in small batches. Inspect quotas if inode capacity is available.

**Verify and prevent** · Recheck inode headroom, create a new application record and confirm existing records still read correctly. Alert on inode usage separately from bytes.

## 05 · SSH times out or rejects a key

**Clue** · A timeout suggests addressing or filtering. Refusal points to a listener or explicit reject. Permission denied indicates that the connection reached authentication.

**Diagnose** · On node1 determine the destination and route. On node2 use the console to validate syntax, listeners, login records and ownership.

```bash
getent ahostsv4 node2.lab.test
ip route get 192.168.77.12
```

```bash
sudo sshd -t
sudo ss -ltnp
sudo journalctl -u sshd -b -n 25 --no-pager
namei -l /home/student/.ssh/authorized_keys
```

**Repair** · Restore the last correct configuration, test syntax, then reload sshd if running. Repair the student's own key file mode, ownership and expected label as in [10-4](labs/10.md#lab-10-4). Verify any host key change independently.

**Verify and prevent** · Open a second session with the dedicated key and confirm `id -un` before closing the console. Maintain a tested fallback.

## 06 · A unit enters failed state

**Clue** · A service fails after editing a unit. Exit 203/EXEC often points to a path, permission or execution-policy error.

**Diagnose** · Inspect the merged definition, most recent exit and journal around that attempt.

```bash
systemctl cat lab-pulse.service
systemctl show lab-pulse.service -p Result -p ExecMainStatus
sudo journalctl -b -u lab-pulse.service -n 20 --no-pager
sudo systemd-analyze verify /etc/systemd/system/lab-pulse.service
```

**Repair** · Correct the exact executable path and any conflicting override. Verify again. Reload systemd definitions and start the unit as in [07-2](labs/07.md#lab-07-2). Only reset a start limit after correcting the cause.

**Verify and prevent** · Check Result=success, exit 0 and a fresh heartbeat. Verify unit files in review and avoid shell syntax in ExecStart unless a shell is deliberately invoked.

## 07 · A web page returns 403 under enforcing policy

**Clue** · A new document root may carry a generic type. Directory access or Apache authorization can also cause 403.

**Diagnose** · Reproduce locally, inspect traversal and compare actual and expected types with the denied operation.

```bash
curl -i http://localhost/study/
namei -l /srv/labweb/index.html
ls -Zd /srv/labweb /srv/labweb/index.html
matchpathcon -V /srv/labweb/index.html
sudo ausearch -m AVC -ts recent
```

**Repair** · If the verified mapping is correct, apply `sudo restorecon -Rv /srv/labweb`. If missing, install the limited read-only mapping in [11-3](labs/11.md#lab-11-3) first. Preserve Require local.

**Verify and prevent** · Expect the local page, enforcing mode and no new related denials. Record the mapping in deployment configuration.

## 08 · Local HTTP works but clients time out

**Clue** · The active interface may be in a different zone, the rule may be permanent only or the listener may be loopback-only.

**Diagnose** · On node2 compare socket, interface and both rule sets.

```bash
sudo ss -ltnp
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --zone=internal --query-service=http
sudo firewall-cmd --permanent --zone=internal --query-service=http
```

**Repair** · Correct the study interface assignment. Add only the required service to the private zone at runtime. Test from node1, then save the same rule permanently using [11-1](labs/11.md#lab-11-1).

**Verify and prevent** · Check the peer after restart and confirm the unrelated zone remains closed. Document which interface each service may use.

## 09 · An IP works but a name fails

**Clue** · Stale local records, a wrong suffix or unreachable resolvers produce different lookup paths.

**Diagnose** · Compare application lookup for the private name and the DNS answer for a real public name on a connected lab. The private hosts-file alias has no required DNS record.

```bash
getent ahostsv4 node2.lab.test
grep '^hosts:' /etc/nsswitch.conf
nmcli device show | grep -i DNS
cat /etc/resolv.conf
dig +time=2 +tries=1 www.redhat.com
```

**Repair** · Correct a stale entry or configure the approved resolver in the right NetworkManager profile. When a reachable lab DNS server is actually present, set `resolver` to its verified address interactively and add it only to the intended study profile.

```bash
read -r -p 'Approved lab DNS address: ' resolver
sudo nmcli connection modify study +ipv4.dns "$resolver"
sudo nmcli connection up study
```

**Verify and prevent** · Check the saved profile, test a DNS-hosted name and repeat after restart. Remove only the added address with `sudo nmcli connection modify study -ipv4.dns "$resolver"` and reactivate. Do not overwrite generated resolver files.

## 10 · CPU spikes or memory pressure

**Clue** · High load can reflect blocked I/O. Low free RAM can mean page cache. An individual service can reach a cgroup cap.

**Diagnose** · Compare repeated samples, runnable work, swap traffic, resident memory and kernel OOM records. The first vmstat row usually summarizes time since boot.

```bash
vmstat 1 5
free -h
ps -eo pid,user,pcpu,rss,stat,comm --sort=-pcpu | head
ps -eo pid,user,pcpu,rss,stat,comm --sort=-rss | head
sudo journalctl -k -b -g 'Out of memory|Killed process'
```

**Repair** · Identify the workload and its limits. Reduce the incoming queue or concurrency with the owner. End only a verified disposable process as in [06-1](labs/06.md#lab-06-1). Preserve diagnostics before any controlled restart.

**Verify and prevent** · Compare the same interval, backlog, latency and error counts. Set alerts for pressure, OOM events and saturation.

## 11 · A logical volume cannot grow

**Clue** · An extension reports insufficient extents or the application still sees its original capacity.

**Diagnose** · Locate the device actually serving the path, free extents and file system type.

```bash
findmnt -T /srv/labdata
sudo pvs
sudo vgs -o vg_name,vg_free,vg_free_count
sudo lvs -o lv_name,lv_size,devices
df -hT /srv/labdata
```

**Repair** · If the LV already grew, finish only the correct file system step. With no free extents, plan a verified new PV and group expansion with backups. Use the [capacity lab](labs/09.md#lab-09-4) on existing practice data. Never initialize a device merely because it looks idle.

**Verify and prevent** · Compare LV size, mounted capacity and marker contents. Reserve unused extents and monitor each layer.

## 12 · A saved mount is missing

**Clue** · Files may be appearing on the root disk beneath an unused mount directory. A duplicate label, wrong UUID or missing dependency can be responsible.

**Diagnose** · Check for an exact mount, inspect the generated unit and compare the table against known devices.

```bash
findmnt --mountpoint /srv/records
systemctl status srv-records.mount
sudo findmnt --verify --verbose
sudo blkid
```

**Repair** · Stop writes to the uncovered path and preserve misplaced files separately. Correct the unique source and type. Reload the manager, then use `sudo mount /srv/records` to exercise the saved entry.

**Verify and prevent** · Confirm the right source and marker after restart. Make dependent services require their data mounts.

## 13 · A user can see a file but cannot read it

**Clue** · An ancestor may lack search access, a named ACL may be masked or the login may carry stale groups.

**Diagnose** · On the [ACL lab](labs/04.md#lab-04-4), inspect each path component and the effective identity.

```bash
sudo -u nadia id
namei -l /srv/review/note
sudo getfacl /srv/review /srv/review/note
sudo -u nadia cat /srv/review/note
```

**Repair** · Restore only required ancestor traversal and file read access. Review how a mask adjustment affects every named entry. Use a fresh session for group changes.

**Verify and prevent** · Test a read and a denied write as Nadia. Check a newly created child too. Maintain a positive and negative access test for every shared path.

## 14 · DNF cannot install a package

**Clue** · Missing repository metadata, a bad clock, entitlement issues or a mismatched package may be responsible.

**Diagnose** · Check time, enabled IDs, candidate version and the exact repository failure.

```bash
timedatectl
sudo dnf repolist --all
sudo dnf --refresh info tree
rpm -q tree
```

**Repair** · Fix the clock or authorized content source first. For the DVD, confirm it is mounted and each base URL contains repodata as in [05-2](labs/05.md#lab-05-2). Keep TLS and package verification enabled. Inspect transaction changes before confirming.

**Verify and prevent** · Query the installed version and verify files with `rpm -V tree`. Record approved sources and test metadata access before a maintenance window.

## 15 · The job never produces a report

**Clue** · A limited PATH, wrong owner, invalid calendar, absent daemon or failing service can look like a missed schedule.

**Diagnose** · Inspect the student's table and clock, then distinguish timer activation from service success.

```bash
timedatectl
crontab -l
systemctl is-active crond
systemctl list-timers --all lab-pulse.timer
sudo journalctl -u crond -u lab-pulse.service --since '15 minutes ago'
```

**Repair** · Use absolute paths, a writable destination and the intended user. Test the command under that identity. Validate the timer calendar and reload changed units before enabling the timer in [12-2](labs/12.md#lab-12-2).

**Verify and prevent** · Observe two new timestamps without starting the job manually, including one after reboot for recurring jobs. Alert on missing output and unexpected exit codes.
