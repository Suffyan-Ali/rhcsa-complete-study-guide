# 03 · Accounts, groups and delegation

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/03.md) · [Command guide](../../CHEAT-SHEET.md)

Separate a numeric identity from a login session. Give each operator only the authority needed for a task.

## Learning objectives and lessons

- [03-1 · Create, change and retire an identity](#lesson-03-1) · [Lab](../../labs/03.md#lab-03-1)
- [03-2 · Primary and supplementary groups](#lesson-03-2) · [Lab](../../labs/03.md#lab-03-2)
- [03-3 · Password policy and lifecycle](#lesson-03-3) · [Lab](../../labs/03.md#lab-03-3)
- [03-4 · Limited administrative delegation](#lesson-03-4) · [Lab](../../labs/03.md#lab-03-4)
- [03-5 · Sessions, login shells and environment](#lesson-03-5) · [Lab](../../labs/03.md#lab-03-5)

## Lesson 03-1

### Create, change and retire an identity

**I1** · [Guided lab](../../labs/03.md#lab-03-1) · [Practice pair](../../practice-exercises/tasks.md#pair-03-1)

The account record associates a name with numeric UID, primary group, home and login shell. File ownership stores numbers. Name Service Switch can also resolve remote accounts, so checking only the local passwd file can miss collisions.

**Operator assignment** · Prepare an account for a short-lived operator and remove it without silently losing their work.

**Expected evidence** · The record changes its description and finally disappears. The old home can remain owned by a numeric UID.

**Review point** · Check the UID and home before retirement. Files left behind keep their numeric owner.

**Knowledge check** · Why inspect getent before useradd?

<details>
<summary>Check your answer</summary>

Directory services may already supply the name.

</details>

## Lesson 03-2

### Primary and supplementary groups

**I3** · [Guided lab](../../labs/03.md#lab-03-2) · [Practice pair](../../practice-exercises/tasks.md#pair-03-2)

A process carries one effective group and a supplementary group list. Authentication usually populates that list at login. Changing the group database does not rewrite every running process.

**Operator assignment** · Grant a user project membership while preserving any existing memberships.

**Expected evidence** · The fresh id output includes editors before the rename. The supplementary group is removable after its membership is removed.

**Review point** · Inspect a fresh login after a membership change. Omitting -a with -G can replace other memberships.

**Knowledge check** · Why is a new login sometimes necessary?

<details>
<summary>Check your answer</summary>

The kernel uses credentials attached to the process.

</details>

## Lesson 03-3

### Password policy and lifecycle

**I2** · [Guided lab](../../labs/03.md#lab-03-3) · [Practice pair](../../practice-exercises/tasks.md#pair-03-3)

Password hashes and aging fields are protected separately from the public identity record. PAM applies authentication and account checks. Password locking alone does not revoke an existing session or every key-based login.

**Operator assignment** · Set an onboarding password interactively and enforce a change on the first login.

**Expected evidence** · The maximum is 60 days and the warning interval is seven days. The account must change its current password at login.

**Review point** · Distinguish password age, account expiration and a locked password. Test the intended login path.

**Knowledge check** · What is the difference between account expiration and password aging?

<details>
<summary>Check your answer</summary>

One ends use of the account. The other controls when the password must change.

</details>

## Lesson 03-4

### Limited administrative delegation

**I4** · [Guided lab](../../labs/03.md#lab-03-4) · [Practice pair](../../practice-exercises/tasks.md#pair-03-4)

Sudo evaluates the caller, host, requested identity and command arguments. A narrow rule can delegate one fixed action. A broad interpreter, editor or pager rule can grant unintended authority.

**Operator assignment** · Allow a support operator to inspect one service without granting a root shell.

**Expected evidence** · The listing permits the exact status command. From a new Nadia console run sudo /usr/bin/systemctl is-active sshd and check the service state.

**Review point** · Check both allowed and unlisted commands using sudo -l. Keep a known-good admin session open.

**Knowledge check** · Why specify arguments too?

<details>
<summary>Check your answer</summary>

An unrestricted systemctl rule would permit other state changes.

</details>

## Lesson 03-5

### Sessions, login shells and environment

**A5** · [Guided lab](../../labs/03.md#lab-03-5) · [Practice pair](../../practice-exercises/tasks.md#pair-03-5)

A login session starts with credentials and environment chosen by the login stack. A login Bash shell reads system and user startup files. A non-login shell can retain the previous working directory and environment.

**Operator assignment** · Investigate why a command finds the wrong home directory after changing accounts.

**Expected evidence** · Inside the login shell the home and starting directory normally equal /home/nadia. The original account remains available afterward.

**Review point** · Compare the effective ID and HOME before trusting the visible prompt.

**Knowledge check** · Why use the dash after su?

<details>
<summary>Check your answer</summary>

It requests a login environment for the target identity.

</details>

## References

- [Security hardening](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/security_hardening/index)
- [RHEL 10 documentation library](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10)
- [Linux system calls and manual pages](https://man7.org/linux/man-pages/)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
