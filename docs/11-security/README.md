# 11 · Firewall and SELinux decisions

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/11.md) · [Command guide](../../CHEAT-SHEET.md)

Separate packet filtering from service binding, Unix permissions and SELinux domain rules. Test both allowed and denied behavior.

## Learning objectives and lessons

- [11-1 · Runtime and permanent firewall rules](#lesson-11-1) · [Lab](../../labs/11.md#lab-11-1)
- [11-2 · Enforcement and contexts](#lesson-11-2) · [Lab](../../labs/11.md#lab-11-2)
- [11-3 · Durable file labels](#lesson-11-3) · [Lab](../../labs/11.md#lab-11-3)
- [11-4 · Authorize a nonstandard listener](#lesson-11-4) · [Lab](../../labs/11.md#lab-11-4)
- [11-5 · SELinux Boolean decisions](#lesson-11-5) · [Lab](../../labs/11.md#lab-11-5)

## Lesson 11-1

### Runtime and permanent firewall rules

**H4 J1** · [Guided lab](../../labs/11.md#lab-11-1) · [Practice pair](../../practice-exercises/tasks.md#pair-11-1)

Firewalld assigns traffic to zones by source or interface. A service groups protocol and port rules. Runtime policy applies now. Permanent settings load on restart. A listening application and an allowed port are independent requirements.

**Operator assignment** · Make a static test page available only through the private practice interface on a fresh VM with the public zone’s HTTP service initially closed.

**Expected evidence** · The private zone reports yes and an allowed request returns served. Inspect other active zones for unexpected HTTP access.

**Review point** · Test from the peer through the intended interface. A localhost response says little about the inbound rule.

**Knowledge check** · What can a reload discard?

<details>
<summary>Check your answer</summary>

Runtime-only changes not present in permanent configuration.

</details>

## Lesson 11-2

### Enforcement and contexts

**J4 J5** · [Guided lab](../../labs/11.md#lab-11-2) · [Practice pair](../../practice-exercises/tasks.md#pair-11-2)

SELinux checks a source domain, target type, object class and requested action against policy. Unix permissions still apply. Contexts include user, role, type and level. Permissive mode logs policy denials instead of enforcing them.

**Operator assignment** · Inspect the web service domain and its content type. Practise a brief controlled mode transition in a disconnected guest and finish enforcing.

**Expected evidence** · Expect Permissive briefly, then Enforcing. The configuration should also specify enforcing. Reboot and confirm getenforce before reconnecting the guest.

**Review point** · Verify Enforcing at the end even if the temporary test fails.

**Knowledge check** · Why compare process and file types?

<details>
<summary>Check your answer</summary>

The decision depends on how a source domain can interact with a target type.

</details>

## Lesson 11-3

### Durable file labels

**J5 J6** · [Guided lab](../../labs/11.md#lab-11-3) · [Practice pair](../../practice-exercises/tasks.md#pair-11-3)

File context rules describe expected labels by path. The current type is stored in an extended attribute. A move within a file system can preserve the old inode and label. A permanent rule plus restorecon aligns the two.

**Operator assignment** · Serve a dedicated read-only directory without disabling SELinux or granting web write privileges.

**Expected evidence** · The content type matches httpd_sys_content_t and curl prints site ready. Recheck after another restorecon and reboot.

**Review point** · Check the policy mapping and the current inode label separately. Moving a file can preserve its old label.

**Knowledge check** · Why is chcon alone fragile?

<details>
<summary>Check your answer</summary>

A future relabel can replace the temporary attribute from the default rule.

</details>

## Lesson 11-4

### Authorize a nonstandard listener

**J7** · [Guided lab](../../labs/11.md#lab-11-4) · [Practice pair](../../practice-exercises/tasks.md#pair-11-4)

SELinux port types describe which domains may bind a protocol and port. A firewall rule controls packet delivery, while a service configuration creates the socket. A valid port type alone does not expose a service.

**Operator assignment** · Add a local-only HTTP listener and prove the service binds it after restart.

**Expected evidence** · Expect bound and a loopback socket. Verify again after boot. The client on the other guest should have no network path to this loopback listener.

**Review point** · Confirm a listener on the exact socket. Adding a port type does not start a process.

**Knowledge check** · Does adding an SELinux mapping open the firewall?

<details>
<summary>Check your answer</summary>

No. These are separate controls.

</details>

## Lesson 11-5

### SELinux Boolean decisions

**J8** · [Guided lab](../../labs/11.md#lab-11-5) · [Practice pair](../../practice-exercises/tasks.md#pair-11-5)

A Boolean switches a policy-defined family of rules. It can affect every process in the applicable domains. Persistent values survive reboots. Prefer a precise label or existing narrower rule when it addresses the real problem.

**Operator assignment** · A proposed reverse proxy needs outbound connectivity. Evaluate the effect and lifecycle of a Boolean in an isolated test VM with no real traffic.

**Expected evidence** · Expect on after the controlled reboot, then off after rollback. This verifies policy state only, not a functioning proxy.

**Review point** · Read the Boolean’s scope before applying -P. Verify the stored outcome after a restart.

**Knowledge check** · What does -P change?

<details>
<summary>Check your answer</summary>

It commits the setting to the persistent policy store as well as the running system.

</details>

## References

- [Firewalld zones and services](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_firewalls_and_packet_filters/using-and-configuring-firewalld)
- [SELinux policy and labels](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/using_selinux/index)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
