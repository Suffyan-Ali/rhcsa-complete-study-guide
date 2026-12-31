# Linux architecture atlas

[Home](../README.md) · [Lab setup](../SETUP.md) · [Incident handbook](../TROUBLESHOOTING.md)

## 1. A read from user space

```mermaid
flowchart TD
    A["Application"] -->|"openat"| B["Kernel VFS"]
    B --> C["Resolve directory entries"]
    C --> D{"Access allowed?"}
    D -->|No| E["Permission error"]
    D -->|Yes| F["Open file description"]
    F --> G["Process descriptor"]
    G -->|read| H{"Cached page?"}
    H -->|Hit| I["Return bytes"]
    H -->|Miss| J["File system reads storage"]
    J --> I
```

A pathname lookup walks directory entries. A regular file's inode carries metadata and identifies its data within one file system. The descriptor is a small process-local index. Duplicated descriptors can share an open description and offset. Unlinking the last name need not end the lifetime of an open file. [Observe this with descriptor 8](../labs/09.md#lab-09-5).

## 2. A process from launch to exit

```mermaid
stateDiagram-v2
    [*] --> Runnable: fork
    Runnable --> Running: dispatch
    Running --> Running: exec replaces image
    Running --> Waiting: blocking read
    Waiting --> Runnable: data ready
    Running --> Runnable: preempted
    Running --> Stopped: stop signal
    Stopped --> Runnable: continue
    Running --> Zombie: exit
    Zombie --> [*]: parent waits
```

