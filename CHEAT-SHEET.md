# Linux command quick reference

[Home](README.md) · [Configuration map](configurations/README.md) · [Lab books](SYLLABUS.md)

These 146 named commands include Bash built-ins and standalone programs. The first column uses syntax patterns. Replace names such as path, device, unit and PID with verified values from the linked labs. Administrator examples omit sudo for compactness. Only perform changes on the isolated guests after reading the full procedure.

## Shell operators

Use double quotes around variable expansions to preserve spaces. Single quotes preserve literal characters. The shell connects standard output to the next command with a pipe. The > operator creates or truncates a destination, >> appends, < supplies input and 2> redirects diagnostics. Redirect output before 2>&1 to combine both streams. Test the previous status with $? immediately. Use && for a success branch and || for a failure branch.

## Shell, files and text

| Syntax | Decision and options |
| --- | --- |
| `bash -n file` | Parse shell syntax without running the program. Runtime permissions still need testing. |
| `type -a name` | Show every resolution, including aliases and functions. |
| `help cd` | Read Bash's own help for a built-in. |
| `man 5 passwd` | Select the format manual rather than the user command in section 1. |
| `info coreutils` | Browse the installed GNU manual by node. |
| `pwd -P` | Print the physical path after resolving symlinks. |
| `cd -- path` | Change this shell's directory. The option terminator protects a leading dash. |
| `printf '%s\n' value` | Print data through a fixed format. A newline ends each record. |
| `read -r name` | Accept one line without treating backslashes as escapes. |
| `test -f path` | Return success for a regular file. Use -d for directories or -r for readability. |
| `cat file` | Copy bytes to standard output for a short file or pipeline. |
| `head -n 5 file` | Preview the first five lines. |
| `tail -n 5 file` | Inspect the newest lines in an append-only report. |
| `grep -nE pattern file` | Show line numbers using extended expressions. Use -F for literal and -c for matching-line count. |
| `sort -u file` | Order lines and suppress equal keys. Set LC_ALL=C for byte order. |
| `uniq -c` | Count adjacent repeats. Sort first for whole-file frequencies. |
| `wc -l file` | Count newline characters, including blank records. |
| `tee -a file` | Copy input to screen and append to a file. Omitting -a truncates. |
| `vi file` | Edit plain text. Use i to insert, Escape then :wq to save or :q! to discard. |
| `ls -lid path` | Show inode and detailed metadata of the path itself. |
| `mkdir -p path` | Create missing ancestors. Existing permissions are unchanged. |
| `touch file` | Create an empty file if absent, otherwise change timestamps. |
| `cp -a source target` | Copy a tree preserving metadata where permitted. Check if the target already exists. |
| `mv source target` | Rename locally or copy and remove across file systems. Check for replacement first. |
| `rm -- file` | Unlink only the reviewed name. Double dash ends option parsing. |
| `rmdir path` | Remove an empty directory and refuse unexpected contents. |
| `ln source alias` | Add another name for the same inode. Use -s for a symbolic path. |
| `readlink -f path` | Resolve a link chain to a canonical path. Without -f read the stored target. |
| `stat -c '%a %U %G' file` | Print numeric mode, owner and group. |
| `install -Dm644 source target` | Copy a file with explicit mode and create missing parent directories. |
| `mktemp -d` | Create an unpredictable private workspace and print its path. |
| `tar -czf out.tgz dir` | Create a gzip archive. Substitute j for bzip2, t for listing, x for extraction, -C for a working directory. |
| `gzip -t archive.gz` | Test the compressed stream without extracting. |
| `bzip2 -t archive.bz2` | Check a bzip2 stream for corruption. |
| `sha256sum -c manifest` | Recompute recorded digests relative to the working directory. Trust the manifest source first. |
| `cmp a b` | Compare bytes. Exit zero means identical. |
| `diff -u a b` | Show contextual line changes. Exit one means a difference. |

## Identity and access

