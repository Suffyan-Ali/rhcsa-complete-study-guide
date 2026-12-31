# RHCSA Complete Study Guide

![RHCSA Complete Study Guide by Suffyan Ali](architecture-diagrams/banner.svg)

![RHEL 10](https://img.shields.io/badge/RHEL-10-b42736) ![Exam EX200](https://img.shields.io/badge/Exam-EX200-173251) ![Shell Bash](https://img.shields.io/badge/Shell-Bash-167468) [![Validation](https://github.com/Suffyan-Ali/rhcsa-complete-study-guide/actions/workflows/validate.yml/badge.svg)](https://github.com/Suffyan-Ali/rhcsa-complete-study-guide/actions/workflows/validate.yml)

A practical course for Linux administrators preparing for **Red Hat Certified System Administrator (EX200)**. Build two disposable RHEL 10 guests on Ubuntu, follow an operation from the shell to the kernel, diagnose failures and prove that saved settings survive a restart.

**[Set up the lab](SETUP.md) · [Browse all 60 lessons](SYLLABUS.md) · [Track the objectives](EXAM-OBJECTIVES.md) · [Start a mock exam](mock-exams/README.md)**

## What you will build

- A two-host private network with verified SSH identities, scoped firewall rules and an enforcing SELinux policy.
- XFS and ext4 storage with persistent mounts, additional swap, capacity expansion and a file integrity check.
- A scheduled health marker, persistent journal and on-demand read-only NFS share.

For a short technical tour, follow [a file read through the kernel](architecture-diagrams/README.md), reproduce [missing disk space](labs/09.md#lab-09-5), then inspect [the storage assessment](mock-exams/02.md). Each lesson pairs a mental model with an operational goal, acceptance criteria, troubleshooting and a self-check.

## Exam alignment

Reviewed **31 December 2026** against [Red Hat's EX200 page](https://www.redhat.com/en/services/training/ex200-red-hat-certified-system-administrator-rhcsa-exam). It identifies **RHEL 10**. This guide maps all **62 listed tasks across ten domains**, counting the two firewall entries in their respective domains. Persistence is a separate condition across the course. The [checklist](EXAM-OBJECTIVES.md) gives every task a lab link.

Flatpak is in the published scope. Podman, ACLs, namespaces, cgroups and deeper incident response are included for operational practice. The course uses original scenarios and internal numbering. It is independent of Red Hat. Check your booking for release and delivery details.

## Study route and module index

Use the [eight-week plan](STUDY-ROADMAP.md) or choose a topic below. Read the lesson, predict the result, perform its lab and solve the two linked exercises before cleanup. Rebuild the result from memory on a fresh guest.

| Module | First step | Lab book |
| --- | --- | --- |
| 01 | [Linux from the prompt to the kernel](docs/01-foundation/README.md) | [5 labs](labs/01.md) |
| 02 | [Text, archives and Bash automation](docs/02-shell/README.md) | [5 labs](labs/02.md) |
| 03 | [Accounts, groups and delegation](docs/03-identity/README.md) | [5 labs](labs/03.md) |
| 04 | [File access and shared directories](docs/04-permissions/README.md) | [5 labs](labs/04.md) |
| 05 | [Software sources and applications](docs/05-software/README.md) | [5 labs](labs/05.md) |
| 06 | [Processes, memory and logs](docs/06-operations/README.md) | [5 labs](labs/06.md) |
| 07 | [Services, boot and recovery](docs/07-startup/README.md) | [5 labs](labs/07.md) |
| 08 | [GPT, LVM and swap](docs/08-storage/README.md) | [5 labs](labs/08.md) |
| 09 | [File systems and durable mounts](docs/09-filesystems/README.md) | [5 labs](labs/09.md) |
| 10 | [Addressing, resolution and SSH](docs/10-network/README.md) | [5 labs](labs/10.md) |
| 11 | [Firewall and SELinux decisions](docs/11-security/README.md) | [5 labs](labs/11.md) |
| 12 | [Scheduling, time and network storage](docs/12-automation/README.md) | [5 labs](labs/12.md) |

## Field guides and assessments

| Resource | Use it for |
| --- | --- |
| [Architecture atlas](architecture-diagrams/README.md) | Nine diagrams covering kernel, storage, network, startup, identity and policy decisions |
| [Incident handbook](TROUBLESHOOTING.md) | Fifteen symptom-led investigations with repairs, verification and prevention |
| [Command reference](CHEAT-SHEET.md) · [Configuration files](configurations/README.md) | 146 command entries, important options, nine configuration examples and system paths |
| [Practice tasks](practice-exercises/tasks.md) · [Solutions](practice-exercises/solutions.md) | 120 independent checks tied to lab state |
| [Mock examinations](mock-exams/README.md) | Five original practical papers, 60 additional scored tasks and worked keys |
| [Revision notes](REVISION.md) · [Readiness checklist](STUDY-ROADMAP.md#final-readiness) | Topic-by-topic review and time management |
| [Verification](TESTING.md) · [References](REFERENCES.md) | Test boundaries, reboot matrix and primary manuals |

## Working safely

**Use isolated guests only.** The first part of [setup](SETUP.md) is for the Ubuntu host. Administrative exercises are for the named guests. Never copy disk, boot, network or credential commands to a workstation or production server. Keep a working console and a complete restorable copy of all guest disks.

The scripts directory includes a [file report](scripts/file-report.sh), [disk identity check](scripts/check-disk.sh), [interactive mount-table helper](scripts/add-mount.sh) and [unprivileged sample tests](scripts/smoke.sh). Read helpers before using them. They supplement independent identity checks.

The [validation workflow](.github/workflows/validate.yml) checks documentation, syntax and selected user-space behavior. Full RHEL virtual-machine exercises and reboot outcomes remain unverified. See [testing details](TESTING.md) before interpreting a green check.

## Author and project

**Suffyan Ali** · Linux administration, DevOps and Kubernetes engineering. I built this guide around the questions I want to answer during an incident. What changed? Which layer is failing? How can I prove the repair will last?

[GitHub](https://github.com/Suffyan-Ali) · [LinkedIn](https://www.linkedin.com/in/suffyanali) · [Contributing](CONTRIBUTING.md) · [Changes](CHANGELOG.md) · [Rights notice](LICENSE)
