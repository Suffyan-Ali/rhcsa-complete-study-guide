# Solution 04 · Workstation maintenance

[Question paper](04.md) · [Scoring rules](README.md)

One implementation follows. Read each check before typing. Commands marked by host or reboot comments belong in different console sessions. Do not paste whole blocks. Stop on identity or device mismatches. Re-export `GUIDE` after reconnecting if needed.

## Task 1

Mount the DVD read-only at /mnt/rhel. Register its BaseOS and AppStream paths as disabled signed-package sources.

Require both metadata files and a successful isolated cache build. The supplied file keeps package signature checks on.

```bash
sudo mkdir -p /mnt/rhel
sudo mount -o ro /dev/sr0 /mnt/rhel
ls /mnt/rhel/{BaseOS,AppStream}/repodata/repomd.xml
sudo install -m644 "$GUIDE/configurations/lab.repo" /etc/yum.repos.d/lab.repo
sudo dnf --disablerepo='*' --enablerepo='lab-*' makecache
```

## Task 2

Use only the DVD to inspect the available tar version. Unmount it and prove normal sources remain usable.

Read the lab source ID alongside the available version. Disabled media must not be necessary for the next task.

```bash
sudo dnf --disablerepo='*' --enablerepo='lab-*' list --showduplicates tar
sudo umount /mnt/rhel
sudo dnf repolist
```

## Task 3

Acquire tree from the approved remote source, verify the downloaded package and install the local file.

Proceed only when the expected source and package signatures are verified. Expect tree to own the binary.

```bash
mkdir packages
sudo dnf download --destdir "$PWD/packages" tree
rpmkeys --checksig packages/*.rpm
sudo dnf install ./packages/*.rpm
rpm -qf /usr/bin/tree
```

## Task 4

Verify tree files, remove the training package, then request any approved tar update.

Review both transaction plans. Missing tree is intentional. No tar update is also a valid outcome if already current.

```bash
rpm -V tree
sudo dnf remove tree
rpm -q tree
sudo dnf upgrade tar
rpm -q tar
```

## Task 5

Set up a user-only Flatpak remote named lab-apps and inspect the Calculator application metadata.

Require an approved source and the correct application ID under the student's account.

```bash
sudo dnf install flatpak
flatpak remote-add --user lab-apps https://flathub.org/repo/flathub.flatpakrepo
flatpak remote-info --user lab-apps org.gnome.Calculator
```

## Task 6

Install Calculator for the current user, review its permissions and retire it without changing system installations.

Check the permission report before removal. Only the student application should disappear. Runtime dependencies may remain.

```bash
flatpak install --user lab-apps org.gnome.Calculator
flatpak info --user --show-permissions org.gnome.Calculator
flatpak uninstall --user org.gnome.Calculator
flatpak list --user --app
```

## Task 7

Configure chronyd to use an approved source and demonstrate synchronization.

Retain valid existing sources. In this authorized public lab add “pool pool.ntp.org iburst” once if no approved source exists. Wait for a selected source and a normal leap status before scoring.

```bash
sudo cp -a /etc/chrony.conf /root/clock.before
grep -E '^(server|pool)' /etc/chrony.conf
sudoedit /etc/chrony.conf
sudo systemctl enable chronyd
sudo systemctl restart chronyd
chronyc sources -v
chronyc tracking
```

## Task 8

Select the balanced TuneD profile and record a short performance baseline.

Record the original profile and confirm balanced exists before switching. Compare the last three samples. If another manager owns profiles, stop and restore the isolated prerequisite.

```bash
sudo dnf install tuned
sudo systemctl enable --now tuned
tuned-adm active
tuned-adm list
sudo tuned-adm profile balanced
sudo tuned-adm verify
vmstat 1 4
```

## Task 9

Install a least-privilege heartbeat service and a persistent calendar timer. Verify that the timer starts at boot.

The supplied service runs as a dynamic user. After the next minute expect study-heartbeat in its journal. Enable the timer, not the static service.

```bash
sudo install -m644 "$GUIDE"/configurations/lab-pulse.{service,timer} /etc/systemd/system/
sudo systemd-analyze verify /etc/systemd/system/lab-pulse.{service,timer}
sudo systemctl daemon-reload
sudo systemctl enable --now lab-pulse.timer
systemctl list-timers --all lab-pulse.timer
```

## Task 10

Schedule one independent timestamp to ~/desk.once two minutes from now. Confirm execution.

The job should leave the queue and write one timestamp. Confirm completion before restart.

```bash
sudo systemctl enable --now atd
echo '/usr/bin/date -Is > "$HOME/desk.once"' | at now + 2 minutes
atq
# Wait three minutes.
cat ~/desk.once
atq
```

## Task 11

Apply lab.marker=desk to just the default kernel. Record its exact path for removal.

Inspect the existing arguments first. Keep an unmodified fallback entry. The new value is saved, not active yet.

```bash
sudo grubby --default-kernel > ~/desk.kernel
sudo grubby --info=DEFAULT
sudo grubby --update-kernel="$(cat ~/desk.kernel)" --args=lab.marker=desk
sudo grubby --info=DEFAULT
```

## Task 12

Reboot into the chosen entry. Prove the marker, scheduler and time state. Remove the marker and verify removal on a second boot.

Review the command line from both boots. The marker must appear only on the first. Require a current-boot service record and synchronized time.

```bash
sudo systemctl reboot
# Reconnect and allow time for synchronization and an activation.
grep -F 'lab.marker=desk' /proc/cmdline
systemctl is-enabled lab-pulse.timer
sudo journalctl -b -u lab-pulse.service -n 5
chronyc tracking
sudo grubby --update-kernel="$(cat ~/desk.kernel)" --remove-args=lab.marker=desk
sudo systemctl reboot
# After the second restart
cat /proc/cmdline
```

## Reset

Keep only non-sensitive observations outside the lab. Power off and restore the original guest checkpoint, including all training disks and both guests where applicable. Check the baseline before the next attempt.
