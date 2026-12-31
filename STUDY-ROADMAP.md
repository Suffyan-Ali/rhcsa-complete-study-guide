# Eight-week practice plan

[Home](README.md) · [Syllabus](SYLLABUS.md) · [Official scope map](EXAM-OBJECTIVES.md) · [Assessment](mock-exams/README.md)

Use this as a suggested pace. If you already manage Linux servers, attempt a lab cold and move forward when you can reproduce its acceptance checks. Keep the missing steps in a short error log.

| Week | Work | Promotion check |
| --- | --- | --- |
| 1 | Build [the guests](SETUP.md) and complete [module 01](docs/01-foundation/README.md). | Explain an inode, a file descriptor and which stream each message used. Restore a clean guest. |
| 2 | Work through [module 02](docs/02-shell/README.md) and [module 03](docs/03-identity/README.md). | Restore an archive, handle a path with spaces and prove exactly which privileges a new login has. |
| 3 | Study [permissions](docs/04-permissions/README.md) and [software](docs/05-software/README.md). | Diagnose a denied read and verify a software source before installing and removing a package. |
| 4 | Practise [live operations](docs/06-operations/README.md) and [startup](docs/07-startup/README.md). | Reproduce a failed unit diagnosis, find an old journal marker and undo a boot change. |
| 5 | Run [storage](docs/08-storage/README.md) and [file systems](docs/09-filesystems/README.md) following the checkpoint order. | Identify the correct device without guessing. Preserve content while growing capacity. Prove new mounts and swap after restart. |
| 6 | Build [the client and server](docs/10-network/README.md) and enforce [access policy](docs/11-security/README.md). | Verify both IP families, an SSH identity, one allowed request and a deliberate denial while enforcing. |
| 7 | Finish [automation and NFS](docs/12-automation/README.md), review the [incident handbook](TROUBLESHOOTING.md) and attempt mocks 01 and 02. | Observe a scheduled output and access an export by its automount key after a clean boot. |
| 8 | Sit mocks 03 through 05 on separate days. Revisit [weak topics](REVISION.md), then repeat your lowest score on fresh guests. | Explain every missed check and complete the final readiness list without copying a solution. |

## A useful 75-minute session

- Spend 10 minutes predicting results. Identify the account, host, existing state and rollback point.
- Spend 30 minutes performing the guided lab. Before changing anything, write down which layer should change.
- Use 20 minutes for both practice tasks without the key. Record the actual output and the difference from your prediction.
- Use 15 minutes to prove persistence or intended expiry, undo the change and explain a likely failure. Give reboots and restores extra time.

## Final readiness

- [ ] I can explain every checked item in the [62-task map](EXAM-OBJECTIVES.md) and reproduce it on an unfamiliar guest.
- [ ] I can find syntax using local manuals and installed documentation without internet access or personal notes.
- [ ] I can identify the correct host, disk, network connection and user before changing state.
- [ ] I can distinguish a failing configuration from a missing dependency and preserve evidence.
- [ ] I can verify positive and negative access as the intended user without weakening protection.
- [ ] I can complete a fresh-boot pass without manually repairing state.
- [ ] I have completed all five original papers and repeated failed tasks from a clean baseline.
- [ ] I have checked my booking, current [EX200 instructions](https://www.redhat.com/en/services/training/ex200-red-hat-certified-system-administrator-rhcsa-exam) and permitted materials.

## In a timed environment

Read all tasks first. Write down host boundaries and dependencies using only permitted facilities. Start independent long-running work early. Validate after each saved change. If a task stalls, preserve partial progress and return later. Leave enough time for the slowest required restart and one recovery pass. Confirm observable results instead of relying on a command's exit status alone.
