# 08 · GPT, LVM and swap

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/08.md) · [Command guide](../../CHEAT-SHEET.md)

Turn deliberately empty virtual disks into independently managed volumes. Protect existing data when adding capacity.

## Learning objectives and lessons

- [08-1 · Create and remove GPT partitions](#lesson-08-1) · [Lab](../../labs/08.md#lab-08-1)
- [08-2 · Physical volumes and volume groups](#lesson-08-2) · [Lab](../../labs/08.md#lab-08-2)
- [08-3 · Allocate and retire logical volumes](#lesson-08-3) · [Lab](../../labs/08.md#lab-08-3)
- [08-4 · Persistent swap without replacing data](#lesson-08-4) · [Lab](../../labs/08.md#lab-08-4)
- [08-5 · Add a partition to a used disk](#lesson-08-5) · [Lab](../../labs/08.md#lab-08-5)

## Lesson 08-1

### Create and remove GPT partitions

**E1** · [Guided lab](../../labs/08.md#lab-08-1) · [Practice pair](../../practice-exercises/tasks.md#pair-08-1)

GPT records partition boundaries and types. A partition is a range of blocks, not a formatted file system. The kernel discovers new partitions through a partition table reread. Creating a disk label replaces the previous partition map.

**Operator assignment** · Provision and retire a small practice partition on a disposable disk. Never apply the label command to a disk with any prior data.

**Expected evidence** · Expect a 1024 MiB partition before removal, then only the disk. The GPT label remains.

**Review point** · Measure free space and record exact boundaries. A missing partition is not proof of a blank disk.

**Knowledge check** · Why is mklabel unsafe on an existing disk?

<details>
<summary>Check your answer</summary>

It replaces partition metadata even when data blocks are still present.

</details>

## Lesson 08-2

### Physical volumes and volume groups

**E2 E3** · [Guided lab](../../labs/08.md#lab-08-2) · [Practice pair](../../practice-exercises/tasks.md#pair-08-2)

An LVM physical volume labels a block device for allocation. A volume group combines physical extents into one pool. Logical volumes consume extents. Free space inside a file system does not imply unallocated extents in the group.

**Operator assignment** · Build a two-disk group, then return the unused second device without losing the group.

**Expected evidence** · The remaining group has one PV and zero LVs. Use that state for the next lab.

**Review point** · Read per-PV allocations before vgreduce. Group free space alone cannot establish which disk is empty.

**Knowledge check** · What does vgextend change?

<details>
<summary>Check your answer</summary>

The available pool of extents, without automatically enlarging any file system.

</details>

## Lesson 08-3

### Allocate and retire logical volumes

**E4 E6** · [Guided lab](../../labs/08.md#lab-08-3) · [Practice pair](../../practice-exercises/tasks.md#pair-08-3)

A logical volume maps its own logical extents to physical extents through device mapper. A path under /dev/group/name exposes the resulting virtual device. Allocation and formatting are separate operations.

**Operator assignment** · Reserve a permanent data device and prove an unused temporary reservation can be returned safely.

**Expected evidence** · Only data remains and 256 MiB of unallocated space returns to the group.

**Review point** · Check that trial is unused. Confirm free extents increased after retirement.

**Knowledge check** · Why leave free extents?

<details>
<summary>Check your answer</summary>

They support later growth and temporary migrations.

</details>

## Lesson 08-4

### Persistent swap without replacing data

**E6 E5** · [Guided lab](../../labs/08.md#lab-08-4) · [Practice pair](../../practice-exercises/tasks.md#pair-08-4)

Swap gives the kernel an additional backing place for eligible memory pages. A swap signature identifies the device. Live activation changes the running kernel. A unique /etc/fstab entry requests activation at boot.

**Operator assignment** · Add a small swap LV while preserving every existing swap device and data volume.

**Expected evidence** · The additional device contributes roughly 512 MiB and prior swap remains. Verify by device identity even if a mapper alias is displayed.

**Review point** · Match the swap UUID before and after reboot. An older swap device can hide a failed new one.

**Knowledge check** · What is missing if swap disappears after restart?

<details>
<summary>Check your answer</summary>

A valid persistent activation entry, an available backing device or a successful startup unit.

</details>

## Lesson 08-5

### Add a partition to a used disk

**E1 E6** · [Guided lab](../../labs/08.md#lab-08-5) · [Practice pair](../../practice-exercises/tasks.md#pair-08-5)

An existing GPT can contain unused ranges alongside a live file system. Adding a partition safely depends on proving the range is free and preserving the earlier start and end sectors. A backup is necessary even for an additive edit.

**Operator assignment** · Create a disposable existing volume and a sentinel, then add a second partition without recreating the label.

**Expected evidence** · The original sentinel returns OK and vdc2 appears with no file system. Reserve vdc2 for 09.2.

**Review point** · Keep the first partition’s start, end and checksum. The new entry must leave all three intact.

**Knowledge check** · Why avoid a second mklabel?

<details>
<summary>Check your answer</summary>

It destroys the map needed to discover the first partition.

</details>

## References

- [Storage devices](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_storage_devices/index)
- [Logical volumes](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_managing_logical_volumes/index)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
