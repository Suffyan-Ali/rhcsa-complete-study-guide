# Five practical examinations

[Home](../README.md) · [Setup](../SETUP.md) · [Objective checklist](../EXAM-OBJECTIVES.md) · [Revision](../REVISION.md)

These are original training scenarios built from public objectives. Timing and scores are practice choices. Each test has twelve dependent tasks, a defined environment, verification and a separate worked key. Configuration samples in this repository are training fixtures. For a harder run, inspect their intended behavior first and recreate them from memory.

| Exam | Assignment | Key |
| --- | --- | --- |
| 01 | [Operations handover](01.md) | [Worked solution](01-key.md) |
| 02 | [Capacity expansion](02.md) | [Worked solution](02-key.md) |
| 03 | [Private application rollout](03.md) | [Worked solution](03-key.md) |
| 04 | [Workstation maintenance](04.md) | [Worked solution](04-key.md) |
| 05 | [Shared evidence and recovery](05.md) | [Worked solution](05-key.md) |

## Rules and scoring

1. Reserve 10 minutes to read the tasks, check console access, note baselines and identify dependencies. Start with the VM details on the paper. Student has sudo, a new working directory, the GUIDE variable and the installed tools in SETUP.
2. Spend about 120 minutes on implementation. Take notes on any uncertain item and return after completing independent work. Finish one-off jobs before reboot. Never put credentials or full system inventories in a shared answer sheet.
3. Allow 30 minutes for restarts and verification. Reserve 20 minutes for evidence and review. Exclude setup downloads and image restoration from the practice clock.
4. For each task award two points for the correct state, one for a narrow and safe change, one for evidence and one for persistence or the specified temporary lifecycle. Zero the outcome if it is on the wrong machine. Maximum 60. A different implementation earns the same score if it meets the checks.
5. Stop the attempt on unsafe disk selection, exposure of a secret, disabling a protection to bypass a failure or losing the management path. Restore and explain the cause before trying again. Aim for at least 54 out of 60 twice without hints or unsafe actions. That target is a personal practice threshold.

## Evidence record

| Task | Host and change | Before | Observed result | After restart or expiry | Score |
| --- | --- | --- | --- | --- | --- |
| Example | node2, enable sshd | inactive | active and reachable | New login succeeded | 5/5 |

Use this example only as a format. Record your own observations. When a task blocks a later one, diagnose the earlier dependency instead of awarding speculative credit.
