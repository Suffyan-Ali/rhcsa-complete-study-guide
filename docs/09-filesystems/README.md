# 09 · File systems and durable mounts

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/09.md) · [Command guide](../../CHEAT-SHEET.md)

Connect file system geometry to mount paths. Verify capacity, identity and automatic mounting after a real reboot.

## Learning objectives and lessons

- [09-1 · Format XFS and ext4](#lesson-09-1) · [Lab](../../labs/09.md#lab-09-1)
- [09-2 · VFAT for interchange](#lesson-09-2) · [Lab](../../labs/09.md#lab-09-2)
- [09-3 · Boot mounts by UUID and label](#lesson-09-3) · [Lab](../../labs/09.md#lab-09-3)
- [09-4 · Online volume and file system growth](#lesson-09-4) · [Lab](../../labs/09.md#lab-09-4)
- [09-5 · Space, inodes and open files](#lesson-09-5) · [Lab](../../labs/09.md#lab-09-5)

## Lesson 09-1

### Format XFS and ext4

**F1** · [Guided lab](../../labs/09.md#lab-09-1) · [Practice pair](../../practice-exercises/tasks.md#pair-09-1)

Formatting builds on-disk allocation structures and a UUID. Mounting attaches that file system to the directory tree. XFS organizes allocation groups and grows online. Ext4 organizes block groups and supports different resize procedures.

**Operator assignment** · Prepare separate data and records volumes on known unused lab devices.

**Expected evidence** · Expect xfs and ext4 on different sources. After unmount the underlying mount directories remain.

**Review point** · Compare source, mount point and type. A directory can exist when its volume is absent.

**Knowledge check** · Why can an existing file appear to vanish after mounting?

<details>
<summary>Check your answer</summary>

The new mount hides the previous directory contents until unmounted.

</details>

## Lesson 09-2

### VFAT for interchange

**F1** · [Guided lab](../../labs/09.md#lab-09-2) · [Practice pair](../../practice-exercises/tasks.md#pair-09-2)

VFAT exchanges data across operating systems. It does not store conventional Unix ownership and access modes per file. Mount options project the desired identity and permissions onto the directory tree.

**Operator assignment** · Prepare a transfer volume readable by one local user and prevent programs from running directly from it.

**Expected evidence** · Expect a file mode of 600 and vfat as the file system. The first partition remains intact.

**Review point** · Inspect mount masks as well as file modes. VFAT ownership is assigned at mount time.

**Knowledge check** · How would you retain Unix metadata on interchange media?

<details>
<summary>Check your answer</summary>

Archive the content on a Unix file system before copying the archive.

</details>

## Lesson 09-3

### Boot mounts by UUID and label

**E5 F1** · [Guided lab](../../labs/09.md#lab-09-3) · [Practice pair](../../practice-exercises/tasks.md#pair-09-3)

The six fstab fields select a source, mount path, type, options, dump flag and check order. Systemd generates mount units from the table. UUIDs survive name changes. Labels are human-readable and must resolve uniquely.

**Operator assignment** · Make data persistent by UUID and records persistent by label. Preserve existing mounts.

**Expected evidence** · Both markers appear on their intended sources after boot. The XFS row uses pass 0 and the ext4 data row uses pass 2.

**Review point** · Activate by target alone so the test actually reads fstab. Recheck the marker after boot.

**Knowledge check** · When is a label risky?

<details>
<summary>Check your answer</summary>

When another attached device or clone has the same label.

</details>

## Lesson 09-4

### Online volume and file system growth

**F4 E6** · [Guided lab](../../labs/09.md#lab-09-4) · [Practice pair](../../practice-exercises/tasks.md#pair-09-4)

LVM can extend a block mapping without changing the file system above it. The second operation expands the allocation structures. XFS grows by mounted path. Ext4 uses the underlying device.

**Operator assignment** · Grow two practice volumes by 256 MiB each while keeping their markers.

**Expected evidence** · Both logical volumes and usable file systems grow, subject to metadata overhead and display rounding.

**Review point** · Compare lvs with df. The block device can be larger while file system geometry stays unchanged.

**Knowledge check** · Why does omitting the plus sign matter?

<details>
<summary>Check your answer</summary>

An absolute target size replaces the intended incremental request.

</details>

## Lesson 09-5

### Space, inodes and open files

**Extension** · [Guided lab](../../labs/09.md#lab-09-5) · [Practice pair](../../practice-exercises/tasks.md#pair-09-5)

A file system can run out of data blocks or inodes. Removing the last pathname of an open file does not release its data until all references close. df queries the file system, while du walks reachable names.

**Operator assignment** · Reproduce a small space-accounting discrepancy without filling the guest.

**Expected evidence** · The open file appears as deleted until descriptor 8 closes. Human-readable df values may round away the small difference.

**Review point** · Check for open deleted files before requesting more disk space.

**Knowledge check** · Can a write fail with free data blocks remaining?

<details>
<summary>Check your answer</summary>

Yes. Exhausted inodes, quotas or a read-only mount can prevent creation.

</details>

## References

- [File systems](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_file_systems/index)
- [Logical volumes](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_managing_logical_volumes/index)
- [Storage devices](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_storage_devices/index)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
