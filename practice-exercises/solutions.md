# Practice solutions

[Task bank](tasks.md) · [Home](../README.md)

These are example commands. Keep the same account, working directory and host as the linked lab. Expected failures are evidence when the question asks about a negative case. Restore the lab snapshot when finished.

## 01 · Linux from the prompt to the kernel

### Answers 01-1

[Tasks](tasks.md#pair-01-1) · [State and cleanup](../labs/01.md#lab-01-1)

**P001** · Report the running machine architecture.

```bash
uname -m
```

**P002** · Show the mount namespace of your shell.

```bash
readlink /proc/$$/ns/mnt
```

### Answers 01-2

[Tasks](tasks.md#pair-01-2) · [State and cleanup](../labs/01.md#lab-01-2)

**P003** · Show Bash help for the directory change built-in.

```bash
help cd
```

**P004** · Identify the binary selected for the ls command.

```bash
type -P ls
```

### Answers 01-3

[Tasks](tasks.md#pair-01-3) · [State and cleanup](../labs/01.md#lab-01-3)

**P005** · Create a nested directory in a single command.

```bash
mkdir -p edits/draft
```

**P006** · Write a value including a space to a new file.

```bash
printf '%s\n' 'owner=on call' > note
```

### Answers 01-4

[Tasks](tasks.md#pair-01-4) · [State and cleanup](../labs/01.md#lab-01-4)

**P007** · Make a relative link to the remaining data.

```bash
ln -s retained live
```

**P008** · Print the hard-link count on the remaining file.

```bash
stat -c %h retained
```

### Answers 01-5

[Tasks](tasks.md#pair-01-5) · [State and cleanup](../labs/01.md#lab-01-5)

**P009** · Capture both streams of a failed listing in one log.

```bash
ls missing > combined 2>&1
```

**P010** · Count the unique names without printing the names.

```bash
sort -u names | wc -l
```

## 02 · Text, archives and Bash automation

### Answers 02-1

[Tasks](tasks.md#pair-02-1) · [State and cleanup](../labs/02.md#lab-02-1)

**P011** · Count records beginning with ERROR.

```bash
grep -c '^ERROR' events
```

**P012** · Return the line that ends in 13.

```bash
grep '13$' events
```

### Answers 02-2

[Tasks](tasks.md#pair-02-2) · [State and cleanup](../labs/02.md#lab-02-2)

**P013** · Test gzip integrity without extracting.

```bash
gzip -t plan.tgz
```

**P014** · Print detailed names and modes from the bzip2 archive.

```bash
tar -tjvf plan.tbz
```

### Answers 02-3

[Tasks](tasks.md#pair-02-3) · [State and cleanup](../labs/02.md#lab-02-3)

**P015** · Demonstrate the absent-path status.

```bash
bash gate.sh absent || echo "$?"
```

**P016** · Test whether a directory counts as a regular file.

```bash
bash gate.sh . || echo "$?"
```

### Answers 02-4

[Tasks](tasks.md#pair-02-4) · [State and cleanup](../labs/02.md#lab-02-4)

**P017** · Show the count for log2 alone.

```bash
bash lines.sh log2
```

**P018** · Read only the first complete inventory record.

```bash
IFS= read -r first < inventory && printf '%s\n' "$first"
```

### Answers 02-5

[Tasks](tasks.md#pair-02-5) · [State and cleanup](../labs/02.md#lab-02-5)

**P019** · Inspect the restored mode without reading the contents.

```bash
stat -c %a restore/site
```

**P020** · Show only the differing settings.

```bash
diff -u restore/site config/site
```

## 03 · Accounts, groups and delegation

### Answers 03-1

[Tasks](tasks.md#pair-03-1) · [State and cleanup](../labs/03.md#lab-03-1)

**P021** · Before retirement, show only the UID.

```bash
id -u nadia
```

**P022** · Before retirement, set a known shell that refuses interactive login.

```bash
sudo usermod -s /sbin/nologin nadia
```

### Answers 03-2

[Tasks](tasks.md#pair-03-2) · [State and cleanup](../labs/03.md#lab-03-2)

**P023** · Before renaming, list all of Nadia’s group names.

```bash
id -nG nadia
```

**P024** · After removal, confirm no group resolves by the new name.

```bash
getent group reviewers || echo absent
```

### Answers 03-3

[Tasks](tasks.md#pair-03-3) · [State and cleanup](../labs/03.md#lab-03-3)

**P025** · Extend the warning period to ten days.

```bash
sudo chage -W 10 nadia
```

**P026** · Display the human-readable expiration policy.

```bash
sudo chage -l nadia
```

### Answers 03-4

[Tasks](tasks.md#pair-03-4) · [State and cleanup](../labs/03.md#lab-03-4)

**P027** · Check the mode of the installed rule.

```bash
sudo stat -c %a /etc/sudoers.d/lab-support
```

**P028** · List the delegated privileges from Nadia’s own session.

```bash
sudo -l
```

### Answers 03-5

[Tasks](tasks.md#pair-03-5) · [State and cleanup](../labs/03.md#lab-03-5)

**P029** · Show active users from the admin console.

```bash
who
```

**P030** · Run one identity check as Nadia without opening a shell.

```bash
sudo -u nadia id -un
```

## 04 · File access and shared directories

### Answers 04-1

[Tasks](tasks.md#pair-04-1) · [State and cleanup](../labs/04.md#lab-04-1)

**P031** · Give the owner exclusive read and write access.

```bash
chmod 600 inventory/list
```

**P032** · List the directory itself rather than its contents.

```bash
ls -ld inventory
```

### Answers 04-2

[Tasks](tasks.md#pair-04-2) · [State and cleanup](../labs/04.md#lab-04-2)

**P033** · Create a group-writable regular file under mask 002.

```bash
(umask 002 && touch shared)
```

**P034** · Create a directory only its owner can access.

```bash
(umask 077 && mkdir restricted && stat -c %a restricted)
```

### Answers 04-3

[Tasks](tasks.md#pair-04-3) · [State and cleanup](../labs/04.md#lab-04-3)

**P035** · Show sticky mode on the temporary directory.

```bash
stat -c %a /tmp
```

**P036** · Remove the sticky bit while retaining group inheritance.

```bash
sudo chmod -t /srv/handover
```

### Answers 04-4

[Tasks](tasks.md#pair-04-4) · [State and cleanup](../labs/04.md#lab-04-4)

**P037** · Remove only Nadia’s named access on the note.

```bash
sudo setfacl -x u:nadia /srv/review/note
```

**P038** · Remove future inheritance from the directory.

```bash
sudo setfacl -k /srv/review
```

### Answers 04-5

[Tasks](tasks.md#pair-04-5) · [State and cleanup](../labs/04.md#lab-04-5)

**P039** · Verify the test account can traverse the repaired directory.

```bash
sudo -u nadia test -x /srv/checkpath && echo traversable
```

**P040** · Display the mount policy for the file.

```bash
findmnt -T /srv/checkpath/value
```

## 05 · Software sources and applications

### Answers 05-1

[Tasks](tasks.md#pair-05-1) · [State and cleanup](../labs/05.md#lab-05-1)

**P041** · List files installed by tree before removal.

```bash
rpm -ql tree
```

**P042** · Inspect the latest package transaction.

```bash
sudo dnf history info last
```

### Answers 05-2

[Tasks](tasks.md#pair-05-2) · [State and cleanup](../labs/05.md#lab-05-2)

**P043** · List even disabled repository entries.

```bash
dnf repolist --all
```

**P044** · Check the RPM signing key supplied by the release.

```bash
ls -l /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
```

### Answers 05-3

[Tasks](tasks.md#pair-05-3) · [State and cleanup](../labs/05.md#lab-05-3)

**P045** · Show whether tar has an available update.

```bash
dnf check-update tar
```

**P046** · Query a local RPM before installation.

```bash
rpm -qp ./rpms/*.rpm
```

### Answers 05-4

[Tasks](tasks.md#pair-05-4) · [State and cleanup](../labs/05.md#lab-05-4)

**P047** · List only the installed applications for this user.

```bash
flatpak list --user --app
```

**P048** · Show the exact configured remote locations.

```bash
flatpak remotes --user --show-details
```

### Answers 05-5

[Tasks](tasks.md#pair-05-5) · [State and cleanup](../labs/05.md#lab-05-5)

**P049** · List remaining containers including stopped ones.

```bash
podman ps -a
```

**P050** · Show storage consumption for the current user.

```bash
podman system df
```

## 06 · Processes, memory and logs

### Answers 06-1

[Tasks](tasks.md#pair-06-1) · [State and cleanup](../labs/06.md#lab-06-1)

**P051** · Report the top five resident memory consumers without a header.

```bash
ps -eo pid,rss,comm --no-headers --sort=-rss | head -5
```

**P052** · Show the current shell’s parent PID.

```bash
ps -p "$$" -o ppid=
```

### Answers 06-2

[Tasks](tasks.md#pair-06-2) · [State and cleanup](../labs/06.md#lab-06-2)

**P053** · Print only the current worker’s nice value.

```bash
ps -p "$child" -o ni=
```

**P054** · While the job exists, show active shell jobs and PIDs.

```bash
jobs -l
```

### Answers 06-3

[Tasks](tasks.md#pair-06-3) · [State and cleanup](../labs/06.md#lab-06-3)

**P055** · Check whether the daemon will start on reboot.

```bash
systemctl is-enabled tuned
```

**P056** · Show the last five messages for this daemon.

```bash
sudo journalctl -u tuned -n 5 --no-pager
```

### Answers 06-4

[Tasks](tasks.md#pair-06-4) · [State and cleanup](../labs/06.md#lab-06-4)

**P057** · Print the most recent tagged record as JSON.

```bash
sudo journalctl -t lab-check -n 1 -o json --no-pager
```

**P058** · List recorded boot IDs.

```bash
sudo journalctl --list-boots
```

### Answers 06-5

[Tasks](tasks.md#pair-06-5) · [State and cleanup](../labs/06.md#lab-06-5)

**P059** · Limit the previous boot view to errors or worse.

```bash
sudo journalctl -b -1 -p err --no-pager
```

**P060** · Verify the integrity of stored journal segments.

```bash
sudo journalctl --verify
```

## 07 · Services, boot and recovery

### Answers 07-1

[Tasks](tasks.md#pair-07-1) · [State and cleanup](../labs/07.md#lab-07-1)

**P061** · Print the unit and its overrides.

```bash
systemctl cat sshd
```

**P062** · Inspect the last exit status recorded for the main process.

```bash
systemctl show sshd -p ExecMainStatus
```

### Answers 07-2

[Tasks](tasks.md#pair-07-2) · [State and cleanup](../labs/07.md#lab-07-2)

**P063** · Check the loaded unit path.

```bash
systemctl show lab-pulse.service -p FragmentPath
```

**P064** · Show just the job’s last journal message body.

```bash
sudo journalctl -u lab-pulse.service -n 1 -o cat --no-pager
```

### Answers 07-3

[Tasks](tasks.md#pair-07-3) · [State and cleanup](../labs/07.md#lab-07-3)

**P065** · Show what default.target resolves to.

```bash
readlink -f /etc/systemd/system/default.target
```

**P066** · Inspect the target dependency tree.

```bash
systemctl list-dependencies multi-user.target
```

### Answers 07-4

[Tasks](tasks.md#pair-07-4) · [State and cleanup](../labs/07.md#lab-07-4)

**P067** · List kernel entries and their arguments.

```bash
sudo grubby --info=ALL
```

**P068** · Print the running kernel release.

```bash
uname -r
```

### Answers 07-5

[Tasks](tasks.md#pair-07-5) · [State and cleanup](../labs/07.md#lab-07-5)

**P069** · List failed units after returning to normal operation.

```bash
systemctl --failed
```

**P070** · Check the previous boot’s highest priority messages.

```bash
sudo journalctl -b -1 -p crit --no-pager
```

## 08 · GPT, LVM and swap

### Answers 08-1

[Tasks](tasks.md#pair-08-1) · [State and cleanup](../labs/08.md#lab-08-1)

**P071** · Print unused extents after removing the sample.

```bash
sudo parted /dev/vdb unit MiB print free
```

**P072** · Identify the current partition table type.

```bash
lsblk -dn -o PTTYPE /dev/vdb
```

### Answers 08-2

[Tasks](tasks.md#pair-08-2) · [State and cleanup](../labs/08.md#lab-08-2)

**P073** · Display free physical extents.

```bash
sudo vgs -o vg_name,vg_free_count
```

**P074** · Show only the remaining physical volume.

```bash
sudo pvs /dev/vdb
```

### Answers 08-3

[Tasks](tasks.md#pair-08-3) · [State and cleanup](../labs/08.md#lab-08-3)

**P075** · Show remaining capacity in MiB.

```bash
sudo vgs --units m -o vg_name,vg_free
```

**P076** · Display the allocation mapping of data.

```bash
sudo lvdisplay -m /dev/vgstudy/data
```

### Answers 08-4

[Tasks](tasks.md#pair-08-4) · [State and cleanup](../labs/08.md#lab-08-4)

**P077** · Show swap UUIDs and capacities.

```bash
swapon --show=NAME,UUID,SIZE
```

**P078** · Validate the table without mounting everything.

```bash
sudo findmnt --verify --verbose
```

### Answers 08-5

[Tasks](tasks.md#pair-08-5) · [State and cleanup](../labs/08.md#lab-08-5)

**P079** · Display exact boundaries in sectors.

```bash
sudo parted /dev/vdc unit s print
```

**P080** · Confirm the original mount source.

```bash
findmnt -no SOURCE /mnt/keep
```

## 09 · File systems and durable mounts

### Answers 09-1

[Tasks](tasks.md#pair-09-1) · [State and cleanup](../labs/09.md#lab-09-1)

**P081** · Read the XFS label directly from the device.

```bash
sudo blkid -s LABEL /dev/vgstudy/data
```

**P082** · Read the ext4 UUID only.

```bash
sudo blkid -s UUID -o value /dev/vgstudy/records
```

### Answers 09-2

[Tasks](tasks.md#pair-09-2) · [State and cleanup](../labs/09.md#lab-09-2)

**P083** · Before unmount, show the projected directory mode.

```bash
stat -c %a /mnt/xfer
```

**P084** · Check the partition’s label after unmount.

```bash
sudo blkid -s LABEL /dev/vdc2
```

### Answers 09-3

[Tasks](tasks.md#pair-09-3) · [State and cleanup](../labs/09.md#lab-09-3)

**P085** · Find the unit name for the data mount.

```bash
systemd-escape --path --suffix=mount /srv/labdata
```

**P086** · Locate the records volume by label.

```bash
sudo blkid -L LABREC
```

### Answers 09-4

[Tasks](tasks.md#pair-09-4) · [State and cleanup](../labs/09.md#lab-09-4)

**P087** · Show the mounted XFS geometry.

```bash
sudo xfs_info /srv/labdata
```

**P088** · Show the ext4 block count.

```bash
sudo tune2fs -l /dev/vgstudy/records | grep '^Block count'
```

### Answers 09-5

[Tasks](tasks.md#pair-09-5) · [State and cleanup](../labs/09.md#lab-09-5)

**P089** · Show the current path’s backing mount.

```bash
findmnt -T .
```

**P090** · List usage without crossing to another file system.

```bash
du -xhd1 .
```

## 10 · Addressing, resolution and SSH

### Answers 10-1

[Tasks](tasks.md#pair-10-1) · [State and cleanup](../labs/10.md#lab-10-1)

**P091** · Display the saved IPv6 address.

```bash
nmcli -g ipv6.addresses connection show study
```

**P092** · Show active profiles and interfaces only.

```bash
nmcli -f NAME,DEVICE connection show --active
```

### Answers 10-2

[Tasks](tasks.md#pair-10-2) · [State and cleanup](../labs/10.md#lab-10-2)

**P093** · Resolve the peer’s short alias.

```bash
getent hosts node2
```

**P094** · Show the saved search suffix.

```bash
nmcli -g ipv4.dns-search connection show study
```

### Answers 10-3

[Tasks](tasks.md#pair-10-3) · [State and cleanup](../labs/10.md#lab-10-3)

**P095** · Show this host’s saved public key record.

```bash
ssh-keygen -F node2.lab.test
```

**P096** · Print the remote kernel release.

```bash
ssh student@node2.lab.test uname -r
```

### Answers 10-4

[Tasks](tasks.md#pair-10-4) · [State and cleanup](../labs/10.md#lab-10-4)

**P097** · Display the public key fingerprint.

```bash
ssh-keygen -lf ~/.ssh/study_ed25519.pub
```

**P098** · View the effective destination hostname without connecting.

```bash
ssh -G node2.lab.test | grep '^hostname '
```

### Answers 10-5

[Tasks](tasks.md#pair-10-5) · [State and cleanup](../labs/10.md#lab-10-5)

**P099** · Inspect the received mode remotely.

```bash
ssh student@node2.lab.test 'stat -c %a study-handoff'
```

**P100** · Open an interactive transfer session and leave with bye.

```bash
sftp student@node2.lab.test
```

## 11 · Firewall and SELinux decisions

### Answers 11-1

[Tasks](tasks.md#pair-11-1) · [State and cleanup](../labs/11.md#lab-11-1)

**P101** · Inspect the TCP ports represented by the http service.

```bash
sudo firewall-cmd --info-service=http
```

**P102** · Show the zone saved in the connection profile.

```bash
nmcli -g connection.zone connection show study
```

### Answers 11-2

[Tasks](tasks.md#pair-11-2) · [State and cleanup](../labs/11.md#lab-11-2)

**P103** · Inspect the shell security context.

```bash
id -Z
```

**P104** · Inspect the expected context for the default web directory.

```bash
matchpathcon /var/www/html
```

### Answers 11-3

[Tasks](tasks.md#pair-11-3) · [State and cleanup](../labs/11.md#lab-11-3)

**P105** · Show customized file mappings.

```bash
sudo semanage fcontext -l -C
```

**P106** · List the current label of the index file.

```bash
ls -Z /srv/labweb/index.html
```

### Answers 11-4

[Tasks](tasks.md#pair-11-4) · [State and cleanup](../labs/11.md#lab-11-4)

**P107** · Show local TCP port policy overrides.

```bash
sudo semanage port -l -C
```

**P108** · Inspect just the HTTP trial listener.

```bash
sudo ss -ltn 'sport = :8189'
```

### Answers 11-5

[Tasks](tasks.md#pair-11-5) · [State and cleanup](../labs/11.md#lab-11-5)

**P109** · List locally customized Boolean settings.

```bash
sudo semanage boolean -l -C
```

**P110** · Verify global enforcement is unchanged.

```bash
getenforce
```

## 12 · Scheduling, time and network storage

### Answers 12-1

[Tasks](tasks.md#pair-12-1) · [State and cleanup](../labs/12.md#lab-12-1)

**P111** · Show the service state for the one-time scheduler.

```bash
systemctl is-active atd
```

**P112** · Show the last three cron daemon messages.

```bash
sudo journalctl -u crond -n 3 --no-pager
```

### Answers 12-2

[Tasks](tasks.md#pair-12-2) · [State and cleanup](../labs/12.md#lab-12-2)

**P113** · Show the last trigger timestamp.

```bash
systemctl show lab-pulse.timer -p LastTriggerUSec
```

**P114** · Display both effective unit definitions.

```bash
systemctl cat lab-pulse.timer lab-pulse.service
```

### Answers 12-3

[Tasks](tasks.md#pair-12-3) · [State and cleanup](../labs/12.md#lab-12-3)

**P115** · Show numeric addresses rather than reverse DNS names.

```bash
chronyc -n sources
```

**P116** · Print UTC time in an unambiguous format.

```bash
date -u -Is
```

### Answers 12-4

[Tasks](tasks.md#pair-12-4) · [State and cleanup](../labs/12.md#lab-12-4)

**P117** · While mounted, print NFS mount options.

```bash
nfsstat -m
```

**P118** · On the server, verify a TCP listener on the NFS port.

```bash
sudo ss -ltn 'sport = :2049'
```

### Answers 12-5

[Tasks](tasks.md#pair-12-5) · [State and cleanup](../labs/12.md#lab-12-5)

**P119** · Verify boot enablement.

```bash
systemctl is-enabled autofs
```

**P120** · Check live NFS mounts without opening a key.

```bash
findmnt -t nfs,nfs4
```
