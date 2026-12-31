# 07 · Services, boot and recovery

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/07.md) · [Command guide](../../CHEAT-SHEET.md)

Trace a service from GRUB to its first request. Practise persistent targets, one-boot overrides and authorized console recovery.

## Learning objectives and lessons

- [07-1 · Network service lifecycle](#lesson-07-1) · [Lab](../../labs/07.md#lab-07-1)
- [07-2 · Unit files and dependencies](#lesson-07-2) · [Lab](../../labs/07.md#lab-07-2)
- [07-3 · Boot sequence, power and targets](#lesson-07-3) · [Lab](../../labs/07.md#lab-07-3)
- [07-4 · A reversible kernel argument](#lesson-07-4) · [Lab](../../labs/07.md#lab-07-4)
- [07-5 · Boot interruption and owner recovery](#lesson-07-5) · [Lab](../../labs/07.md#lab-07-5)

## Lesson 07-1

### Network service lifecycle

**D9 G2 H3** · [Guided lab](../../labs/07.md#lab-07-1) · [Practice pair](../../practice-exercises/tasks.md#pair-07-1)

Systemd runs as PID 1 and manages units through dependency and ordering relationships. Starting a service changes current state. Enabling it creates links for future activation. A running process does not establish end-to-end reachability.

**Operator assignment** · Configure remote administration and verify that it survives a reboot. Work at the VM console, never through the connection being stopped.

**Expected evidence** · Expect enabled and active plus the configured listener. Verify an actual client login in the SSH lab.

**Review point** · Independently prove enabled, active, listening and reachable. Each answers a different question.

**Knowledge check** · Does enabled guarantee active?

<details>
<summary>Check your answer</summary>

A failed or stopped service can remain enabled.

</details>

## Lesson 07-2

### Unit files and dependencies

**G2** · [Guided lab](../../labs/07.md#lab-07-2) · [Practice pair](../../practice-exercises/tasks.md#pair-07-2)

A service describes an action. Wants pulls another unit into a transaction, while After controls ordering when both participate. A oneshot unit can complete successfully and return to inactive. Its exit status and result are better evidence than a running PID.

**Operator assignment** · Install a low-privilege health marker using a local service definition.

**Expected evidence** · Look for Result=success, ExecMainStatus=0 and the marker text. A successful oneshot may already be inactive.

**Review point** · For a oneshot, inspect the last exit status and timestamp. A static service can be timer-driven.

**Knowledge check** · Does daemon-reload restart an application?

<details>
<summary>Check your answer</summary>

No. It reloads manager definitions. Restart the relevant service separately when required.

</details>

## Lesson 07-3

### Boot sequence, power and targets

**D1 D2 G3** · [Guided lab](../../labs/07.md#lab-07-3) · [Practice pair](../../practice-exercises/tasks.md#pair-07-3)

Firmware starts the boot loader. GRUB loads the kernel and initramfs. Early user space discovers the root device and switches to the installed root. Systemd then activates the units needed for the chosen target.

**Operator assignment** · Boot a maintenance guest without a desktop, first for a single boot and then as a persistent choice.

**Expected evidence** · The one-time selection leaves the default unchanged. After the persistent change the default is multi-user.target.

**Review point** · Read the default after a one-boot override. An active dependency may not be the selected target.

**Knowledge check** · How does isolate differ from set-default?

<details>
<summary>Check your answer</summary>

Isolate changes the active unit set now. Set-default selects future boots.

</details>

## Lesson 07-4

### A reversible kernel argument

**G6** · [Guided lab](../../labs/07.md#lab-07-4) · [Practice pair](../../practice-exercises/tasks.md#pair-07-4)

Kernel options belong to boot entries. On a standard installed RHEL guest grubby edits boot entry settings. The running /proc/cmdline describes the current boot, which can differ from saved settings until restart.

**Operator assignment** · Prove a harmless option reaches the next kernel and then remove it. Never edit generated EFI loader files by hand.

**Expected evidence** · The marker is present in the running command line for that kernel. Compare uname -r with the recorded path.

**Review point** · Compare the saved entry, the selected kernel and /proc/cmdline on the same boot.

**Knowledge check** · Why limit this experiment to one kernel?

<details>
<summary>Check your answer</summary>

An unchanged entry provides a fallback.

</details>

## Lesson 07-5

### Boot interruption and owner recovery

**D3** · [Guided lab](../../labs/07.md#lab-07-5) · [Practice pair](../../practice-exercises/tasks.md#pair-07-5)

A boot problem can occur before root discovery, during a mandatory mount or after systemd starts services. Rescue mode starts a reduced set of units. Emergency mode supplies fewer services and may leave the root filesystem read-only. Console access is a security boundary.

**Operator assignment** · Practise interrupting a boot and recovering from a forgotten local root password using the authorized training administrator. Confirm disk encryption recovery material before the exercise.

**Expected evidence** · The rescue selection is temporary. Confirm a fresh local console login after restart, keeping the working admin path open until verified.

**Review point** · Separate a failed mount from lost credentials. Verify restoration from a second local session.

**Knowledge check** · Why avoid a permanent emergency target?

<details>
<summary>Check your answer</summary>

It can leave the machine without its usual services or remote management after every restart.

</details>

## References

- [Systemd unit files](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/using_systemd_unit_files_to_customize_and_optimize_your_system/index)
- [Kernel administration](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_monitoring_and_updating_the_kernel/index)
- [Kernel command line](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_monitoring_and_updating_the_kernel/configuring-kernel-command-line-parameters)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
