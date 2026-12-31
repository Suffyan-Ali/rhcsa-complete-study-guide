# Verification and limitations

[Home](README.md) · [Workflow](.github/workflows/validate.yml) · [Live checks](https://github.com/Suffyan-Ali/rhcsa-complete-study-guide/actions) · [Lab setup](SETUP.md)

## What the tests establish

| Check | Evidence and boundary |
| --- | --- |
| Coverage | The validator checks IDs against the 62-entry inventory, matching lesson IDs, exercise numbering, unique prompts, mock keys and internal destinations. Source meaning needs human review against [EX200](REFERENCES.md). |
| Shell | Bash parses all fenced Bash examples without executing them. ShellCheck covers the four standalone shell scripts. Interactive commands and privilege transitions require a guest. |
| Runtime sample | The unprivileged smoke suite checks report arguments, error paths, two rejected unsafe parameter combinations, mode bits, links, regexes, pipelines and stream separation. Archive round trips run when tar and both compressors exist. Look for SKIP in the job log. |
| Configuration | systemd-analyze checks the two units. Additional assertions inspect repository trust settings, journal storage, scheduling, export scope, maps and web restrictions. The remaining checks are semantic spot checks, not native daemon acceptance tests. |
| Presentation | Markdown lint, internal links, XML parsing and Mermaid parsing catch structural errors. Diagram syntax alone says nothing about topology correctness. |
| Sensitive content | Review staged files and run pattern checks for common tokens and key headers. No pattern scan guarantees the absence of sensitive data. |

## Local execution record

In addition to the smoke suite, ten selected lab command sequences were run in fresh temporary directories on Debian 13. Output checks passed for the following samples.

| Lab | Observed evidence |
| --- | --- |
| 01-1, 01-4, 01-5 | Memory and namespace output, surviving hard link and dangling symlink, distinct normal and error counts |
| 02-1 through 02-5 | Anchored matches, three identical file digests, expected argument errors, loop output with a spaced path, verified restore and different versions |
| 04-2, 06-1 | Modes 640, 750 and 600, plus Bash status 143 from ending the private test child |

These are selected command checks. They do not certify a complete RHEL lab or all exercises. The local preparation environment was Debian 13 without KVM or a RHEL system manager. Local checks used disposable files, read-only inspection and invalid inputs. The workflow also runs the user-space sample in the Red Hat UBI 10 standard container and records its image digest. Consult the run for the exact commit before citing a result. UBI is a container user space. It cannot establish guest boot, kernel, package subscription, SELinux enforcement, NFS, firewalld or recovery behavior.

**Full-guest validation remains open.** No full lab, mock exam, destructive path or persistence result is claimed as executed on a booted RHEL 10 VM. Lab results describe expected observations. Repeat each applicable row below on your specific release.

## Reproduce the checks

Use a fresh checkout on a Linux review machine with Bash, Python 3.10 or newer, ShellCheck, systemd tools, Node.js 22 and npm. The documentation packages are installed outside the checkout. Inspect remote dependencies before use. Run from the repository root.

```bash
python3 scripts/validate.py
for file in scripts/*.sh; do bash -n "$file"; done
shellcheck scripts/*.sh
systemd-analyze verify configurations/lab-pulse.{service,timer}
bash scripts/smoke.sh
dir=$(mktemp -d)
npm install --prefix "$dir" --ignore-scripts --no-audit --no-fund markdownlint-cli2@0.18.1 mermaid@11.12.2 jsdom@26.1.0
"$dir/node_modules/.bin/markdownlint-cli2" "**/*.md"
cp scripts/diagrams.mjs "$dir/"
node "$dir/diagrams.mjs"
```

Inspect each exit status. The workflow has read-only repository access, does not persist checkout credentials and performs no publishing. The UBI step mounts the checkout read-only, drops capabilities, disables networking for the test itself and uses temporary working space.

## Persistence matrix

Before reboot, record `cat /proc/sys/kernel/random/boot_id` and the tested output. Validate all modified settings. Use the **guest console** for `sudo systemctl reboot`. Confirm a changed boot ID, sign in normally and run the post-checks without starting, remounting or reapplying anything. For a two-host test, start dependencies first. Capture a failed state before fixing it.

| Area | Before restart | After restart |
| --- | --- | --- |
| Accounts and access | Record UID, group names, password aging, ACL and permitted sudo command. | Open a fresh login. Check id, chage -l, getfacl, an allowed read and a denied write. Verify sudo -l under that identity. |
| Software | Record package version, enabled sources and user-scoped remote. | Check rpm -q, dnf repolist --all and flatpak remotes --user. The temporary DVD mount should be absent. |
| Profiles and logs | Record tuned-adm active and a unique logger tag. | Repeat the profile query and find the tag with journalctl -b -1. |
| Boot and units | Record default target, chosen kernel, service and timer state. | Compare /proc/cmdline, systemctl get-default, is-enabled, is-active, --failed and fresh service output. A temporary boot override should vanish. |
| Block storage | Confirm findmnt --verify, active types, UUIDs, swap, free extents and content hashes. | Run findmnt for both targets, swapon --show, lvs, df -hT and a new digest comparison. |
| Network and SSH | Record resolver output, routes, addresses and verified host fingerprint. | Check both IP families, the saved zone, getent and a public-key-only login from the peer. |
| HTTP and SELinux | Syntax check, enforcing, live and permanent firewall queries, port and file mappings. | Compare local and remote responses, getenforce, matchpathcon, listeners and getsebool. Inspect recent AVCs. |
| Scheduling and time | Store an observed trigger, next deadline, clock state and selected source. | Require a new output after boot, chronyc tracking, selected source and a next timer activation. Completed at jobs must not repeat. |
| Remote storage | Record exportfs -v and successful client access. | Confirm the server export first. Trigger the client map and inspect findmnt -T for the actual NFS source. |

## Evidence record

For each run keep the release, date, commit, lab ID, guest role, checkpoint, changed state, expected outcome, observed outcome, boot evidence and final cleanup. Use **pass**, **fail** or **unverified**. Redact host identities, subscription details and private data before sharing. When a check fails, preserve the observation, record the repair and repeat on a fresh checkpoint.
