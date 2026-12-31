# Independent practice

[Home](../README.md) · [Answer key](solutions.md) · [Lab baseline](../SETUP.md)

Each pair uses its linked lab state. Attempt both before cleanup. Pause before an object is removed or unmounted if a question needs it. Use separate snapshots if one change would affect a second answer. Record your command, the actual result and what it proves.

## 01 · Linux from the prompt to the kernel

### Pair 01-1

[Kernel, memory and isolation](../labs/01.md#lab-01-1) · [Solutions](solutions.md#answers-01-1)

- **P001** · Report the running machine architecture.
- **P002** · Show the mount namespace of your shell.

### Pair 01-2

[Shell syntax and local help](../labs/01.md#lab-01-2) · [Solutions](solutions.md#answers-01-2)

- **P003** · Show Bash help for the directory change built-in.
- **P004** · Identify the binary selected for the ls command.

### Pair 01-3

[Paths, editing and file operations](../labs/01.md#lab-01-3) · [Solutions](solutions.md#answers-01-3)

- **P005** · Create a nested directory in a single command.
- **P006** · Write a value including a space to a new file.

### Pair 01-4

[Inodes, directories and links](../labs/01.md#lab-01-4) · [Solutions](solutions.md#answers-01-4)

- **P007** · Make a relative link to the remaining data.
- **P008** · Print the hard-link count on the remaining file.

### Pair 01-5

[Descriptors and pipelines](../labs/01.md#lab-01-5) · [Solutions](solutions.md#answers-01-5)

- **P009** · Capture both streams of a failed listing in one log.
- **P010** · Count the unique names without printing the names.

## 02 · Text, archives and Bash automation

### Pair 02-1

[Regular expressions for operations](../labs/02.md#lab-02-1) · [Solutions](solutions.md#answers-02-1)

- **P011** · Count records beginning with ERROR.
- **P012** · Return the line that ends in 13.

### Pair 02-2

[Portable archives and compression](../labs/02.md#lab-02-2) · [Solutions](solutions.md#answers-02-2)

- **P013** · Test gzip integrity without extracting.
- **P014** · Print detailed names and modes from the bzip2 archive.

### Pair 02-3

[Parameters and safe branching](../labs/02.md#lab-02-3) · [Solutions](solutions.md#answers-02-3)

- **P015** · Demonstrate the absent-path status.
- **P016** · Test whether a directory counts as a regular file.

### Pair 02-4

[Record loops and command output](../labs/02.md#lab-02-4) · [Solutions](solutions.md#answers-02-4)

- **P017** · Show the count for log2 alone.
- **P018** · Read only the first complete inventory record.

### Pair 02-5

[Backups that can be restored](../labs/02.md#lab-02-5) · [Solutions](solutions.md#answers-02-5)

- **P019** · Inspect the restored mode without reading the contents.
- **P020** · Show only the differing settings.

## 03 · Accounts, groups and delegation

### Pair 03-1

[Create, change and retire an identity](../labs/03.md#lab-03-1) · [Solutions](solutions.md#answers-03-1)

- **P021** · Before retirement, show only the UID.
- **P022** · Before retirement, set a known shell that refuses interactive login.

### Pair 03-2

[Primary and supplementary groups](../labs/03.md#lab-03-2) · [Solutions](solutions.md#answers-03-2)

- **P023** · Before renaming, list all of Nadia’s group names.
- **P024** · After removal, confirm no group resolves by the new name.

### Pair 03-3

[Password policy and lifecycle](../labs/03.md#lab-03-3) · [Solutions](solutions.md#answers-03-3)

- **P025** · Extend the warning period to ten days.
- **P026** · Display the human-readable expiration policy.

### Pair 03-4

[Limited administrative delegation](../labs/03.md#lab-03-4) · [Solutions](solutions.md#answers-03-4)

- **P027** · Check the mode of the installed rule.
- **P028** · List the delegated privileges from Nadia’s own session.

### Pair 03-5

[Sessions, login shells and environment](../labs/03.md#lab-03-5) · [Solutions](solutions.md#answers-03-5)

- **P029** · Show active users from the admin console.
- **P030** · Run one identity check as Nadia without opening a shell.

## 04 · File access and shared directories

### Pair 04-1

[Mode bits and ownership](../labs/04.md#lab-04-1) · [Solutions](solutions.md#answers-04-1)

- **P031** · Give the owner exclusive read and write access.
- **P032** · List the directory itself rather than its contents.

### Pair 04-2

[Default permissions and umask](../labs/04.md#lab-04-2) · [Solutions](solutions.md#answers-04-2)

- **P033** · Create a group-writable regular file under mask 002.
- **P034** · Create a directory only its owner can access.

### Pair 04-3

[Set-ID and sticky directories](../labs/04.md#lab-04-3) · [Solutions](solutions.md#answers-04-3)

- **P035** · Show sticky mode on the temporary directory.
- **P036** · Remove the sticky bit while retaining group inheritance.

### Pair 04-4

[Named ACLs and inheritance](../labs/04.md#lab-04-4) · [Solutions](solutions.md#answers-04-4)

- **P037** · Remove only Nadia’s named access on the note.
- **P038** · Remove future inheritance from the directory.

### Pair 04-5

[Diagnose an inaccessible path](../labs/04.md#lab-04-5) · [Solutions](solutions.md#answers-04-5)

- **P039** · Verify the test account can traverse the repaired directory.
- **P040** · Display the mount policy for the file.

## 05 · Software sources and applications

### Pair 05-1

[RPM inventory and DNF transactions](../labs/05.md#lab-05-1) · [Solutions](solutions.md#answers-05-1)

- **P041** · List files installed by tree before removal.
- **P042** · Inspect the latest package transaction.

### Pair 05-2

[A signed RPM source](../labs/05.md#lab-05-2) · [Solutions](solutions.md#answers-05-2)

- **P043** · List even disabled repository entries.
- **P044** · Check the RPM signing key supplied by the release.

### Pair 05-3

[CDN, remote and local updates](../labs/05.md#lab-05-3) · [Solutions](solutions.md#answers-05-3)

- **P045** · Show whether tar has an available update.
- **P046** · Query a local RPM before installation.

### Pair 05-4

[Flatpak applications and remotes](../labs/05.md#lab-05-4) · [Solutions](solutions.md#answers-05-4)

- **P047** · List only the installed applications for this user.
- **P048** · Show the exact configured remote locations.

### Pair 05-5

[Rootless container boundaries](../labs/05.md#lab-05-5) · [Solutions](solutions.md#answers-05-5)

- **P049** · List remaining containers including stopped ones.
- **P050** · Show storage consumption for the current user.

## 06 · Processes, memory and logs

### Pair 06-1

[Processes and safe termination](../labs/06.md#lab-06-1) · [Solutions](solutions.md#answers-06-1)

- **P051** · Report the top five resident memory consumers without a header.
- **P052** · Show the current shell’s parent PID.

### Pair 06-2

[Scheduling priority and job control](../labs/06.md#lab-06-2) · [Solutions](solutions.md#answers-06-2)

- **P053** · Print only the current worker’s nice value.
- **P054** · While the job exists, show active shell jobs and PIDs.

### Pair 06-3

[TuneD and measurement](../labs/06.md#lab-06-3) · [Solutions](solutions.md#answers-06-3)

- **P055** · Check whether the daemon will start on reboot.
- **P056** · Show the last five messages for this daemon.

### Pair 06-4

[Logs and journal fields](../labs/06.md#lab-06-4) · [Solutions](solutions.md#answers-06-4)

- **P057** · Print the most recent tagged record as JSON.
- **P058** · List recorded boot IDs.

### Pair 06-5

[Persistent system journal](../labs/06.md#lab-06-5) · [Solutions](solutions.md#answers-06-5)

- **P059** · Limit the previous boot view to errors or worse.
- **P060** · Verify the integrity of stored journal segments.

## 07 · Services, boot and recovery

### Pair 07-1

[Network service lifecycle](../labs/07.md#lab-07-1) · [Solutions](solutions.md#answers-07-1)

- **P061** · Print the unit and its overrides.
- **P062** · Inspect the last exit status recorded for the main process.

### Pair 07-2

[Unit files and dependencies](../labs/07.md#lab-07-2) · [Solutions](solutions.md#answers-07-2)

- **P063** · Check the loaded unit path.
- **P064** · Show just the job’s last journal message body.

### Pair 07-3

[Boot sequence, power and targets](../labs/07.md#lab-07-3) · [Solutions](solutions.md#answers-07-3)

- **P065** · Show what default.target resolves to.
- **P066** · Inspect the target dependency tree.

### Pair 07-4

[A reversible kernel argument](../labs/07.md#lab-07-4) · [Solutions](solutions.md#answers-07-4)

- **P067** · List kernel entries and their arguments.
- **P068** · Print the running kernel release.

### Pair 07-5

[Boot interruption and owner recovery](../labs/07.md#lab-07-5) · [Solutions](solutions.md#answers-07-5)

- **P069** · List failed units after returning to normal operation.
- **P070** · Check the previous boot’s highest priority messages.

## 08 · GPT, LVM and swap

### Pair 08-1

[Create and remove GPT partitions](../labs/08.md#lab-08-1) · [Solutions](solutions.md#answers-08-1)

- **P071** · Print unused extents after removing the sample.
- **P072** · Identify the current partition table type.

### Pair 08-2

[Physical volumes and volume groups](../labs/08.md#lab-08-2) · [Solutions](solutions.md#answers-08-2)

- **P073** · Display free physical extents.
- **P074** · Show only the remaining physical volume.

### Pair 08-3

[Allocate and retire logical volumes](../labs/08.md#lab-08-3) · [Solutions](solutions.md#answers-08-3)

- **P075** · Show remaining capacity in MiB.
- **P076** · Display the allocation mapping of data.

### Pair 08-4

[Persistent swap without replacing data](../labs/08.md#lab-08-4) · [Solutions](solutions.md#answers-08-4)

- **P077** · Show swap UUIDs and capacities.
- **P078** · Validate the table without mounting everything.

### Pair 08-5

[Add a partition to a used disk](../labs/08.md#lab-08-5) · [Solutions](solutions.md#answers-08-5)

- **P079** · Display exact boundaries in sectors.
- **P080** · Confirm the original mount source.

## 09 · File systems and durable mounts

### Pair 09-1

[Format XFS and ext4](../labs/09.md#lab-09-1) · [Solutions](solutions.md#answers-09-1)

- **P081** · Read the XFS label directly from the device.
- **P082** · Read the ext4 UUID only.

### Pair 09-2

[VFAT for interchange](../labs/09.md#lab-09-2) · [Solutions](solutions.md#answers-09-2)

- **P083** · Before unmount, show the projected directory mode.
- **P084** · Check the partition’s label after unmount.

### Pair 09-3

[Boot mounts by UUID and label](../labs/09.md#lab-09-3) · [Solutions](solutions.md#answers-09-3)

- **P085** · Find the unit name for the data mount.
- **P086** · Locate the records volume by label.

### Pair 09-4

[Online volume and file system growth](../labs/09.md#lab-09-4) · [Solutions](solutions.md#answers-09-4)

- **P087** · Show the mounted XFS geometry.
- **P088** · Show the ext4 block count.

### Pair 09-5

[Space, inodes and open files](../labs/09.md#lab-09-5) · [Solutions](solutions.md#answers-09-5)

- **P089** · Show the current path’s backing mount.
- **P090** · List usage without crossing to another file system.

## 10 · Addressing, resolution and SSH

### Pair 10-1

[Persistent dual-stack profiles](../labs/10.md#lab-10-1) · [Solutions](solutions.md#answers-10-1)

- **P091** · Display the saved IPv6 address.
- **P092** · Show active profiles and interfaces only.

### Pair 10-2

[Hostname and resolver decisions](../labs/10.md#lab-10-2) · [Solutions](solutions.md#answers-10-2)

- **P093** · Resolve the peer’s short alias.
- **P094** · Show the saved search suffix.

### Pair 10-3

[SSH server and remote shell](../labs/10.md#lab-10-3) · [Solutions](solutions.md#answers-10-3)

- **P095** · Show this host’s saved public key record.
- **P096** · Print the remote kernel release.

### Pair 10-4

[SSH key authentication](../labs/10.md#lab-10-4) · [Solutions](solutions.md#answers-10-4)

- **P097** · Display the public key fingerprint.
- **P098** · View the effective destination hostname without connecting.

### Pair 10-5

[Authenticated file transfer](../labs/10.md#lab-10-5) · [Solutions](solutions.md#answers-10-5)

- **P099** · Inspect the received mode remotely.
- **P100** · Open an interactive transfer session and leave with bye.

## 11 · Firewall and SELinux decisions

### Pair 11-1

[Runtime and permanent firewall rules](../labs/11.md#lab-11-1) · [Solutions](solutions.md#answers-11-1)

- **P101** · Inspect the TCP ports represented by the http service.
- **P102** · Show the zone saved in the connection profile.

### Pair 11-2

[Enforcement and contexts](../labs/11.md#lab-11-2) · [Solutions](solutions.md#answers-11-2)

- **P103** · Inspect the shell security context.
- **P104** · Inspect the expected context for the default web directory.

### Pair 11-3

[Durable file labels](../labs/11.md#lab-11-3) · [Solutions](solutions.md#answers-11-3)

- **P105** · Show customized file mappings.
- **P106** · List the current label of the index file.

### Pair 11-4

[Authorize a nonstandard listener](../labs/11.md#lab-11-4) · [Solutions](solutions.md#answers-11-4)

- **P107** · Show local TCP port policy overrides.
- **P108** · Inspect just the HTTP trial listener.

### Pair 11-5

[SELinux Boolean decisions](../labs/11.md#lab-11-5) · [Solutions](solutions.md#answers-11-5)

- **P109** · List locally customized Boolean settings.
- **P110** · Verify global enforcement is unchanged.

## 12 · Scheduling, time and network storage

### Pair 12-1

[Recurring and one-off jobs](../labs/12.md#lab-12-1) · [Solutions](solutions.md#answers-12-1)

- **P111** · Show the service state for the one-time scheduler.
- **P112** · Show the last three cron daemon messages.

### Pair 12-2

[Calendar timers](../labs/12.md#lab-12-2) · [Solutions](solutions.md#answers-12-2)

- **P113** · Show the last trigger timestamp.
- **P114** · Display both effective unit definitions.

### Pair 12-3

[Network time with chrony](../labs/12.md#lab-12-3) · [Solutions](solutions.md#answers-12-3)

- **P115** · Show numeric addresses rather than reverse DNS names.
- **P116** · Print UTC time in an unambiguous format.

### Pair 12-4

[NFS client and server](../labs/12.md#lab-12-4) · [Solutions](solutions.md#answers-12-4)

- **P117** · While mounted, print NFS mount options.
- **P118** · On the server, verify a TCP listener on the NFS port.

### Pair 12-5

[On-demand mounts with autofs](../labs/12.md#lab-12-5) · [Solutions](solutions.md#answers-12-5)

- **P119** · Verify boot enablement.
- **P120** · Check live NFS mounts without opening a key.
