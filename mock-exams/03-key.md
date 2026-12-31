# Solution 03 · Private application rollout

[Question paper](03.md) · [Scoring rules](README.md)

One implementation follows. Read each check before typing. Commands marked by host or reboot comments belong in different console sessions. Do not paste whole blocks. Stop on identity or device mismatches. Re-export `GUIDE` after reconnecting if needed.

## Task 1

Create the node1 study profile with 192.168.77.11/24 and fd77:77::11/64 and no default routes.

Manual prefixes provide connected routes. NAT must remain the only default IPv4 route.

```bash
sudo nmcli con add type ethernet ifname enp2s0 con-name study ipv4.method manual ipv4.addresses 192.168.77.11/24 ipv4.never-default yes ipv6.method manual ipv6.addresses fd77:77::11/64 ipv6.never-default yes connection.autoconnect yes
sudo nmcli con up study
ip route
```

## Task 2

Configure node2 with the corresponding .12 and ::12 addresses. Verify IPv6 reachability to node1.

Confirm a response or establish the ICMP policy before continuing. Both guests must retain their NAT paths.

```bash
sudo nmcli con add type ethernet ifname enp2s0 con-name study ipv4.method manual ipv4.addresses 192.168.77.12/24 ipv4.never-default yes ipv6.method manual ipv6.addresses fd77:77::12/64 ipv6.never-default yes connection.autoconnect yes
sudo nmcli con up study
ping -6 -c 2 fd77:77::11
```

## Task 3

Assign node2.lab.test on the server. Give node1 a permanent local entry for that name and alias node2.

The lookup must return .12. Verify the hostname separately on the server.

```bash
sudo hostnamectl set-hostname node2.lab.test
# On node1, add only if absent and without a conflicting entry.
grep node2 /etc/hosts
echo '192.168.77.12 node2.lab.test node2' | sudo tee -a /etc/hosts
getent ahostsv4 node2
```

## Task 4

On node2 put study in the internal zone and allow SSH now and at startup.

Confirm only the intended interface uses internal. An already-enabled warning is harmless after checking the existing state.

```bash
sudo systemctl enable --now firewalld
sudo firewall-cmd --zone=internal --add-service=ssh
sudo firewall-cmd --permanent --zone=internal --add-service=ssh
sudo nmcli con mod study connection.zone internal
sudo nmcli con up study
sudo firewall-cmd --get-active-zones
```

## Task 5

Start and enable OpenSSH on node2. Verify the host key independently from node1.

Require a matching fingerprint and node2.lab.test. Stop on a mismatch.

```bash
sudo sshd -t
sudo systemctl enable --now sshd
sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
# On node1 compare the exact fingerprint before accepting.
ssh -o HostKeyAlgorithms=ssh-ed25519 student@node2.lab.test hostname
```

## Task 6

Authorize a new dedicated passphrase-protected study_ops user key from node1 to student on node2.

Refuse overwrite. Only the public key moves. Expect student without remote password fallback.

```bash
ssh-keygen -t ed25519 -f ~/.ssh/study_ops
ssh-copy-id -i ~/.ssh/study_ops.pub student@node2.lab.test
ssh -i ~/.ssh/study_ops -o IdentitiesOnly=yes -o PreferredAuthentications=publickey student@node2.lab.test id -un
```

## Task 7

From node1 securely transfer a file called state.txt containing ready to the same student's empty home path on node2.

Only copy after a successful absence check. Both digests must be equal.

```bash
echo ready > state.txt
ssh student@node2.lab.test 'test ! -e state.txt'
scp -i ~/.ssh/study_ops state.txt student@node2.lab.test:state.txt
sha256sum state.txt
ssh student@node2.lab.test sha256sum state.txt
```

## Task 8

On node2 publish the file under the default Apache root. Enable the service and test locally.

A local ready response proves the document and listener. Keep SELinux enforcing.

```bash
sudo install -m 0644 ~/state.txt /var/www/html/state.txt
sudo restorecon /var/www/html/state.txt
sudo apachectl configtest
sudo systemctl enable --now httpd
curl -fsS http://localhost/state.txt
```

## Task 9

Permit HTTP only through the study zone. Check both runtime and saved views then test from node1.

Expect yes twice and ready. Check that no other active zone on this fresh guest has the HTTP service or an equivalent broad port rule.

```bash
sudo firewall-cmd --zone=internal --add-service=http
sudo firewall-cmd --permanent --zone=internal --add-service=http
sudo firewall-cmd --zone=internal --query-service=http
sudo firewall-cmd --permanent --zone=internal --query-service=http
# On node1
curl --max-time 5 -fsS http://node2.lab.test/state.txt
```

## Task 10

On node2 serve a second local-only page from /srv/labweb at /study/ using a persistent SELinux mapping.

Require staff locally. The provided alias enforces local access. A mapping alone would leave the existing inode unchanged.

```bash
sudo mkdir /srv/labweb
echo staff | sudo tee /srv/labweb/index.html
sudo semanage fcontext -a -t httpd_sys_content_t '/srv/labweb(/.*)?'
sudo restorecon -Rv /srv/labweb
sudo install -m644 "$GUIDE/configurations/site.conf" /etc/httpd/conf.d/lab-site.conf
sudo apachectl configtest && sudo systemctl reload httpd
curl -fsS http://localhost/study/
```

## Task 11

Prove the local-only path is inaccessible over the private link and the other resource remains available.

Run from node1. Expect 403 for the local-only path, followed by ready. A timeout fails this test because it proves no application decision.

```bash
curl -sS -o /dev/null -w '%{http_code}\n' http://node2.lab.test/study/
curl -fsS http://node2.lab.test/state.txt
```

## Task 12

Reboot both guests from their consoles and verify network, policy, application and login state.

Require Enforcing, active services, correct labeling, peer reachability, the expected page and a key-authenticated session.

```bash
sudo systemctl reboot
# After both return, on node2
getenforce
systemctl is-active firewalld httpd sshd
matchpathcon -V /srv/labweb/index.html
# On node1
ping -6 -c 2 fd77:77::12
curl -fsS http://node2.lab.test/state.txt
ssh -i ~/.ssh/study_ops -o PreferredAuthentications=publickey student@node2.lab.test hostname
```

## Reset

Keep only non-sensitive observations outside the lab. Power off and restore the original guest checkpoint, including all training disks and both guests where applicable. Check the baseline before the next attempt.
