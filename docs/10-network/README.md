# 10 · Addressing, resolution and SSH

[Home](../../README.md) · [Syllabus](../../SYLLABUS.md) · [Labs](../../labs/10.md) · [Command guide](../../CHEAT-SHEET.md)

Build a private dual-stack link, resolve a peer and transfer data using a verified identity.

## Learning objectives and lessons

- [10-1 · Persistent dual-stack profiles](#lesson-10-1) · [Lab](../../labs/10.md#lab-10-1)
- [10-2 · Hostname and resolver decisions](#lesson-10-2) · [Lab](../../labs/10.md#lab-10-2)
- [10-3 · SSH server and remote shell](#lesson-10-3) · [Lab](../../labs/10.md#lab-10-3)
- [10-4 · SSH key authentication](#lesson-10-4) · [Lab](../../labs/10.md#lab-10-4)
- [10-5 · Authenticated file transfer](#lesson-10-5) · [Lab](../../labs/10.md#lab-10-5)

## Lesson 10-1

### Persistent dual-stack profiles

**H1 H3** · [Guided lab](../../labs/10.md#lab-10-1) · [Practice pair](../../practice-exercises/tasks.md#pair-10-1)

NetworkManager stores settings in connection profiles and activates them on interfaces. An address and prefix create an on-link route. A gateway carries off-link traffic. The private link here has no default route so package access can continue through NAT.

**Operator assignment** · Connect node1 and node2 on an isolated subnet without replacing the management route.

**Expected evidence** · The service link uses study. Both peer addresses should respond when ICMP is permitted. The management path remains separate.

**Review point** · Check both address families and verify the default route still uses the management link.

**Knowledge check** · What does never-default protect?

<details>
<summary>Check your answer</summary>

It prevents the isolated profile from supplying the default route.

</details>

## Lesson 10-2

### Hostname and resolver decisions

**H2** · [Guided lab](../../labs/10.md#lab-10-2) · [Practice pair](../../practice-exercises/tasks.md#pair-10-2)

The kernel has a hostname. Name Service Switch chooses sources for application lookups using /etc/nsswitch.conf. The local hosts file can answer without DNS. NetworkManager normally manages per-profile DNS settings.

**Operator assignment** · Give the training nodes stable names, then show which service actually supplies an answer.

**Expected evidence** · The lookup returns 192.168.77.12. After restart the hostname and short alias should still resolve. A hosts-file result alone cannot prove a DNS server works.

**Review point** · Test an application lookup separately from a direct DNS query.

**Knowledge check** · Why can getent succeed while dig fails?

<details>
<summary>Check your answer</summary>

A local source can answer before DNS is attempted.

</details>

## Lesson 10-3

### SSH server and remote shell

**A4 D9 H3** · [Guided lab](../../labs/10.md#lab-10-3) · [Practice pair](../../practice-exercises/tasks.md#pair-10-3)

SSH negotiates a protected transport, authenticates the remote host and then authenticates the user. The server host key lets the client recognize the right peer. The known_hosts file records that decision.

**Operator assignment** · Establish an administrative connection and check the host fingerprint independently.

**Expected evidence** · Expect the peer hostname and student. A changed host key needs independent verification before accepting any replacement.

**Review point** · Verify the remote fingerprint independently. A working TCP connection alone cannot identify the server.

**Knowledge check** · Which key identifies the server?

<details>
<summary>Check your answer</summary>

The SSH host public key, distinct from the user’s login key.

</details>

## Lesson 10-4

### SSH key authentication

**J3 A4** · [Guided lab](../../labs/10.md#lab-10-4) · [Practice pair](../../practice-exercises/tasks.md#pair-10-4)

A client proves possession of a private key by signing authentication data. The server checks the matching public key against authorized_keys and its access policy. The private file remains on the client.

**Operator assignment** · Give the student an individually revocable key and prove the server accepts public key authentication.

**Expected evidence** · The server returns student. Reboot node2 and repeat the command. Keep the original login method until the test succeeds.

**Review point** · Disallow password fallback in the test. A local passphrase prompt is expected for a protected key.

**Knowledge check** · Why use a dedicated key name?

<details>
<summary>Check your answer</summary>

It prevents accidental replacement of an existing key and makes revocation precise.

</details>

## Lesson 10-5

### Authenticated file transfer

**D10** · [Guided lab](../../labs/10.md#lab-10-5) · [Practice pair](../../practice-exercises/tasks.md#pair-10-5)

SCP uses SSH for transport and modern implementations normally transfer through SFTP. Source and destination syntax decide the direction. A digest comparison checks that the intended bytes arrived.

**Operator assignment** · Hand over a small release report and verify the returned file.

**Expected evidence** · All three hashes match. The comparison prints matched.

**Review point** · Compare a digest at each end. A successful transfer can still deliver the wrong file.

**Knowledge check** · Does transport encryption validate the chosen file?

<details>
<summary>Check your answer</summary>

No. Check the path, intended version and content digest separately.

</details>

## References

- [NetworkManager and addressing](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_managing_networking/index)
- [OpenSSH](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/securing_networks/using-secure-communications-between-two-systems-with-openssh)

[Review the next topic](../../SYLLABUS.md) · [Check your progress](../../EXAM-OBJECTIVES.md)