| Syntax | Decision and options |
| --- | --- |
| `id -nG user` | Resolve all group names for an account. Omit the user to inspect the current process. |
| `getent passwd name` | Query configured name services, including nonlocal sources. |
| `who` | Show recorded terminal logins. This is not a complete audit trail. |
| `su - user` | Start a login-style shell as another authorized identity. |
| `sudo -iu user id` | Start a login environment for one permitted command. |
| `sudoedit path` | Edit a privileged file through an authorized temporary copy as the calling user. |
| `visudo -cf file` | Check a proposed sudoers file before installation. Use -c for the complete live policy. |
| `useradd -m -s /bin/bash user` | Create an account and home with an explicit login shell. |
| `usermod -aG group user` | Append one supplementary group while retaining existing groups. |
| `userdel user` | Retire an account. Review leftover numeric ownership before reusing any ID. |
| `passwd -S user` | Inspect password status without exposing a hash. Plain passwd changes it interactively. |
| `chage -M 60 -W 7 user` | Set maximum password lifetime and advance warning in days. Use -l to inspect. |
| `groupadd name` | Create a local group after checking for existing names. |
| `groupmod -n new old` | Rename a group while keeping the GID. Review rules that reference the old name. |
| `gpasswd -d user group` | Remove supplementary membership. Old sessions may retain it. |
| `groupdel name` | Retire a group after checking primary users, files and ACLs. |
| `chown owner:group file` | Assign owner and group on a reviewed object. |
| `chmod 2750 dir` | Set directory group inheritance and owner/group access. 1000 is sticky and 4000 set-user-ID. |
| `umask 027` | Clear group write and all other bits on new ordinary files. Existing objects do not change. |
| `getfacl -p path` | Show access and default ACLs, preserving absolute paths. |
| `setfacl -m u:name:r file` | Add or update a named entry. Inspect the recalculated mask and all effective rights. |
| `namei -l path` | Display modes on each path component to locate missing traversal. |

## Programs, packages and system state

| Syntax | Decision and options |
| --- | --- |
| `uname -r` | Print the running kernel release. Installed updates may differ until reboot. |
| `rpm -qf path` | Find the installed package owning a path. Use -V for metadata verification. |
| `rpmkeys --checksig file.rpm` | Check package signature and digest using trusted keys before installation. |
| `dnf repolist --all` | Show enabled and disabled sources. Use info, install, upgrade and remove for package transactions. |
| `subscription-manager identity` | Inspect local registration privately. Do not publish organization or system IDs. |
| `flatpak remote-info --user remote app` | Inspect a candidate within the current user's remote scope. |
| `podman run --rm image command` | Run an ephemeral container. Add --network=none and --read-only for a restricted demonstration. |
| `ps -eo pid,pcpu,rss,comm` | Select process columns. RSS includes shared resident pages. Use --sort=-rss for descending order. |
| `free -h` | Compare available memory with used and cached memory. |
| `vmstat 1 5` | Collect five samples a second apart. Compare si, so, runnable tasks and CPU wait. |
| `nice -n 5 command` | Adjust initial nice by five for a new process. |
| `renice -n 12 -p PID` | Set the selected normal process's nice value. Verify the observed NI column. |
| `jobs -l` | Inspect the interactive shell's background jobs and PIDs. |
| `kill -TERM PID` | Request graceful termination after verifying the exact process. |
| `wait PID` | Collect exit status for this shell's own child. |
| `tuned-adm active` | Identify the applied performance profile. Use verify to check agreement. |
| `systemctl enable --now unit` | Set startup links and start a unit. Test is-enabled and is-active separately. |
| `systemd-analyze verify file` | Parse unit definitions and dependencies. This does not start them. |
| `systemd-escape --path --suffix=mount path` | Derive the unit name used for an absolute mount path. |
| `journalctl -b -u unit` | Show records for a unit in the current boot. Use -b -1 for the preceding boot. |
| `logger -t tag message` | Send an identifiable test record to local logging. |
| `grubby --info=DEFAULT` | Inspect the saved default boot entry. Compare it with /proc/cmdline after restart. |
| `loginctl list-sessions` | Inspect sessions tracked by the system login manager. |

## Block devices and mounted data

