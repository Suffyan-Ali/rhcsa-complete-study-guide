# Course syllabus

[Home](README.md) · [Scope checklist](EXAM-OBJECTIVES.md) · [Plan](STUDY-ROADMAP.md)

Each numbered lesson has one matching practical. Letter codes refer to the objective checklist. **Extension** marks a topic outside the enumerated requirements. The practical training also includes incident drills and five integrated assessments.

## 01 · [Linux from the prompt to the kernel](docs/01-foundation/README.md)

Follow a shell command across user space, the kernel and the file system. Learn to predict the result before pressing Enter.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 01-1 | [Kernel, memory and isolation](docs/01-foundation/README.md#lesson-01-1) | Extension | [Run](labs/01.md#lab-01-1) |
| 01-2 | [Shell syntax and local help](docs/01-foundation/README.md#lesson-01-2) | A1 A11 | [Run](labs/01.md#lab-01-2) |
| 01-3 | [Paths, editing and file operations](docs/01-foundation/README.md#lesson-01-3) | A7 A8 | [Run](labs/01.md#lab-01-3) |
| 01-4 | [Inodes, directories and links](docs/01-foundation/README.md#lesson-01-4) | A9 | [Run](labs/01.md#lab-01-4) |
| 01-5 | [Descriptors and pipelines](docs/01-foundation/README.md#lesson-01-5) | A2 | [Run](labs/01.md#lab-01-5) |

## 02 · [Text, archives and Bash automation](docs/02-shell/README.md)

Turn plain text into dependable reports. Use quoting, explicit exit codes and restore tests to make small programs reliable.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 02-1 | [Regular expressions for operations](docs/02-shell/README.md#lesson-02-1) | A3 | [Run](labs/02.md#lab-02-1) |
| 02-2 | [Portable archives and compression](docs/02-shell/README.md#lesson-02-2) | A6 | [Run](labs/02.md#lab-02-2) |
| 02-3 | [Parameters and safe branching](docs/02-shell/README.md#lesson-02-3) | C1 C3 | [Run](labs/02.md#lab-02-3) |
| 02-4 | [Record loops and command output](docs/02-shell/README.md#lesson-02-4) | C2 C3 C4 | [Run](labs/02.md#lab-02-4) |
| 02-5 | [Backups that can be restored](docs/02-shell/README.md#lesson-02-5) | Extension | [Run](labs/02.md#lab-02-5) |

## 03 · [Accounts, groups and delegation](docs/03-identity/README.md)

Separate a numeric identity from a login session. Give each operator only the authority needed for a task.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 03-1 | [Create, change and retire an identity](docs/03-identity/README.md#lesson-03-1) | I1 | [Run](labs/03.md#lab-03-1) |
| 03-2 | [Primary and supplementary groups](docs/03-identity/README.md#lesson-03-2) | I3 | [Run](labs/03.md#lab-03-2) |
| 03-3 | [Password policy and lifecycle](docs/03-identity/README.md#lesson-03-3) | I2 | [Run](labs/03.md#lab-03-3) |
| 03-4 | [Limited administrative delegation](docs/03-identity/README.md#lesson-03-4) | I4 | [Run](labs/03.md#lab-03-4) |
| 03-5 | [Sessions, login shells and environment](docs/03-identity/README.md#lesson-03-5) | A5 | [Run](labs/03.md#lab-03-5) |

## 04 · [File access and shared directories](docs/04-permissions/README.md)

Work through traversal, group selection, creation masks and ACLs to explain why an operation succeeds.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 04-1 | [Mode bits and ownership](docs/04-permissions/README.md#lesson-04-1) | A10 F5 | [Run](labs/04.md#lab-04-1) |
| 04-2 | [Default permissions and umask](docs/04-permissions/README.md#lesson-04-2) | J2 | [Run](labs/04.md#lab-04-2) |
| 04-3 | [Set-ID and sticky directories](docs/04-permissions/README.md#lesson-04-3) | Extension | [Run](labs/04.md#lab-04-3) |
| 04-4 | [Named ACLs and inheritance](docs/04-permissions/README.md#lesson-04-4) | Extension | [Run](labs/04.md#lab-04-4) |
| 04-5 | [Diagnose an inaccessible path](docs/04-permissions/README.md#lesson-04-5) | F5 | [Run](labs/04.md#lab-04-5) |

## 05 · [Software sources and applications](docs/05-software/README.md)

Trace software back to its source, apply a change and verify both the installed state and the removal path.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 05-1 | [RPM inventory and DNF transactions](docs/05-software/README.md#lesson-05-1) | B2 | [Run](labs/05.md#lab-05-1) |
| 05-2 | [A signed RPM source](docs/05-software/README.md#lesson-05-2) | B1 G5 | [Run](labs/05.md#lab-05-2) |
| 05-3 | [CDN, remote and local updates](docs/05-software/README.md#lesson-05-3) | G5 B2 | [Run](labs/05.md#lab-05-3) |
| 05-4 | [Flatpak applications and remotes](docs/05-software/README.md#lesson-05-4) | B3 B4 | [Run](labs/05.md#lab-05-4) |
| 05-5 | [Rootless container boundaries](docs/05-software/README.md#lesson-05-5) | Extension | [Run](labs/05.md#lab-05-5) |

## 06 · [Processes, memory and logs](docs/06-operations/README.md)

Identify the process or resource under pressure, make one controlled change and preserve supporting evidence.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 06-1 | [Processes and safe termination](docs/06-operations/README.md#lesson-06-1) | D4 | [Run](labs/06.md#lab-06-1) |
| 06-2 | [Scheduling priority and job control](docs/06-operations/README.md#lesson-06-2) | D5 | [Run](labs/06.md#lab-06-2) |
| 06-3 | [TuneD and measurement](docs/06-operations/README.md#lesson-06-3) | D6 | [Run](labs/06.md#lab-06-3) |
| 06-4 | [Logs and journal fields](docs/06-operations/README.md#lesson-06-4) | D7 | [Run](labs/06.md#lab-06-4) |
| 06-5 | [Persistent system journal](docs/06-operations/README.md#lesson-06-5) | D8 | [Run](labs/06.md#lab-06-5) |

## 07 · [Services, boot and recovery](docs/07-startup/README.md)

Trace a service from GRUB to its first request. Practise persistent targets, one-boot overrides and authorized console recovery.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 07-1 | [Network service lifecycle](docs/07-startup/README.md#lesson-07-1) | D9 G2 H3 | [Run](labs/07.md#lab-07-1) |
| 07-2 | [Unit files and dependencies](docs/07-startup/README.md#lesson-07-2) | G2 | [Run](labs/07.md#lab-07-2) |
| 07-3 | [Boot sequence, power and targets](docs/07-startup/README.md#lesson-07-3) | D1 D2 G3 | [Run](labs/07.md#lab-07-3) |
| 07-4 | [A reversible kernel argument](docs/07-startup/README.md#lesson-07-4) | G6 | [Run](labs/07.md#lab-07-4) |
| 07-5 | [Boot interruption and owner recovery](docs/07-startup/README.md#lesson-07-5) | D3 | [Run](labs/07.md#lab-07-5) |

## 08 · [GPT, LVM and swap](docs/08-storage/README.md)

Turn deliberately empty virtual disks into independently managed volumes. Protect existing data when adding capacity.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 08-1 | [Create and remove GPT partitions](docs/08-storage/README.md#lesson-08-1) | E1 | [Run](labs/08.md#lab-08-1) |
| 08-2 | [Physical volumes and volume groups](docs/08-storage/README.md#lesson-08-2) | E2 E3 | [Run](labs/08.md#lab-08-2) |
| 08-3 | [Allocate and retire logical volumes](docs/08-storage/README.md#lesson-08-3) | E4 E6 | [Run](labs/08.md#lab-08-3) |
| 08-4 | [Persistent swap without replacing data](docs/08-storage/README.md#lesson-08-4) | E6 E5 | [Run](labs/08.md#lab-08-4) |
| 08-5 | [Add a partition to a used disk](docs/08-storage/README.md#lesson-08-5) | E1 E6 | [Run](labs/08.md#lab-08-5) |

## 09 · [File systems and durable mounts](docs/09-filesystems/README.md)

Connect file system geometry to mount paths. Verify capacity, identity and automatic mounting after a real reboot.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 09-1 | [Format XFS and ext4](docs/09-filesystems/README.md#lesson-09-1) | F1 | [Run](labs/09.md#lab-09-1) |
| 09-2 | [VFAT for interchange](docs/09-filesystems/README.md#lesson-09-2) | F1 | [Run](labs/09.md#lab-09-2) |
| 09-3 | [Boot mounts by UUID and label](docs/09-filesystems/README.md#lesson-09-3) | E5 F1 | [Run](labs/09.md#lab-09-3) |
| 09-4 | [Online volume and file system growth](docs/09-filesystems/README.md#lesson-09-4) | F4 E6 | [Run](labs/09.md#lab-09-4) |
| 09-5 | [Space, inodes and open files](docs/09-filesystems/README.md#lesson-09-5) | Extension | [Run](labs/09.md#lab-09-5) |

## 10 · [Addressing, resolution and SSH](docs/10-network/README.md)

Build a private dual-stack link, resolve a peer and transfer data using a verified identity.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 10-1 | [Persistent dual-stack profiles](docs/10-network/README.md#lesson-10-1) | H1 H3 | [Run](labs/10.md#lab-10-1) |
| 10-2 | [Hostname and resolver decisions](docs/10-network/README.md#lesson-10-2) | H2 | [Run](labs/10.md#lab-10-2) |
| 10-3 | [SSH server and remote shell](docs/10-network/README.md#lesson-10-3) | A4 D9 H3 | [Run](labs/10.md#lab-10-3) |
| 10-4 | [SSH key authentication](docs/10-network/README.md#lesson-10-4) | J3 A4 | [Run](labs/10.md#lab-10-4) |
| 10-5 | [Authenticated file transfer](docs/10-network/README.md#lesson-10-5) | D10 | [Run](labs/10.md#lab-10-5) |

## 11 · [Firewall and SELinux decisions](docs/11-security/README.md)

Separate packet filtering from service binding, Unix permissions and SELinux domain rules. Test both allowed and denied behavior.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 11-1 | [Runtime and permanent firewall rules](docs/11-security/README.md#lesson-11-1) | H4 J1 | [Run](labs/11.md#lab-11-1) |
| 11-2 | [Enforcement and contexts](docs/11-security/README.md#lesson-11-2) | J4 J5 | [Run](labs/11.md#lab-11-2) |
| 11-3 | [Durable file labels](docs/11-security/README.md#lesson-11-3) | J5 J6 | [Run](labs/11.md#lab-11-3) |
| 11-4 | [Authorize a nonstandard listener](docs/11-security/README.md#lesson-11-4) | J7 | [Run](labs/11.md#lab-11-4) |
| 11-5 | [SELinux Boolean decisions](docs/11-security/README.md#lesson-11-5) | J8 | [Run](labs/11.md#lab-11-5) |

## 12 · [Scheduling, time and network storage](docs/12-automation/README.md)

Run work at predictable times and access a remote share on demand. Check time, ordering and dependencies across two hosts.

| Lesson | Focus | Scope | Practical |
| --- | --- | --- | --- |
| 12-1 | [Recurring and one-off jobs](docs/12-automation/README.md#lesson-12-1) | G1 | [Run](labs/12.md#lab-12-1) |
| 12-2 | [Calendar timers](docs/12-automation/README.md#lesson-12-2) | G1 G2 | [Run](labs/12.md#lab-12-2) |
| 12-3 | [Network time with chrony](docs/12-automation/README.md#lesson-12-3) | G4 | [Run](labs/12.md#lab-12-3) |
| 12-4 | [NFS client and server](docs/12-automation/README.md#lesson-12-4) | F2 | [Run](labs/12.md#lab-12-4) |
| 12-5 | [On-demand mounts with autofs](docs/12-automation/README.md#lesson-12-5) | F3 F2 | [Run](labs/12.md#lab-12-5) |
