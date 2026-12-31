# Configuration reference

[Home](../README.md) · [Command guide](../CHEAT-SHEET.md) · [Testing](../TESTING.md)

These nine files are deliberately scoped to the study guests. Inspect them before installation and stop if an existing path or setting would be overwritten. The linked lab includes activation, expected evidence and rollback.

| Supplied file | Where it belongs | What matters | Exercise |
| --- | --- | --- | --- |
| [lab.repo](lab.repo) | /etc/yum.repos.d/lab.repo | Separate BaseOS and AppStream sources point at the mounted DVD. Disabled by default, package signatures required. | [05-2](../labs/05.md#lab-05-2) |
| [journal.conf](journal.conf) | /etc/systemd/journald.conf.d/70-lab.conf | Persistent storage with a 128 MiB system journal budget. Verify against a previous boot. | [06-5](../labs/06.md#lab-06-5) |
| [lab-pulse.service](lab-pulse.service) | /etc/systemd/system/lab-pulse.service | A short process emits one line using a temporary identity with a protected home and file system. | [07-2](../labs/07.md#lab-07-2) |
| [site.conf](site.conf) | /etc/httpd/conf.d/lab-site.conf | Maps /study/ to a labeled directory for local requests. Directory indexing and overrides are disabled. | [11-3](../labs/11.md#lab-11-3) |
| [student.cron](student.cron) | Student crontab via crontab command | Explicit shell and path. Five time fields, then a command. Only install into an empty practice table. | [12-1](../labs/12.md#lab-12-1) |
| [lab-pulse.timer](lab-pulse.timer) | /etc/systemd/system/lab-pulse.timer | Once per minute with catch-up after downtime. Enable this timer to invoke its paired service. | [12-2](../labs/12.md#lab-12-2) |
| [lab.exports](lab.exports) | /etc/exports.d/lab.exports on node2 | One authorized IPv4 client. Keep the parentheses adjacent to the address. | [12-4](../labs/12.md#lab-12-4) |
| [study.autofs](study.autofs) | /etc/auto.master.d/study.autofs on node1 | Associates /shares with an indirect map and 60-second idle setting. | [12-5](../labs/12.md#lab-12-5) |
| [auto.study](auto.study) | /etc/auto.study on node1 | The manual key selects the read-only NFSv4 export. | [12-5](../labs/12.md#lab-12-5) |

## High-value system paths

| File or directory | Role and safe interface |
| --- | --- |
| /etc/passwd, /etc/shadow | Account metadata and restricted password state. Use usermod, passwd and chage. Never copy hashes into notes. |
| /etc/group, /etc/gshadow | Group identity and protected administration data. Use group tools and verify with getent. |
| /etc/sudoers.d | Local delegation. Validate files and the complete policy with visudo. |
| /etc/pam.d, /etc/nsswitch.conf | Login service rules and identity lookup order. Respect authselect-managed settings. |
| /etc/profile, ~/.bash_profile, ~/.bashrc | System login settings, personal login settings and interactive Bash settings. Verify how each shell is invoked. |
| /boot/loader/entries, /proc/cmdline | Saved loader entries and running options. Use grubby to manage the exercise entry. |
| /etc/systemd/system, /usr/lib/systemd/system | Administrator definitions and vendor units. Use a local drop-in for overrides and reload the manager. |
| /run/log/journal, /var/log/journal | Volatile and persistent storage locations. Inspect with journalctl. |
| /etc/fstab | Six fields per mount or swap record. Use unique sources, validate the table and test each target independently. |
| /etc/NetworkManager/system-connections | Saved connection profiles may contain secrets. Use nmcli and keep file permissions restricted. |
| /etc/hosts, /etc/resolv.conf | Local name overrides and resolver settings. Inspect the manager before changing DNS. |
| /etc/ssh/sshd_config, ~/.ssh/authorized_keys | Server policy and allowed user public keys. Test syntax and a second login. |
| /etc/firewalld | Local permanent zone definitions. Compare live and saved views with firewall-cmd. |
| /etc/selinux/config, /var/log/audit/audit.log | Boot mode and audit evidence. Use policy tools for local mappings. |
| /etc/chrony.conf | Allowed time sources and options. Verify actual selection after restart. |
| /etc/crontab, /etc/cron.d | System jobs include a username. User tables omit it. |
| /etc/exports.d, /etc/auto.master.d | Server-side permissions and client-side map discovery. Keep these roles distinct. |
