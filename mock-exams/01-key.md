# Solution 01 · Operations handover

[Question paper](01.md) · [Scoring rules](README.md)

One implementation follows. Read each check before typing. Commands marked by host or reboot comments belong in different console sessions. Do not paste whole blocks. Stop on identity or device mismatches. Re-export `GUIDE` after reconnecting if needed.

## Task 1

Create dispatch, add amir with a home and Bash, and preserve existing groups when adding dispatch membership.

The fresh login must include dispatch. The append operation preserves any other supplementary memberships.

```bash
sudo groupadd dispatch
sudo useradd -m -s /bin/bash amir
sudo usermod -aG dispatch amir
sudo -iu amir id
```

## Task 2

Use an interactive password, a maximum age of 45 days and a five-day warning for amir.

Confirm a 45-day maximum and warning of 5. Never put the password in history.

```bash
sudo passwd amir
sudo chage -M 45 -W 5 amir
sudo chage -l amir
```

## Task 3

Create /srv/dispatch with group inheritance, group write and no access for others. Prove group ownership of a new file.

The directory must show 2770 and both objects must show dispatch. Setgid controls group selection.

```bash
sudo mkdir /srv/dispatch
sudo chgrp dispatch /srv/dispatch
sudo chmod 2770 /srv/dispatch
sudo -u amir touch /srv/dispatch/first
sudo stat -c '%a %G' /srv/dispatch /srv/dispatch/first
```

## Task 4

As student, create a new case file with mode 600 using only a creation mask. Store exactly one line saying open.

The subshell limits the mask change. A pre-existing case file would invalidate this test.

```bash
(umask 077 && echo open > case)
stat -c '%a' case
cat case
```

## Task 5

Create events with lines FAIL 42, PASS 12 and FAIL X. Keep only complete FAIL records ending in two digits in errors.

Only FAIL 42 qualifies. Anchors rule out extra columns or suffixes.

```bash
printf 'FAIL 42\nPASS 12\nFAIL X\n' > events
grep -E '^FAIL [0-9]{2}$' events > errors
cat errors
```

## Task 6

Build summary.sh to report matching line counts for each regular input, skipping directories. Test it on events, errors and the current directory.

Expect events 2 and errors 1. This report counts all FAIL prefixes, including malformed ones. The dot must produce no row.

```bash
cat > summary.sh <<'SH'
#!/usr/bin/env bash
for f in "$@"; do
  if [[ -f "$f" ]]; then
    n=$(grep -c '^FAIL ' "$f")
    echo "$f $n"
  fi
done
SH
bash -n summary.sh
bash summary.sh events errors .
```

## Task 7

Archive case, events, errors and summary.sh in a gzip tar. Restore separately and verify the script.

A correct extraction preserves each relative filename and prints identical.

```bash
tar -czf handover.tgz case events errors summary.sh
mkdir check
tar -xzf handover.tgz -C check
cmp summary.sh check/summary.sh && echo identical
```

## Task 8

Enable persistent journals with a 128 MiB cap. Send a marker identifiable as shift-one.

The drop-in controls storage and disk budget. The marker must also be available in the previous boot during the last task.

```bash
sudo install -Dm644 "$GUIDE/configurations/journal.conf" /etc/systemd/journald.conf.d/70-lab.conf
sudo systemctl restart systemd-journald
sudo journalctl --flush
logger -t shift-one received
sudo journalctl -t shift-one -n 1
```

## Task 9

Schedule an ISO timestamp every minute into minute.log as student. Retain it across reboot.

Install only on this empty account. After two minutes inspect the last two lines with tail. A user's table must omit a username column.

```bash
sudo systemctl enable --now crond
crontab -l
crontab "$GUIDE/configurations/student.cron"
crontab -l
```

## Task 10

Start a private 120-second sleeper with a nice adjustment of 6. Capture its PID and end only this job gracefully.

Confirm sleep and your identity before signalling. Bash normally reports 143 for SIGTERM. The saved child PID prevents broad name matching.

```bash
nice -n 6 sleep 120 &
p=$!
ps -p "$p" -o pid,user,ni,comm
kill -TERM "$p"
wait "$p" || echo "$?"
```

## Task 11

Choose a text-mode default and enable the SSH server for future boots.

Validate the daemon first. The default is saved for the next start. Keep an independent console open.

```bash
sudo sshd -t
sudo systemctl enable --now sshd
sudo systemctl set-default multi-user.target
systemctl get-default
```

## Task 12

Restart and prove journal history, scheduler activity, identity, directory mode, default target and SSH availability.

Compare both timestamps to the current boot. The previous marker must read received. Require active services and the expected group and mode.

```bash
sudo systemctl reboot
# Reconnect at the console and allow two minutes.
sudo journalctl -b -1 -t shift-one
tail -2 ~/minute.log
id amir
stat -c '%a %G' /srv/dispatch
systemctl get-default
systemctl is-active sshd crond
```

## Reset

Keep only non-sensitive observations outside the lab. Power off and restore the original guest checkpoint, including all training disks and both guests where applicable. Check the baseline before the next attempt.
