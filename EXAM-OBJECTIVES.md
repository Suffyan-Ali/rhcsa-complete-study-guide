# EX200 objective checklist

[Home](README.md) · [EX200 scope and exam format](https://www.redhat.com/en/services/training/ex200-red-hat-certified-system-administrator-rhcsa-exam) · [Topic index](SYLLABUS.md)

Reviewed **31 December 2026** against the published RHEL 10 scope. The ten headings and 62 tasks below paraphrase the published list in order. These identifiers belong to this guide. The network and security domains each include a firewall item. Coverage counts both. The separate reboot condition applies across domains.

Check a box in your own copy only when you can reproduce the outcome without notes and, where persistent, after a restart. A link documents coverage and gives no assurance of execution or an exam score.

## A · Essential shell and file tools

- [ ] **A1** Form valid commands at a prompt · [01-2](labs/01.md#lab-01-2)
- [ ] **A2** Route input, normal output and errors through files or pipelines · [01-5](labs/01.md#lab-01-5)
- [ ] **A3** Match text using grep and regular expressions · [02-1](labs/02.md#lab-02-1)
- [ ] **A4** Open a remote SSH session · [10-3](labs/10.md#lab-10-3), [10-4](labs/10.md#lab-10-4)
- [ ] **A5** Log in and change identity on a multi-user system · [03-5](labs/03.md#lab-03-5)
- [ ] **A6** Build and extract archives using tar with gzip and bzip2 · [02-2](labs/02.md#lab-02-2)
- [ ] **A7** Write and modify plain text · [01-3](labs/01.md#lab-01-3)
- [ ] **A8** Create, copy, relocate and remove paths · [01-3](labs/01.md#lab-01-3)
- [ ] **A9** Create both symbolic and hard links · [01-4](labs/01.md#lab-01-4)
- [ ] **A10** Read and adjust owner, group and other access bits · [04-1](labs/04.md#lab-04-1)
- [ ] **A11** Find local help through manuals, Info and installed documentation · [01-2](labs/01.md#lab-01-2)

## B · Software distribution

- [ ] **B1** Connect to an RPM repository · [05-2](labs/05.md#lab-05-2)
- [ ] **B2** Add and remove RPM packages · [05-1](labs/05.md#lab-05-1), [05-3](labs/05.md#lab-05-3)
- [ ] **B3** Register a Flatpak source · [05-4](labs/05.md#lab-05-4)
- [ ] **B4** Install and uninstall a Flatpak application · [05-4](labs/05.md#lab-05-4)

## C · Shell programs

- [ ] **C1** Branch using conditions and tests · [02-3](labs/02.md#lab-02-3)
- [ ] **C2** Iterate over file records and arguments · [02-4](labs/02.md#lab-02-4)
- [ ] **C3** Interpret positional inputs · [02-3](labs/02.md#lab-02-3), [02-4](labs/02.md#lab-02-4)
- [ ] **C4** Capture and use another command’s output · [02-4](labs/02.md#lab-02-4)

## D · Live system operations

- [ ] **D1** Start, restart and power off gracefully · [07-3](labs/07.md#lab-07-3)
- [ ] **D2** Choose a boot target for one session · [07-3](labs/07.md#lab-07-3)
- [ ] **D3** Recover administrative access through an interrupted boot · [07-5](labs/07.md#lab-07-5)
- [ ] **D4** Identify CPU and memory consumers and terminate a process · [06-1](labs/06.md#lab-06-1)
- [ ] **D5** Change process scheduling priority · [06-2](labs/06.md#lab-06-2)
- [ ] **D6** Select and verify a performance profile · [06-3](labs/06.md#lab-06-3)
- [ ] **D7** Find and interpret log records · [06-4](labs/06.md#lab-06-4)
- [ ] **D8** Retain the journal across boots · [06-5](labs/06.md#lab-06-5)
- [ ] **D9** Operate and inspect a network daemon · [07-1](labs/07.md#lab-07-1), [10-3](labs/10.md#lab-10-3)
- [ ] **D10** Transfer files securely between hosts · [10-5](labs/10.md#lab-10-5)

## E · Local block storage

- [ ] **E1** Inspect, add and remove GPT partitions · [08-1](labs/08.md#lab-08-1), [08-5](labs/08.md#lab-08-5)
- [ ] **E2** Initialize and retire LVM physical volumes · [08-2](labs/08.md#lab-08-2)
- [ ] **E3** Add physical volumes to volume groups · [08-2](labs/08.md#lab-08-2)
- [ ] **E4** Allocate and delete logical volumes · [08-3](labs/08.md#lab-08-3)
- [ ] **E5** Select boot mounts by UUID or label · [08-4](labs/08.md#lab-08-4), [09-3](labs/09.md#lab-09-3)
- [ ] **E6** Expand storage and add swap while preserving existing data · [08-3](labs/08.md#lab-08-3), [08-4](labs/08.md#lab-08-4), [08-5](labs/08.md#lab-08-5), [09-4](labs/09.md#lab-09-4)

## F · File systems

- [ ] **F1** Create and use VFAT, ext4 and XFS including mount and unmount · [09-1](labs/09.md#lab-09-1), [09-2](labs/09.md#lab-09-2), [09-3](labs/09.md#lab-09-3)
- [ ] **F2** Attach and detach an NFS export · [12-4](labs/12.md#lab-12-4), [12-5](labs/12.md#lab-12-5)
- [ ] **F3** Create an on-demand automount · [12-5](labs/12.md#lab-12-5)
- [ ] **F4** Increase an existing logical volume · [09-4](labs/09.md#lab-09-4)
- [ ] **F5** Find and repair file access problems · [04-1](labs/04.md#lab-04-1), [04-5](labs/04.md#lab-04-5)

## G · System deployment and maintenance

- [ ] **G1** Arrange one-off, calendar and recurring jobs with at, cron and systemd timers · [12-1](labs/12.md#lab-12-1), [12-2](labs/12.md#lab-12-2)
- [ ] **G2** Control services now and at startup · [07-1](labs/07.md#lab-07-1), [07-2](labs/07.md#lab-07-2), [12-2](labs/12.md#lab-12-2)
- [ ] **G3** Choose the persistent boot target · [07-3](labs/07.md#lab-07-3)
- [ ] **G4** Set up a network time client · [12-3](labs/12.md#lab-12-3)
- [ ] **G5** Acquire and update packages from the CDN, a remote source and local files · [05-2](labs/05.md#lab-05-2), [05-3](labs/05.md#lab-05-3)
- [ ] **G6** Change boot loader settings · [07-4](labs/07.md#lab-07-4)

## H · Host networking

- [ ] **H1** Set IPv4 and IPv6 addressing · [10-1](labs/10.md#lab-10-1)
- [ ] **H2** Manage name resolution · [10-2](labs/10.md#lab-10-2)
- [ ] **H3** Enable a network service at startup · [07-1](labs/07.md#lab-07-1), [10-1](labs/10.md#lab-10-1), [10-3](labs/10.md#lab-10-3)
- [ ] **H4** Limit network reachability through firewalld · [11-1](labs/11.md#lab-11-1)

## I · Local identities

- [ ] **I1** Add, amend and retire user accounts · [03-1](labs/03.md#lab-03-1)
- [ ] **I2** Manage passwords and aging rules · [03-3](labs/03.md#lab-03-3)
- [ ] **I3** Maintain local groups and membership · [03-2](labs/03.md#lab-03-2)
- [ ] **I4** Delegate administrative privileges · [03-4](labs/03.md#lab-03-4)

## J · Security enforcement

- [ ] **J1** Manage active and saved firewall policy · [11-1](labs/11.md#lab-11-1)
- [ ] **J2** Control permissions on newly created files · [04-2](labs/04.md#lab-04-2)
- [ ] **J3** Set up SSH public key login · [10-4](labs/10.md#lab-10-4)
- [ ] **J4** Change SELinux enforcement state · [11-2](labs/11.md#lab-11-2)
- [ ] **J5** Inspect SELinux labels on files and processes · [11-2](labs/11.md#lab-11-2), [11-3](labs/11.md#lab-11-3)
- [ ] **J6** Recover a file’s expected label · [11-3](labs/11.md#lab-11-3)
- [ ] **J7** Associate a network port with an SELinux type · [11-4](labs/11.md#lab-11-4)
- [ ] **J8** Select and persist SELinux Boolean values · [11-5](labs/11.md#lab-11-5)

## Cross-domain check

- [ ] Reboot, sign in again, test the service or data as its intended user and record evidence using the [persistence matrix](TESTING.md).