| Syntax | Decision and options |
| --- | --- |
| `lsblk -f` | Associate block devices with signatures, UUIDs and mount points. Check separate serial and size columns. |
| `blkid -s UUID -o value device` | Print a device UUID alone for a saved mount. |
| `wipefs -n device` | Inspect signatures without writing. Never omit the inspection option in these checks. |
| `parted device unit MiB print free` | Show aligned boundaries and gaps. mklabel replaces the entire partition map. |
| `udevadm settle` | Wait for currently queued device events to finish before checking new paths. |
| `pvcreate device` | Initialize an independently verified empty device for LVM. This writes metadata. |
| `pvs -o pv_name,pv_used` | Check allocation per PV before migration or removal. |
| `vgcreate group device` | Create a new extent pool from an unused PV. |
| `vgextend group device` | Add a PV to an existing group. Existing file system sizes are unchanged. |
| `vgs -o vg_name,vg_free` | Check remaining pool space, distinct from free bytes within a mount. |
| `vgreduce group device` | Withdraw an unused PV only after checking it holds zero extents. |
| `pvremove device` | Erase the label of a retired training PV after detaching it from the group. |
| `lvcreate -L 2G -n name group` | Allocate a new named volume by absolute size. Lowercase -l selects extents. |
| `lvs -o lv_name,lv_size,devices` | Match volume size to backing allocation. |
| `lvextend -L +256M device` | Add capacity to an existing LV. Without plus the size is absolute. |
| `lvremove device` | Delete only a confirmed disposable, inactive and unused training LV. |
| `mkfs.xfs -L label device` | Create XFS metadata on a new, unused device only. |
| `mkfs.ext4 -L label device` | Create an ext4 file system on a new, unused device only. |
| `mkfs.fat -F 32 -n label device` | Choose FAT32 and volume name on a disposable partition. |
| `mount -o ro source dir` | Attach a source read-only. With one target argument mount tests the saved table. |
| `umount dir` | Detach an idle mount. Leave its tree first. |
| `findmnt -T path` | Find the backing file system. Use --mountpoint for an exact check and --verify to inspect fstab. |
| `df -hT path` | Show capacity and file system type. Use -i to inspect inodes. |
| `du -xhd1 path` | Estimate allocated space by immediate subdirectory without crossing other file systems. |
| `lsof +L1` | Find open files with link count below one. |
| `xfs_growfs mountpoint` | Grow mounted XFS after enlarging its underlying volume. |
| `resize2fs device` | Grow the ext4 exercise to available device capacity. |
| `mkswap device` | Write a swap signature only to the newly allocated swap LV. |
| `swapon --show` | List live swap. Use the verified single device path to enable it. |
| `swapoff device` | Retire one swap area only if there is adequate memory. |

## Connectivity and policy

| Syntax | Decision and options |
| --- | --- |
| `nmcli connection show --active` | Identify active NetworkManager profiles. Modify the saved profile and activate it for testing. |
| `ip route get address` | Ask which interface and source address a destination will use. |
| `ping -6 -c 2 address` | Limit an IPv6 ICMP test to two attempts. Failure may reflect filtering. |
| `hostnamectl --static` | Display the saved host name independent of DNS. |
| `dig +time=2 +tries=1 name` | Ask DNS directly with bounded retries. Compare with getent. |
| `ss -ltnp` | List TCP listeners numerically with processes when permitted. |
| `ssh user@host command` | Run a remote command after verifying the host key. Use -i to select a key. |
| `sshd -t` | Check server configuration and host keys before reload. |
| `ssh-keygen -lf key.pub` | Read the public fingerprint. Use -t and -f to create a separate key pair. |
| `ssh-copy-id -i key.pub user@host` | Install one public key over an authorized connection. |
| `scp -p file user@host:path` | Copy over SSH and preserve times and modes. Inspect the destination first. |
| `sftp user@host` | Use an interactive transfer session with put, get and bye. |
| `curl -fsS URL` | Fail on HTTP errors while keeping error messages. Add --max-time for a deadline. |
| `firewall-cmd --get-active-zones` | Map live zones to interfaces. Add --permanent to supported rule queries for saved state. |
| `getenforce` | Read the current SELinux decision mode. |
| `sestatus` | Inspect policy status, active mode and configuration. |
| `setenforce 1` | Restore enforcing on an enabled SELinux guest. Verify immediately. |
| `semanage fcontext -l -C` | Inspect local persistent path rules. Port and boolean subcommands manage separate policy objects. |
| `restorecon -nRv path` | Preview recursive label corrections. Omit -n only on the reviewed path to apply them. |
| `matchpathcon -V path` | Compare the existing label with the expected path mapping. |
| `getsebool name` | Read a policy switch before considering a change. |
| `setsebool -P name off` | Persist a reviewed Boolean value. Omitting -P changes only runtime state. |
| `ausearch -m AVC -ts recent` | Find recent access-vector denials in available audit data. |
| `apachectl configtest` | Check HTTP service syntax before a reload. |

## Scheduling and shared storage

| Syntax | Decision and options |
| --- | --- |
| `crontab -l` | Read a user's recurring jobs. A filename argument replaces the whole table. |
| `at now + 2 minutes` | Read a one-time job from standard input using the submitting identity. |
| `atq` | View queued one-off job IDs before completion or removal. |
| `atrm ID` | Cancel only a verified queued job. |
| `date -u -Is` | Print an ISO timestamp in UTC to compare host observations. |
| `timedatectl` | Inspect clock, time zone and synchronization state. |
| `chronyc sources -v` | Inspect selected and candidate time sources. Use tracking for offsets. |
| `exportfs -rav` | Reconcile declared NFS exports verbosely. Validate with -v. |
| `nfsstat -m` | Display live NFS mounts and negotiated options. |
| `automount -m` | Inspect resolved master and subordinate maps before triggering access. |
