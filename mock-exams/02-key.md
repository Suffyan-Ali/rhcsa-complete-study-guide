# Solution 02 · Capacity expansion

[Question paper](02.md) · [Scoring rules](README.md)

One implementation follows. Read each check before typing. Commands marked by host or reboot comments belong in different console sessions. Do not paste whole blocks. Stop on identity or device mismatches. Re-export `GUIDE` after reconnecting if needed.

## Task 1

Inventory disk types, sizes, serials, signatures and current swap. Stop if a training disk is in use.

Both guards must pass. Compare serials independently in the manager and record original swap. A guard alone cannot establish provenance.

```bash
lsblk -o NAME,SIZE,TYPE,SERIAL,FSTYPE,MOUNTPOINTS
swapon --show
bash "$GUIDE/scripts/check-disk.sh" /dev/vdb TRAIN-A
bash "$GUIDE/scripts/check-disk.sh" /dev/vdc TRAIN-B
```

## Task 2

On blank TRAIN-B create GPT with a 1 GiB partition starting at 1 MiB. Leave the rest free.

Expect vdc1 with size 1024 MiB. This is the only new partition table in this exam.

```bash
sudo parted -s /dev/vdc mklabel gpt
sudo parted -s /dev/vdc mkpart exchange 1MiB 1025MiB
sudo udevadm settle
sudo parted /dev/vdc unit MiB print free
```

## Task 3

Create VFAT named HANDOFF on that empty partition. Mount it with execution disabled, inspect it and unmount.

Check vfat and noexec in the live options. Formatting is permitted only on the new empty partition.

```bash
lsblk -f /dev/vdc
sudo mkfs.fat -F 32 -n HANDOFF /dev/vdc1
sudo mkdir /mnt/exchange
sudo mount -o nodev,nosuid,noexec /dev/vdc1 /mnt/exchange
findmnt /mnt/exchange
sudo umount /mnt/exchange
```

## Task 4

Use all of blank TRAIN-A as an LVM PV for vgstudy. Prove available capacity.

Require a fresh guard success before pvcreate. There should be one group member and slightly less than eight GiB available.

```bash
bash "$GUIDE/scripts/check-disk.sh" /dev/vdb TRAIN-A
sudo pvcreate /dev/vdb
sudo vgcreate vgstudy /dev/vdb
sudo pvs
sudo vgs vgstudy
```

## Task 5

Allocate data at 2 GiB and records at 1 GiB. Verify both paths and absence of signatures.

Both volumes belong to TRAIN-A. Stop if wipefs reports an unexpected signature. This inspection uses no write operation.

```bash
sudo lvcreate -L 2G -n data vgstudy
sudo lvcreate -L 1G -n records vgstudy
sudo lvs -o lv_name,lv_size,devices vgstudy
sudo wipefs -n /dev/vgstudy/data /dev/vgstudy/records
```

## Task 6

Format data as XFS labeled LABDATA and records as ext4 labeled LABREC. Prepare matching /srv/labdata and /srv/records.

Expect distinct UUIDs and the assigned types. Never force a format or retry it to solve a mount problem.

```bash
sudo mkfs.xfs -L LABDATA /dev/vgstudy/data
sudo mkfs.ext4 -L LABREC /dev/vgstudy/records
sudo mkdir /srv/labdata /srv/records
sudo blkid /dev/vgstudy/data /dev/vgstudy/records
```

## Task 7

Save data by UUID and records by label. Validate and mount by directory name alone.

Review each proposed row manually. The helper backs up the table. A target-only mount tests the entry. Require both expected types.

```bash
sudo bash "$GUIDE/scripts/add-mount.sh" xfs /dev/vgstudy/data
sudo bash "$GUIDE/scripts/add-mount.sh" ext4 /dev/vgstudy/records
sudo findmnt --verify --verbose
sudo mount /srv/labdata
sudo mount /srv/records
df -hT /srv/labdata /srv/records
```

## Task 8

Write report-one to a marker on each mounted file system. Record both checksums in the student's home.

Require two OK results. Compare with the same saved file after growth and again after reboot.

```bash
echo report-one | sudo tee /srv/labdata/marker /srv/records/marker
sha256sum /srv/labdata/marker /srv/records/marker > ~/capacity.sum
sha256sum -c ~/capacity.sum
```

## Task 9

Expand data by 512 MiB and records by 256 MiB. Both new capacities must be visible to files.

Check headroom first. Expected LV sizes are 2.5 and 1.25 GiB. File system overhead changes displayed capacity.

```bash
sudo vgs vgstudy
sudo lvextend -L +512M /dev/vgstudy/data
sudo xfs_growfs /srv/labdata
sudo lvextend -L +256M /dev/vgstudy/records
sudo resize2fs /dev/vgstudy/records
df -hT /srv/labdata /srv/records
sudo lvs vgstudy
```

## Task 10

Add 512 MiB persistent swap named lab_swap without replacing any original swap.

Confirm the device is newly allocated before mkswap. The new UUID row and the active set must both include the extra swap.

```bash
sudo lvcreate -L 512M -n lab_swap vgstudy
sudo lvs vgstudy
sudo mkswap /dev/vgstudy/lab_swap
sudo bash "$GUIDE/scripts/add-mount.sh" swap /dev/vgstudy/lab_swap
sudo swapon /dev/vgstudy/lab_swap
swapon --show
```

## Task 11

Allocate and return a temporary 128 MiB scratch LV without touching data.

Only remove the newly created, unused scratch LV after confirming its identity. Free capacity must return to its prior value.

```bash
sudo lvcreate -L 128M -n scratch vgstudy
lsblk -f
sudo lvremove /dev/vgstudy/scratch
sudo vgs vgstudy
```

## Task 12

Validate saved entries and restart. Prove the two sources, contents, swap and remaining capacity.

Both hashes must pass without manual mounting. Reconcile the original swap list, additional LV and unused extents before restoring the whole checkpoint.

```bash
sudo findmnt --verify --verbose
sudo systemctl reboot
# Reconnect only after a successful boot.
findmnt /srv/records
findmnt /srv/labdata
sha256sum -c ~/capacity.sum
swapon --show
sudo vgs vgstudy
```

## Reset

Keep only non-sensitive observations outside the lab. Power off and restore the original guest checkpoint, including all training disks and both guests where applicable. Check the baseline before the next attempt.
