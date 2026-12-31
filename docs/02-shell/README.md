# 02 · Text, archives and Bash automation

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/02.md) · [Command guide](../../CHEAT-SHEET.md)

Turn plain text into dependable reports. Use quoting, explicit exit codes and restore tests to make small programs reliable.

## Learning objectives and lessons

- [02-1 · Regular expressions for operations](#lesson-02-1) · [Lab](../../labs/02.md#lab-02-1)
- [02-2 · Portable archives and compression](#lesson-02-2) · [Lab](../../labs/02.md#lab-02-2)
- [02-3 · Parameters and safe branching](#lesson-02-3) · [Lab](../../labs/02.md#lab-02-3)
- [02-4 · Record loops and command output](#lesson-02-4) · [Lab](../../labs/02.md#lab-02-4)
- [02-5 · Backups that can be restored](#lesson-02-5) · [Lab](../../labs/02.md#lab-02-5)

## Lesson 02-1

### Regular expressions for operations

**A3** · [Guided lab](../../labs/02.md#lab-02-1) · [Practice pair](../../practice-exercises/tasks.md#pair-02-1)

A regular expression describes a pattern. Anchors constrain position. Character classes match one character and repetition changes its count. Extended grep enables alternatives and grouped repetitions. Single quotes keep Bash from interpreting the pattern.

**Operator assignment** · An alert report must include real errors but exclude lines where someone mentions an error in a comment.

**Expected evidence** · The first result lists lines 1 and 3. The literal count is 2 and status is 0.

**Review point** · Test the pattern on a near miss such as INFO ERROR. A match somewhere in a line is weaker than an anchored match.

**Knowledge check** · Why did INFO ERROR disappear?

<details>
<summary>Check your answer</summary>

The first word must match an anchored alternative.

</details>

## Lesson 02-2

### Portable archives and compression

**A6** · [Guided lab](../../labs/02.md#lab-02-2) · [Practice pair](../../practice-exercises/tasks.md#pair-02-2)

Tar stores file names, contents and metadata in one stream. A compressor reduces its size. gzip usually favors speed and bzip2 may improve compression at a CPU cost. Extraction writes paths relative to the chosen destination.

**Operator assignment** · Send two versions of a configuration bundle and prove that both restore correctly.

**Expected evidence** · One member named item and three equal hashes indicate the same file content.

**Review point** · List the archive before extraction. Verify where the first entry will land.

**Knowledge check** · Does a checksum prove origin?

<details>
<summary>Check your answer</summary>

Only a trusted reference or authenticated signature can establish trusted provenance.

</details>

## Lesson 02-3

### Parameters and safe branching

**C1 C3** · [Guided lab](../../labs/02.md#lab-02-3) · [Practice pair](../../practice-exercises/tasks.md#pair-02-3)

A program receives positional arguments as strings. The argument count is separate from their contents. A test returns a status, and if chooses the successful branch. Quoting avoids splitting a path containing spaces.

**Operator assignment** · Write a preflight check that refuses an absent input and reports a readable regular file.

**Expected evidence** · The valid case prints ready. The missing argument produces the diagnostic and status 2.

**Review point** · Test missing, unreadable and space-containing arguments. Save the exit code before running another command.

**Knowledge check** · Why use a separate nonzero status for usage errors?

<details>
<summary>Check your answer</summary>

A caller can distinguish a bad invocation from a missing input file.

</details>

## Lesson 02-4

### Record loops and command output

**C2 C3 C4** · [Guided lab](../../labs/02.md#lab-02-4) · [Practice pair](../../practice-exercises/tasks.md#pair-02-4)

A for loop over quoted positional parameters preserves each argument. A read loop consumes records without word splitting when IFS is empty. Command substitution captures output and removes trailing newlines.

**Operator assignment** · Report the number of newline characters for every filename supplied by an operator, including a filename with spaces.

**Expected evidence** · Both runs report 2 log one and 1 log2.

**Review point** · Count newline characters deliberately. A final unterminated record changes the result of wc -l.

**Knowledge check** · Why avoid for x in $(cat file)?

<details>
<summary>Check your answer</summary>

Word splitting and wildcard expansion can silently change records.

</details>

## Lesson 02-5

### Backups that can be restored

**Extension** · [Guided lab](../../labs/02.md#lab-02-5) · [Practice pair](../../practice-exercises/tasks.md#pair-02-5)

A backup is an independent recoverable copy. A snapshot may still depend on the same storage. Restore checks must include usable data and the access metadata readers depend on. Consistent database backups need application support.

**Operator assignment** · Rehearse restoring a configuration without overwriting a live version.

**Expected evidence** · Expect site: OK and versions 2 then 1. Restore of privileged metadata can require administrative rights and compatible policy.

**Review point** · Restore into an empty directory and compare content, ownership and access rules separately.

**Knowledge check** · How do recovery time and recovery point differ?

<details>
<summary>Check your answer</summary>

One measures restoration delay. The other limits how much recent data may be lost.

</details>

## References

- [GNU Bash reference](https://www.gnu.org/software/bash/manual/bash.html)
- [GNU Coreutils manual](https://www.gnu.org/software/coreutils/manual/coreutils.html)
- [Linux system calls and manual pages](https://man7.org/linux/man-pages/)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
