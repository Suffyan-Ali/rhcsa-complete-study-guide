# 05 · Software sources and applications

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/05.md) · [Command guide](../../CHEAT-SHEET.md)

Trace software back to its source, apply a change and verify both the installed state and the removal path.

## Learning objectives and lessons

- [05-1 · RPM inventory and DNF transactions](#lesson-05-1) · [Lab](../../labs/05.md#lab-05-1)
- [05-2 · A signed RPM source](#lesson-05-2) · [Lab](../../labs/05.md#lab-05-2)
- [05-3 · CDN, remote and local updates](#lesson-05-3) · [Lab](../../labs/05.md#lab-05-3)
- [05-4 · Flatpak applications and remotes](#lesson-05-4) · [Lab](../../labs/05.md#lab-05-4)
- [05-5 · Rootless container boundaries](#lesson-05-5) · [Lab](../../labs/05.md#lab-05-5)

## Lesson 05-1

### RPM inventory and DNF transactions

**B2** · [Guided lab](../../labs/05.md#lab-05-1) · [Practice pair](../../practice-exercises/tasks.md#pair-05-1)

RPM records installed files, versions and ownership. DNF resolves dependencies against repository metadata and submits a transaction. A package name differs from a path and a package can provide many programs.

**Operator assignment** · Install a small diagnostic tool, find its owning RPM and safely remove the addition.

**Expected evidence** · The owning RPM starts with tree. An unchanged installation normally produces no verification lines. The last check reports the package absent.

**Review point** · Use rpm -qf for path ownership and rpm -V for differences. A configuration difference can be intentional.

**Knowledge check** · Does rpm -V prove a system is uncompromised?

<details>
<summary>Check your answer</summary>

It compares tracked attributes against the local RPM database and has a limited scope.

</details>

## Lesson 05-2

### A signed RPM source

**B1 G5** · [Guided lab](../../labs/05.md#lab-05-2) · [Practice pair](../../practice-exercises/tasks.md#pair-05-2)

A repository contains signed packages and metadata under repodata. A .repo stanza gives DNF a stable ID, a source URL and verification rules. BaseOS and AppStream provide different content.

**Operator assignment** · Prepare a local fallback for systems without direct CDN access while keeping unrelated sources intact.

**Expected evidence** · Both lab sources load metadata. Reboot retains the repo file. Remount the DVD before explicitly enabling it again.

**Review point** · Check repomd.xml at each base URL. Keep signature checks on during diagnosis.

**Knowledge check** · What does a repository ID identify?

<details>
<summary>Check your answer</summary>

The section referenced by DNF commands, independent of its display name.

</details>

## Lesson 05-3

### CDN, remote and local updates

**G5 B2** · [Guided lab](../../labs/05.md#lab-05-3) · [Practice pair](../../practice-exercises/tasks.md#pair-05-3)

The Red Hat subscription tooling manages entitled content. DNF compares installed versions with enabled sources and can also resolve dependencies for a local RPM. A remote mirror can serve the same metadata layout over HTTPS.

**Operator assignment** · Stage a small package for an offline site and verify what would be installed before upgrading it.

**Expected evidence** · Expect a valid signature and installed versions. Nothing to do can mean the system is already current. Recheck both versions after reboot.

**Review point** · Read the proposed version and repository before accepting. A fully updated system can correctly do nothing.

**Knowledge check** · Why use DNF for a local package?

<details>
<summary>Check your answer</summary>

It can obtain required dependencies from permitted repositories.

</details>

## Lesson 05-4

### Flatpak applications and remotes

**B3 B4** · [Guided lab](../../labs/05.md#lab-05-4) · [Practice pair](../../practice-exercises/tasks.md#pair-05-4)

Flatpak installs application and runtime objects from remotes. A per-user installation is separate from the system installation. Sandbox permissions declare which files, devices and services are accessible.

**Operator assignment** · Use a dedicated per-user source to trial a calculator without changing other users’ application sets.

**Expected evidence** · The application appears after installation and disappears after removal. The remote remains listed across login until removed.

**Review point** · Keep --user consistent for remote, install, query and removal. Check the application ID, not its display name.

**Knowledge check** · Why might uninstalling an app leave data behind?

<details>
<summary>Check your answer</summary>

User data and shared runtimes have independent lifetimes.

</details>

## Lesson 05-5

### Rootless container boundaries

**Extension** · [Guided lab](../../labs/05.md#lab-05-5) · [Practice pair](../../practice-exercises/tasks.md#pair-05-5)

A container shares the Linux kernel. Namespaces provide separate views and cgroups control resource use. A rootless user namespace can map container root to an unprivileged host identity. Image layers are distinct from the writable container layer.

**Operator assignment** · Compare the environment of an isolated utility with the host without running a privileged container.

**Expected evidence** · Expect true, a UID map, an image digest and a release string. The stopped container is removed automatically.

**Review point** · Record the image digest before comparing results. A moving label can select a different image later.

**Knowledge check** · Why is this exercise separate from the exam checklist?

<details>
<summary>Check your answer</summary>

The reviewed EX200 list has no dedicated container management objective.

</details>

## References

- [DNF software management](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_software_with_the_dnf_tool/index)
- [RHEL Flatpak applications](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/administering_rhel_by_using_the_gnome_desktop_environment/installing-applications-by-using-flatpak)
- [Flatpak command guide](https://docs.flatpak.org/en/latest/using-flatpak.html)
- [Podman and containers](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/building_running_and_managing_containers/index)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
