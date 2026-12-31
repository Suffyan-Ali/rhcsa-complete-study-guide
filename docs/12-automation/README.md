# 12 · Scheduling, time and network storage

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/12.md) · [Command guide](../../CHEAT-SHEET.md)

Run work at predictable times and access a remote share on demand. Check time, ordering and dependencies across two hosts.

## Learning objectives and lessons

- [12-1 · Recurring and one-off jobs](#lesson-12-1) · [Lab](../../labs/12.md#lab-12-1)
- [12-2 · Calendar timers](#lesson-12-2) · [Lab](../../labs/12.md#lab-12-2)
- [12-3 · Network time with chrony](#lesson-12-3) · [Lab](../../labs/12.md#lab-12-3)
- [12-4 · NFS client and server](#lesson-12-4) · [Lab](../../labs/12.md#lab-12-4)
- [12-5 · On-demand mounts with autofs](#lesson-12-5) · [Lab](../../labs/12.md#lab-12-5)

## Lesson 12-1

### Recurring and one-off jobs

**G1** · [Guided lab](../../labs/12.md#lab-12-1) · [Practice pair](../../practice-exercises/tasks.md#pair-12-1)

Cron checks calendar fields in the system time zone. User crontabs have five time fields and a command. System-wide files add a user field. At queues a one-time command for execution by atd. Both run without a normal interactive shell.

**Operator assignment** · Deliver a timestamp every minute and a second timestamp once. Use an empty training account so no real schedule is affected.

**Expected evidence** · Expect recurring timestamps, one at timestamp and no remaining entry for that completed job.

**Review point** · Compare the scheduler’s user and environment with the interactive shell. Use absolute program paths.

**Knowledge check** · Which scheduler suits one future execution?

<details>
<summary>Check your answer</summary>

At queues one job, unlike a recurring crontab entry.

</details>

## Lesson 12-2

### Calendar timers

**G1 G2** · [Guided lab](../../labs/12.md#lab-12-2) · [Practice pair](../../practice-exercises/tasks.md#pair-12-2)

A .timer activates a matching service. OnCalendar expresses wall-clock time and Persistent can trigger a missed calendar activation after downtime. A service that is already active is not started a second time by the same timer.

**Operator assignment** · Replace an opaque scheduled shell command with a visible unit, next-run timestamp and journal evidence.

**Expected evidence** · The timer is waiting with a next time. After a trigger the journal contains the lab marker. After reboot confirm the timer is enabled and triggers again.

**Review point** · Check both the next trigger and the last service result. A trigger can fire while the service fails.

**Knowledge check** · Does Persistent replay every missed minute?

<details>
<summary>Check your answer</summary>

It can trigger one catch-up activation for a missed calendar schedule.

</details>

## Lesson 12-3

### Network time with chrony

**G4** · [Guided lab](../../labs/12.md#lab-12-3) · [Practice pair](../../practice-exercises/tasks.md#pair-12-3)

Chronyd samples sources, selects usable time references and adjusts the local clock. A time zone changes the display of time. It cannot repair a drifting clock. Accurate timestamps matter for TLS validation and incident timelines.

**Operator assignment** · Configure a lab time client and prove that it has selected a source. Use the approved training pool only where external NTP is permitted.

**Expected evidence** · An asterisk marks the selected source. Expect normal leap status after synchronization. A running daemon alone is insufficient.

**Review point** · Look for a selected source and a recent reference time. Active alone does not establish synchronization.

**Knowledge check** · Why can logs appear out of order across hosts?

<details>
<summary>Check your answer</summary>

Clock drift or different displayed time zones can obscure the event sequence.

</details>

## Lesson 12-4

### NFS client and server

**F2** · [Guided lab](../../labs/12.md#lab-12-4) · [Practice pair](../../practice-exercises/tasks.md#pair-12-4)

NFS exposes a server-side directory through the client’s file tree. NFSv4 generally uses TCP 2049. Export restrictions, firewall scope and file permissions all matter. Traditional AUTH_SYS relies on trusted identities and network boundaries.

**Operator assignment** · Publish a read-only example to node1 only. Keep the data synthetic and restrict the network to the two guests.

**Expected evidence** · The file prints manual. Reboot the server and repeat the manual mount. The client mount is intentionally temporary.

**Review point** · Check export scope on the server and mount options on the client. Confirm a read-only request stays read-only.

**Knowledge check** · What protects the export if a client omits its ro option?

<details>
<summary>Check your answer</summary>

The server enforces the read-only export rule.

</details>

## Lesson 12-5

### On-demand mounts with autofs

**F3 F2** · [Guided lab](../../labs/12.md#lab-12-5) · [Practice pair](../../practice-exercises/tasks.md#pair-12-5)

Autofs maps a requested path to a file system. The master map selects a base directory and the indirect map supplies a key. Lookup triggers a mount. Idle mounts can expire if no process holds them busy.

**Operator assignment** · Provide the manual under /shares/manual without requiring a permanent network mount at every startup.

**Expected evidence** · The first read returns manual and the child mount reports NFS. Leave the directory idle for longer than 60 seconds. After reboot read the path again without a manual mount.

**Review point** · Access the specific key before checking the child mount. A parent autofs mount alone is insufficient.

**Knowledge check** · Why check the exact child path?

<details>
<summary>Check your answer</summary>

Listing the parent may not trigger an indirect key unless browsing is enabled.

</details>

## References

- [systemd.timer manual](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- [Crontab syntax](https://man7.org/linux/man-pages/man5/crontab.5.html)
- [Chrony](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_time_synchronization/using-chrony)
- [On-demand NFS](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_file_systems/mounting-file-systems-on-demand)
- [NFS exports](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_using_network_file_services/deploying-an-nfs-server)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
