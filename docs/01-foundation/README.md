# 01 · Linux from the prompt to the kernel

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/01.md) · [Command guide](../../CHEAT-SHEET.md)

Follow a shell command across user space, the kernel and the file system. Learn to predict the result before pressing Enter.

## Learning objectives and lessons

- [01-1 · Kernel, memory and isolation](#lesson-01-1) · [Lab](../../labs/01.md#lab-01-1)
- [01-2 · Shell syntax and local help](#lesson-01-2) · [Lab](../../labs/01.md#lab-01-2)
- [01-3 · Paths, editing and file operations](#lesson-01-3) · [Lab](../../labs/01.md#lab-01-3)
- [01-4 · Inodes, directories and links](#lesson-01-4) · [Lab](../../labs/01.md#lab-01-4)
- [01-5 · Descriptors and pipelines](#lesson-01-5) · [Lab](../../labs/01.md#lab-01-5)

## Lesson 01-1

### Kernel, memory and isolation

**Extension** · [Guided lab](../../labs/01.md#lab-01-1) · [Practice pair](../../practice-exercises/tasks.md#pair-01-1)

A program runs in user space. A system call crosses into the kernel for work such as opening a file. Virtual memory maps process addresses to physical pages. Linux reuses spare RAM as cache. A namespace changes what a process sees, while a control group accounts for and can limit what it consumes.

**Operator assignment** · An application reports high memory use. Establish the kernel version, reclaimable headroom and process boundaries before requesting more RAM.

**Expected evidence** · Expect a release, a Mem row and a pid:[number] link. Low free with healthy available memory can be normal.

**Review point** · Read MemAvailable before quoting a shortage. Measure again during the incident.

**Knowledge check** · Why can two containers report PID 1?

<details>
<summary>Check your answer</summary>

They may have different PID namespaces while using the same host kernel.

</details>

## Lesson 01-2

### Shell syntax and local help

**A1 A11** · [Guided lab](../../labs/01.md#lab-01-2) · [Practice pair](../../practice-exercises/tasks.md#pair-01-2)

Bash tokenizes words, expands variables and searches built-ins and PATH. Quoting preserves spaces. Local manuals describe the installed implementation, which is important when online examples target another version.

**Operator assignment** · A colleague reports a different result from the same command. Identify its source and check local syntax before changing the host.

**Expected evidence** · Look for a built-in printf and a pathname. The two passwd pages answer different questions.

**Review point** · Compare type -a with the path in the manual. A built-in can win over a binary.

**Knowledge check** · Why might which miss a command?

<details>
<summary>Check your answer</summary>

A shell function or built-in may have no separate executable.

</details>

## Lesson 01-3

### Paths, editing and file operations

**A7 A8** · [Guided lab](../../labs/01.md#lab-01-3) · [Practice pair](../../practice-exercises/tasks.md#pair-01-3)

Absolute paths start at the root. Relative names start at the working directory. System configuration normally lives in /etc, changing state in /var, packaged programs in /usr and runtime files in /run. A move within one file system can rename an entry without copying its data.

**Operator assignment** · Stage a service setting, preserve the first revision and remove only a disposable copy.

**Expected evidence** · The original says team=blue and the new file says team=green. The approved copy remains.

**Review point** · Check both names after a move. An empty destination folder changes how mv interprets the target.

**Knowledge check** · Why use rmdir here?

<details>
<summary>Check your answer</summary>

It refuses nonempty directories, exposing unexpected files.

</details>

## Lesson 01-4

### Inodes, directories and links

**A9** · [Guided lab](../../labs/01.md#lab-01-4) · [Practice pair](../../practice-exercises/tasks.md#pair-01-4)

The virtual file system presents one interface to different file systems. A directory maps a name to an inode. Hard links are equal names for one inode. A symbolic link has its own inode containing a path, resolved relative to its parent if the target is relative.

**Operator assignment** · Test whether deleting an old release name removes the data or leaves a broken pointer.

**Expected evidence** · Two names initially share an inode. The retained copy prints v1 and the symbolic link is dangling.

**Review point** · Compare inode and device together. Different file systems can reuse the same inode number.

**Knowledge check** · When is an unlinked file’s space reclaimed?

<details>
<summary>Check your answer</summary>

Once its final link and open references are gone.

</details>

## Lesson 01-5

### Descriptors and pipelines

**A2** · [Guided lab](../../labs/01.md#lab-01-5) · [Practice pair](../../practice-exercises/tasks.md#pair-01-5)

Each process has a descriptor table. Descriptors 0, 1 and 2 normally represent input, output and errors. Bash opens destinations before launching commands. A pipe connects the first program’s output to the second program’s input.

**Operator assignment** · Keep a sorted customer list separate from missing-file messages.

**Expected evidence** · Expect two ali entries and one liz. The good file contains three lines and errors normally contains one.

**Review point** · Count error records in a separate file. A successful final filter can conceal a failed producer.

**Knowledge check** · Why does 2>&1 come after the output redirect?

<details>
<summary>Check your answer</summary>

It duplicates the current destination of descriptor 1 at that point.

</details>

## References

- [Linux system calls and manual pages](https://man7.org/linux/man-pages/)
- [RHEL 10 documentation library](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10)
- [GNU Coreutils manual](https://www.gnu.org/software/coreutils/manual/coreutils.html)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
