# 04 · File access and shared directories

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/04.md) · [Command guide](../../CHEAT-SHEET.md)

Work through traversal, group selection, creation masks and ACLs to explain why an operation succeeds.

## Learning objectives and lessons

- [04-1 · Mode bits and ownership](#lesson-04-1) · [Lab](../../labs/04.md#lab-04-1)
- [04-2 · Default permissions and umask](#lesson-04-2) · [Lab](../../labs/04.md#lab-04-2)
- [04-3 · Set-ID and sticky directories](#lesson-04-3) · [Lab](../../labs/04.md#lab-04-3)
- [04-4 · Named ACLs and inheritance](#lesson-04-4) · [Lab](../../labs/04.md#lab-04-4)
- [04-5 · Diagnose an inaccessible path](#lesson-04-5) · [Lab](../../labs/04.md#lab-04-5)

## Lesson 04-1

### Mode bits and ownership

**A10 F5** · [Guided lab](../../labs/04.md#lab-04-1) · [Practice pair](../../practice-exercises/tasks.md#pair-04-1)

For a regular file, r reads data, w modifies it and x allows execution. For a directory they govern listing, entry changes and traversal. Access selects the matching owner class before considering groups or others. The most generous class does not automatically win.

**Operator assignment** · Protect a deployment inventory while permitting the owner’s group to read it.

**Expected evidence** · The file reports 640 with the current owner and primary group. The directory is traversable by the group.

**Review point** · Start with traverse permission on every ancestor. Write access to a directory affects deletion.

**Knowledge check** · Does deleting a name require write permission on the file?

<details>
<summary>Check your answer</summary>

Deletion normally depends on its parent directory and any sticky-bit restriction.

</details>

## Lesson 04-2

### Default permissions and umask

**J2** · [Guided lab](../../labs/04.md#lab-04-2) · [Practice pair](../../practice-exercises/tasks.md#pair-04-2)

A creation mask clears permission bits requested by a program. A typical new file starts from 0666 and a directory from 0777. The process mask is inherited by children. It does not edit existing files.

**Operator assignment** · Give one maintenance job private defaults without changing every user’s shell.

**Expected evidence** · Expect 640 for plan, 750 for notes and 600 for daily. The original shell mask is unchanged.

**Review point** · Calculate the bit intersection with the complement of the mask. Re-test with a newly created file.

**Knowledge check** · Why is subtraction a poor mental model?

<details>
<summary>Check your answer</summary>

Bits already absent remain absent. The mask clears matching bits.

</details>

## Lesson 04-3

### Set-ID and sticky directories

**Extension** · [Guided lab](../../labs/04.md#lab-04-3) · [Practice pair](../../practice-exercises/tasks.md#pair-04-3)

Set-user-ID on an executable can change its effective user. Set-group-ID on a directory makes new entries inherit the directory’s group. Sticky directories restrict removal and renaming by unrelated users even when the directory is writable.

**Operator assignment** · Prepare a shared handover directory and inspect sensitive executable bits without creating a privileged program.

**Expected evidence** · The directory is 3770 and the file belongs to shift. The packaged executable’s bits depend on the release and installation.

**Review point** · Check the group of a new child. Sticky protects directory entries, not file contents.

**Knowledge check** · Who may normally remove entries in a sticky shared directory?

<details>
<summary>Check your answer</summary>

The file owner, directory owner or a suitably privileged process.

</details>

## Lesson 04-4

### Named ACLs and inheritance

**Extension** · [Guided lab](../../labs/04.md#lab-04-4) · [Practice pair](../../practice-exercises/tasks.md#pair-04-4)

An access control list adds named users and groups. Its mask limits effective rights for the group class, including named users. A default ACL on a directory supplies initial entries for new children. Existing files keep their prior ACLs.

**Operator assignment** · Give a reviewer read access without adding them to a broad group.

**Expected evidence** · The read prints approved. A file created without execute permission does not gain effective execute simply because the default entry includes it.

**Review point** · Read the effective ACL mask and retest through the named account. Default entries affect future children.

**Knowledge check** · Does a default ACL grant access to the directory itself?

<details>
<summary>Check your answer</summary>

No. The access ACL governs the existing directory.

</details>

## Lesson 04-5

### Diagnose an inaccessible path

**F5** · [Guided lab](../../labs/04.md#lab-04-5) · [Practice pair](../../practice-exercises/tasks.md#pair-04-5)

The kernel resolves one path component at a time. Failing to traverse a directory prevents reaching even a world-readable final file. An SELinux denial or a read-only mount can also stop access after the mode check.

**Operator assignment** · A service account cannot read a known configuration path. Fix the exact missing permission and verify that it still cannot modify data.

**Expected evidence** · The second read prints ok, then protected. No file content changed.

**Review point** · Prove a denied write as well as an allowed read. Avoid fixing file access with world-write modes.

**Knowledge check** · What permission permits resolving a known filename?

<details>
<summary>Check your answer</summary>

Search, represented by x on each directory along the path.

</details>

## References

- [Path resolution](https://man7.org/linux/man-pages/man7/path_resolution.7.html)
- [Access control lists](https://man7.org/linux/man-pages/man5/acl.5.html)
- [GNU Coreutils manual](https://www.gnu.org/software/coreutils/manual/coreutils.html)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
