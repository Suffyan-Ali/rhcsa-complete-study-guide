# 06 · Processes, memory and logs

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/06.md) · [Command guide](../../CHEAT-SHEET.md)

Identify the process or resource under pressure, make one controlled change and preserve supporting evidence.

## Learning objectives and lessons

- [06-1 · Processes and safe termination](#lesson-06-1) · [Lab](../../labs/06.md#lab-06-1)
- [06-2 · Scheduling priority and job control](#lesson-06-2) · [Lab](../../labs/06.md#lab-06-2)
- [06-3 · TuneD and measurement](#lesson-06-3) · [Lab](../../labs/06.md#lab-06-3)
- [06-4 · Logs and journal fields](#lesson-06-4) · [Lab](../../labs/06.md#lab-06-4)
- [06-5 · Persistent system journal](#lesson-06-5) · [Lab](../../labs/06.md#lab-06-5)

## Lesson 06-1

### Processes and safe termination

**D4** · [Guided lab](../../labs/06.md#lab-06-1) · [Practice pair](../../practice-exercises/tasks.md#pair-06-1)

A parent creates a child and a program image may replace it through exec. Processes move between runnable, sleeping and stopped states. After exit the parent reaps the status. Resident memory counts currently resident pages. Shared pages can appear in several processes.

**Operator assignment** · During a slow response, identify the largest consumers before stopping a known lab job.

**Expected evidence** · The child normally has state S and a signal exit status of 143 in Bash. It should no longer appear in ps.

**Review point** · Match PID, owner and command immediately before signalling. A PID can be recycled.

**Knowledge check** · Why start with TERM?

<details>
<summary>Check your answer</summary>

It gives a cooperative program a chance to close files and finish cleanup.

</details>

## Lesson 06-2

### Scheduling priority and job control

**D5** · [Guided lab](../../labs/06.md#lab-06-2) · [Practice pair](../../practice-exercises/tasks.md#pair-06-2)

Niceness adjusts a normal task’s scheduling weight. A larger nice value generally gives a CPU-bound process less share under contention. Shell job control separately lets a user suspend and resume groups of processes.

**Operator assignment** · Lower the priority of an example maintenance job without changing any production service.

**Expected evidence** · With a normal starting priority, NI becomes 12. A stopped job shows T or Stopped before it resumes.

**Review point** · Read the NI column, not the job number. A numerically higher nice value reduces normal scheduling preference.

**Knowledge check** · Does nice reserve a fixed CPU percentage?

<details>
<summary>Check your answer</summary>

No. It changes relative scheduling preference.

</details>

## Lesson 06-3

### TuneD and measurement

**D6** · [Guided lab](../../labs/06.md#lab-06-3) · [Practice pair](../../practice-exercises/tasks.md#pair-06-3)

TuneD applies a named collection of kernel and device settings. A profile can influence latency, throughput and power draw. Measurements must use comparable workload and hardware.

**Operator assignment** · Evaluate a balanced profile on a guest and preserve the previous policy for rollback.

**Expected evidence** · Expect the selected profile and a verification result. Reboot and check active again. Three idle samples do not establish a performance improvement.

**Review point** · Save the active profile before changing it and compare repeated samples under equivalent load.

**Knowledge check** · How do you compare profiles fairly?

<details>
<summary>Check your answer</summary>

Replay the same work, track tail latency and resource demand, and change only the profile.

</details>

## Lesson 06-4

### Logs and journal fields

**D7** · [Guided lab](../../labs/06.md#lab-06-4) · [Practice pair](../../practice-exercises/tasks.md#pair-06-4)

Journald stores structured events including boot, unit and priority. A syslog service can also route selected events to text files such as /var/log/messages. A timestamp and unit usually narrow the search better than a global string match.

**Operator assignment** · Trace a warning logged by a practice job and compare it with the network service log.

**Expected evidence** · Find report delayed. A quiet sshd can have no recent records. The text log may be absent on a journal-only VM.

**Review point** · Filter by current boot and unit before expanding the time range. A stale error is weak evidence.

**Knowledge check** · Why filter by a unit?

<details>
<summary>Check your answer</summary>

It ties messages to the emitting service instead of an ambiguous text match.

</details>

## Lesson 06-5

### Persistent system journal

**D8** · [Guided lab](../../labs/06.md#lab-06-5) · [Practice pair](../../practice-exercises/tasks.md#pair-06-5)

Volatile journals in /run disappear at restart. Persistent journals under /var/log/journal preserve boot history. A drop-in in /etc overrides vendor defaults without editing packaged files. A space cap bounds retained data.

**Operator assignment** · Preserve a diagnostic marker across an actual reboot and prove it came from the previous boot.

**Expected evidence** · Boot IDs must differ and the previous boot must contain before restart. Merely restarting journald does not prove reboot persistence.

**Review point** · Record the old boot ID and marker together. Seeing the current boot alone does not prove retention.

**Knowledge check** · Why keep a boot ID?

<details>
<summary>Check your answer</summary>

It prevents confusing the same service event from two different boots.

</details>

## References

- [System monitoring and performance](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/monitoring_and_managing_system_status_and_performance/index)
- [Log-based diagnosis](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/risk_reduction_and_recovery_operations/troubleshooting-problems-by-using-log-files)
- [Systemd unit files](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/using_systemd_unit_files_to_customize_and_optimize_your_system/index)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
