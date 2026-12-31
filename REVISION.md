# Final review by topic

[Home](README.md) · [Command guide](CHEAT-SHEET.md) · [Mock exams](mock-exams/README.md)

Cover the right side of the table. Explain how you would prove the state, then compare with the check.

## 01 · Linux from the prompt to the kernel

| Topic | What to verify |
| --- | --- |
| [Kernel, memory and isolation](docs/01-foundation/README.md#lesson-01-1) | Read MemAvailable before quoting a shortage. Measure again during the incident. |
| [Shell syntax and local help](docs/01-foundation/README.md#lesson-01-2) | Compare type -a with the path in the manual. A built-in can win over a binary. |
| [Paths, editing and file operations](docs/01-foundation/README.md#lesson-01-3) | Check both names after a move. An empty destination folder changes how mv interprets the target. |
| [Inodes, directories and links](docs/01-foundation/README.md#lesson-01-4) | Compare inode and device together. Different file systems can reuse the same inode number. |
| [Descriptors and pipelines](docs/01-foundation/README.md#lesson-01-5) | Count error records in a separate file. A successful final filter can conceal a failed producer. |

## 02 · Text, archives and Bash automation

| Topic | What to verify |
| --- | --- |
| [Regular expressions for operations](docs/02-shell/README.md#lesson-02-1) | Test the pattern on a near miss such as INFO ERROR. A match somewhere in a line is weaker than an anchored match. |
| [Portable archives and compression](docs/02-shell/README.md#lesson-02-2) | List the archive before extraction. Verify where the first entry will land. |
| [Parameters and safe branching](docs/02-shell/README.md#lesson-02-3) | Test missing, unreadable and space-containing arguments. Save the exit code before running another command. |
| [Record loops and command output](docs/02-shell/README.md#lesson-02-4) | Count newline characters deliberately. A final unterminated record changes the result of wc -l. |
| [Backups that can be restored](docs/02-shell/README.md#lesson-02-5) | Restore into an empty directory and compare content, ownership and access rules separately. |

## 03 · Accounts, groups and delegation

| Topic | What to verify |
| --- | --- |
| [Create, change and retire an identity](docs/03-identity/README.md#lesson-03-1) | Check the UID and home before retirement. Files left behind keep their numeric owner. |
| [Primary and supplementary groups](docs/03-identity/README.md#lesson-03-2) | Inspect a fresh login after a membership change. Omitting -a with -G can replace other memberships. |
| [Password policy and lifecycle](docs/03-identity/README.md#lesson-03-3) | Distinguish password age, account expiration and a locked password. Test the intended login path. |
| [Limited administrative delegation](docs/03-identity/README.md#lesson-03-4) | Check both allowed and unlisted commands using sudo -l. Keep a known-good admin session open. |
| [Sessions, login shells and environment](docs/03-identity/README.md#lesson-03-5) | Compare the effective ID and HOME before trusting the visible prompt. |

## 04 · File access and shared directories

| Topic | What to verify |
| --- | --- |
| [Mode bits and ownership](docs/04-permissions/README.md#lesson-04-1) | Start with traverse permission on every ancestor. Write access to a directory affects deletion. |
| [Default permissions and umask](docs/04-permissions/README.md#lesson-04-2) | Calculate the bit intersection with the complement of the mask. Re-test with a newly created file. |
| [Set-ID and sticky directories](docs/04-permissions/README.md#lesson-04-3) | Check the group of a new child. Sticky protects directory entries, not file contents. |
| [Named ACLs and inheritance](docs/04-permissions/README.md#lesson-04-4) | Read the effective ACL mask and retest through the named account. Default entries affect future children. |
| [Diagnose an inaccessible path](docs/04-permissions/README.md#lesson-04-5) | Prove a denied write as well as an allowed read. Avoid fixing file access with world-write modes. |

## 05 · Software sources and applications

| Topic | What to verify |
| --- | --- |
| [RPM inventory and DNF transactions](docs/05-software/README.md#lesson-05-1) | Use rpm -qf for path ownership and rpm -V for differences. A configuration difference can be intentional. |
| [A signed RPM source](docs/05-software/README.md#lesson-05-2) | Check repomd.xml at each base URL. Keep signature checks on during diagnosis. |
| [CDN, remote and local updates](docs/05-software/README.md#lesson-05-3) | Read the proposed version and repository before accepting. A fully updated system can correctly do nothing. |
| [Flatpak applications and remotes](docs/05-software/README.md#lesson-05-4) | Keep --user consistent for remote, install, query and removal. Check the application ID, not its display name. |
| [Rootless container boundaries](docs/05-software/README.md#lesson-05-5) | Record the image digest before comparing results. A moving label can select a different image later. |

## 06 · Processes, memory and logs

| Topic | What to verify |
| --- | --- |
| [Processes and safe termination](docs/06-operations/README.md#lesson-06-1) | Match PID, owner and command immediately before signalling. A PID can be recycled. |
| [Scheduling priority and job control](docs/06-operations/README.md#lesson-06-2) | Read the NI column, not the job number. A numerically higher nice value reduces normal scheduling preference. |
| [TuneD and measurement](docs/06-operations/README.md#lesson-06-3) | Save the active profile before changing it and compare repeated samples under equivalent load. |
| [Logs and journal fields](docs/06-operations/README.md#lesson-06-4) | Filter by current boot and unit before expanding the time range. A stale error is weak evidence. |
| [Persistent system journal](docs/06-operations/README.md#lesson-06-5) | Record the old boot ID and marker together. Seeing the current boot alone does not prove retention. |

## 07 · Services, boot and recovery

| Topic | What to verify |
| --- | --- |
| [Network service lifecycle](docs/07-startup/README.md#lesson-07-1) | Independently prove enabled, active, listening and reachable. Each answers a different question. |
| [Unit files and dependencies](docs/07-startup/README.md#lesson-07-2) | For a oneshot, inspect the last exit status and timestamp. A static service can be timer-driven. |
| [Boot sequence, power and targets](docs/07-startup/README.md#lesson-07-3) | Read the default after a one-boot override. An active dependency may not be the selected target. |
| [A reversible kernel argument](docs/07-startup/README.md#lesson-07-4) | Compare the saved entry, the selected kernel and /proc/cmdline on the same boot. |
| [Boot interruption and owner recovery](docs/07-startup/README.md#lesson-07-5) | Separate a failed mount from lost credentials. Verify restoration from a second local session. |

## 08 · GPT, LVM and swap

| Topic | What to verify |
| --- | --- |
| [Create and remove GPT partitions](docs/08-storage/README.md#lesson-08-1) | Measure free space and record exact boundaries. A missing partition is not proof of a blank disk. |
| [Physical volumes and volume groups](docs/08-storage/README.md#lesson-08-2) | Read per-PV allocations before vgreduce. Group free space alone cannot establish which disk is empty. |
| [Allocate and retire logical volumes](docs/08-storage/README.md#lesson-08-3) | Check that trial is unused. Confirm free extents increased after retirement. |
| [Persistent swap without replacing data](docs/08-storage/README.md#lesson-08-4) | Match the swap UUID before and after reboot. An older swap device can hide a failed new one. |
| [Add a partition to a used disk](docs/08-storage/README.md#lesson-08-5) | Keep the first partition’s start, end and checksum. The new entry must leave all three intact. |

## 09 · File systems and durable mounts

| Topic | What to verify |
| --- | --- |
| [Format XFS and ext4](docs/09-filesystems/README.md#lesson-09-1) | Compare source, mount point and type. A directory can exist when its volume is absent. |
| [VFAT for interchange](docs/09-filesystems/README.md#lesson-09-2) | Inspect mount masks as well as file modes. VFAT ownership is assigned at mount time. |
| [Boot mounts by UUID and label](docs/09-filesystems/README.md#lesson-09-3) | Activate by target alone so the test actually reads fstab. Recheck the marker after boot. |
| [Online volume and file system growth](docs/09-filesystems/README.md#lesson-09-4) | Compare lvs with df. The block device can be larger while file system geometry stays unchanged. |
| [Space, inodes and open files](docs/09-filesystems/README.md#lesson-09-5) | Check for open deleted files before requesting more disk space. |

## 10 · Addressing, resolution and SSH

| Topic | What to verify |
| --- | --- |
| [Persistent dual-stack profiles](docs/10-network/README.md#lesson-10-1) | Check both address families and verify the default route still uses the management link. |
| [Hostname and resolver decisions](docs/10-network/README.md#lesson-10-2) | Test an application lookup separately from a direct DNS query. |
| [SSH server and remote shell](docs/10-network/README.md#lesson-10-3) | Verify the remote fingerprint independently. A working TCP connection alone cannot identify the server. |
| [SSH key authentication](docs/10-network/README.md#lesson-10-4) | Disallow password fallback in the test. A local passphrase prompt is expected for a protected key. |
| [Authenticated file transfer](docs/10-network/README.md#lesson-10-5) | Compare a digest at each end. A successful transfer can still deliver the wrong file. |

## 11 · Firewall and SELinux decisions

| Topic | What to verify |
| --- | --- |
| [Runtime and permanent firewall rules](docs/11-security/README.md#lesson-11-1) | Test from the peer through the intended interface. A localhost response says little about the inbound rule. |
| [Enforcement and contexts](docs/11-security/README.md#lesson-11-2) | Verify Enforcing at the end even if the temporary test fails. |
| [Durable file labels](docs/11-security/README.md#lesson-11-3) | Check the policy mapping and the current inode label separately. Moving a file can preserve its old label. |
| [Authorize a nonstandard listener](docs/11-security/README.md#lesson-11-4) | Confirm a listener on the exact socket. Adding a port type does not start a process. |
| [SELinux Boolean decisions](docs/11-security/README.md#lesson-11-5) | Read the Boolean’s scope before applying -P. Verify the stored outcome after a restart. |

## 12 · Scheduling, time and network storage

| Topic | What to verify |
| --- | --- |
| [Recurring and one-off jobs](docs/12-automation/README.md#lesson-12-1) | Compare the scheduler’s user and environment with the interactive shell. Use absolute program paths. |
| [Calendar timers](docs/12-automation/README.md#lesson-12-2) | Check both the next trigger and the last service result. A trigger can fire while the service fails. |
| [Network time with chrony](docs/12-automation/README.md#lesson-12-3) | Look for a selected source and a recent reference time. Active alone does not establish synchronization. |
| [NFS client and server](docs/12-automation/README.md#lesson-12-4) | Check export scope on the server and mount options on the client. Confirm a read-only request stays read-only. |
| [On-demand mounts with autofs](docs/12-automation/README.md#lesson-12-5) | Access the specific key before checking the child mount. A parent autofs mount alone is insufficient. |