These are conceptual states. Linux can show running and runnable tasks together as R. A zombie retains exit information and cannot be fixed by another termination signal. Find the parent. [Observe a job and signal only your own child](../labs/06.md#lab-06-2).

## 3. Memory pressure and isolation

```mermaid
flowchart TD
    P["Process virtual address"] --> Q{"Mapping present?"}
    Q -->|Yes| R["Access resident page"]
    Q -->|No| S["Page fault handler"]
    S --> T{"Valid mapping?"}
    T -->|No| U["Signal process"]
    T -->|Yes| V["Allocate or fetch page"]
    V --> W{"Memory charge possible?"}
    W -->|Yes| R
    W -->|Pressure| X["Reclaim and retry"]
    X -->|Recovered| R
    X -->|Exhausted| Y["Allocation failure or OOM handling"]
```

This simplified demand-paging path omits copy-on-write and protection faults. A process can hit a cgroup limit while the guest has available RAM. On cgroup v2 read `/proc/self/cgroup`, find its path under `/sys/fs/cgroup` and compare `memory.current`, `memory.max` and `memory.events` there where available. The value `max` means that level has no fixed cap. Check ancestor limits too. Namespaces change views such as PID lists or mounts. They do not impose a memory budget. [Compare namespace identities](../labs/01.md#lab-01-1).

## 4. Boot and unit activation

```mermaid
flowchart TD
    A["Firmware"] --> B["GRUB and selected entry"]
    B --> C["Kernel and initramfs"]
    C --> D{"Root device ready?"}
    D -->|No| E["Early recovery"]
    D -->|Yes| F["Switch to installed root"]
    F --> G["Systemd system manager"]
    G --> H["Generated mount units"]
    G --> I["Enabled services"]
    H --> J{"Required jobs succeed?"}
    I --> J
    J -->|Yes| K["Target reached"]
    J -->|No| L["Inspect failed dependency"]
```

A target groups work. A Requires dependency can pull a unit in and After orders jobs that are already part of the transaction. Neither alone expresses both ideas. A wanted service can fail while a target is reached. Compare `systemctl --failed` with `systemd-analyze critical-chain`. [Test a one-boot target](../labs/07.md#lab-07-3).

## 5. Physical capacity and mounted space

```mermaid
flowchart TD
    A["TRAIN-A virtual disk"] --> B["LVM physical volume"]
    B --> C["vgstudy extent pool"]
    C --> D["data LV"]
    C --> E["records LV"]
    C --> F["lab_swap LV"]
    C --> G["Unallocated extents"]
    D --> H["XFS by UUID"]
    E --> I["ext4 by label"]
    F --> J["Kernel swap"]
    H --> K["/srv/labdata"]
    I --> L["/srv/records"]
```

Read from top to bottom. Increasing a virtual disk may still require a partition adjustment and PV resize. Free extents allow LV growth, and only the correct file system grow operation exposes that capacity to applications. [Measure at both layers](../labs/09.md#lab-09-4).

## 6. Network path and trust boundaries

```mermaid
flowchart TD
    A["Ubuntu KVM host"] --> B["NAT for packages"]
    A --> C["Isolated study bridge"]
    B --> D["node1 management"]
    B --> E["node2 management"]
    F["node1 resolver"] --> G["Client route and source"]
    G --> C
    C --> H["node2 study interface"]
    H --> I{"Zone permits service?"}
    I -->|No| J["Drop or reject"]
    I -->|Yes| K{"Matching listener?"}
    K -->|No| L["Connection refused"]
    K -->|Yes| M["Application policy"]
```

This is a diagnostic model. A name can resolve to the management IP even though the correct firewall rule is on the private interface. Resolve, determine the route, check the zone, then compare the listener with the chosen destination. [Build the private link](../labs/10.md#lab-10-1).

## 7. Login and authorization

```mermaid
sequenceDiagram
    participant C as SSH client
    participant S as OpenSSH server
    participant A as Identity and PAM
    participant K as Kernel
    C->>S: Negotiate transport
    S-->>C: Prove host key
    C->>C: Compare trusted fingerprint
    C->>S: Offer user key and proof
    S->>A: Resolve account and check policy
    A-->>S: Account and session decision
    alt Access approved
        S->>K: Establish credentials and session
        K-->>C: Session through server
    else Denied
        S-->>C: Login refused
    end
```

Name Service Switch resolves identities. With the standard PAM integration, account and session rules can still apply after a valid user key. SSH verifies the user signature. A successful login creates a process with user and group credentials. Sudo makes a separate command-level authorization decision. [Test the identity](../labs/10.md#lab-10-4).

## 8. SELinux file access

```mermaid
flowchart TD
    A["httpd requests index file"] --> B{"Path and Unix access pass?"}
    B -->|No| C["Check parent traversal and ACL"]
    B -->|Yes| D["Source domain and target type"]
    D --> E{"Policy allows class and action?"}
    E -->|Yes| F["Continue to application checks"]
    E -->|No| G{"Enforcing?"}
    G -->|Yes| H["Deny and inspect audit evidence"]
    G -->|No| I["Permit with possible audit record"]
    H --> J{"Expected label matches?"}
    J -->|No| K["Restore intended context"]
    J -->|Yes| L["Review intended policy and design"]
```

Use this as a diagnostic order, not a literal trace of all kernel hooks. The access vector cache remembers policy decisions. Absence of an AVC record alone cannot rule out a policy problem. A permanent path mapping describes the expected label. Applying it updates the actual file. [Check a nonstandard web root](../labs/11.md#lab-11-3).

## 9. On-demand remote storage

```mermaid
sequenceDiagram
    participant P as Reader
    participant A as Autofs
    participant K as NFS client
    participant S as NFS server
    P->>A: Look up manual under shares
    A->>A: Resolve key and mount options
    A->>K: Request read-only mount
    K->>S: Request exported path
    alt Export and access match
        S-->>K: Return file handle
        K-->>P: Read guide
        A->>K: Expire when idle and unused
    else Server unreachable or denied
        K-->>A: Timeout or access error
        A-->>P: Lookup fails
    end
```

The autofs parent can exist while the child is absent. A process with its working directory below the child can prevent expiry. Avoid repeated directory listings during the idle interval. [Trace an automount](../labs/12.md#lab-12-5).
