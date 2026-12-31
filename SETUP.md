# Build the Ubuntu and RHEL lab

[Home](README.md) · [Lab order](STUDY-ROADMAP.md) · [Verification](TESTING.md) · [References](REFERENCES.md)

## 1. Establish the safety boundary

The Ubuntu laptop runs the hypervisor. All course administration, including packages after this setup, happens inside disposable guests. Use local virtual disks, NAT and a private network. Do not bridge onto a workplace network, share a real data disk or forward ports. Make a separate backup of anything valuable before changing the host. If space is tight, run only node1 until module 10.

Example budget for **each guest** is two virtual CPUs, 4 GiB RAM and a 40 GiB OS image. Leave enough host RAM and disk space for Ubuntu, snapshots, both guests and two extra 8 GiB practice images. GNOME and Flatpak benefit from extra memory. These are lab choices. On x86 use a host and guest CPU model compatible with RHEL 10's x86-64-v3 baseline. Enable hardware virtualization in firmware.

## 2. Ubuntu host only

On a supported Ubuntu desktop, check hardware acceleration and install the KVM manager. The package manager will show dependencies. Review them before approval. The group change authorizes this local account to administer virtual machines and is appropriate only on your own lab host.

```bash
lscpu | grep -E 'Architecture|Virtualization'
sudo apt update
sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients virt-manager
sudo adduser "$USER" libvirt
```

Log out and back in. Confirm KVM exists, the system connection responds and the network names are free.

```bash
ls -l /dev/kvm
virsh -c qemu:///system list --all
virsh -c qemu:///system net-list --all
ip -br link
ip route
```

If the default NAT network exists but is inactive, start it with `virsh -c qemu:///system net-start default`. If missing, create a NAT virtual network in Virtual Machine Manager. Stop on any collision with study-lan, virbr77 or 192.168.77.0/24. In a new private directory create a second libvirt network. There is no forward element, gateway or DHCP server. Both guests will supply their own addresses.

```bash
cat > study-lan.xml <<'XML'
<network>
  <name>study-lan</name>
  <bridge name="virbr77" stp="on" delay="0"/>
</network>
XML
virsh -c qemu:///system net-define study-lan.xml
virsh -c qemu:///system net-start study-lan
virsh -c qemu:///system net-autostart study-lan
virsh -c qemu:///system net-info study-lan
virt-manager
```

Expect active and persistent to be yes. Autostart makes it available after a laptop restart. Other guests attached to the same bridge could still communicate. Keep the network exclusive to this lab.

## 3. Install two independent guests

1. Download a [RHEL 10 DVD](https://developers.redhat.com/products/rhel/download) with an authorized account. Follow the terms for your subscription. Verify the image checksum against the vendor value with `sha256sum` and the actual downloaded filename.
2. In the system QEMU/KVM connection create **node1** from local installation media. Use a fresh 40 GiB VirtIO disk. Choose a compatible CPU model such as host-passthrough on supported hardware. Attach default NAT. Select the option to customize before install.
3. Add a second VirtIO NIC on study-lan. Record both MAC addresses. Keep only the OS disk attached during installation. Choose Server with GUI for the desktop exercise. Keep SELinux enforcing and firewalld enabled. Use automatic storage on the new OS image.
4. Create local administrator `student` with a unique private password and wheel membership. For the rescue rehearsal only, provision a separate strong local root password at the console. Keep remote root access disabled. Retain any disk encryption recovery material privately.
5. Register using the installer or an authorized interactive subscription process. Never put secrets in scripts. Detach the installer after setup. Install **node2** independently with the same user and network arrangement. A standard Server installation is sufficient there. Separate installations avoid copying machine IDs, subscription identities and SSH host keys.
6. In node1's powered-off settings add two new empty **8 GiB** VirtIO disk images, never host block devices. Set their disk serials to `TRAIN-A` and `TRAIN-B`. If needed, enable XML editing in the manager preferences and put `<serial>TRAIN-A</serial>` inside the first extra disk element and the corresponding TRAIN-B element in the second. Expect vda for the OS and vdb/vdc for practice. If they differ, fix the VM configuration and check again. Do not weaken the guard scripts.

| Guest | NAT | Isolated IPv4 | Isolated IPv6 | Purpose |
| --- | --- | --- | --- | --- |
| node1.lab.test | DHCP | 192.168.77.11/24 | fd77:77::11/64 | Client and storage |
| node2.lab.test | DHCP | 192.168.77.12/24 | fd77:77::12/64 | SSH, Apache and NFS |

Leave the second NIC without a static address until lab 10-1. Replace `enp2s0` throughout the lessons with the verified second NIC on **that guest**. Never edit the NAT connection for these exercises.

## 4. Both guest consoles

Confirm the release, administrative access, virtualization, device identity and active package sources. The KVM guards require `kvm`. Reconcile the disk serials with the manager. Verify that NAT has a default route and DNS.

```bash
cat /etc/redhat-release
id
sudo -v
systemd-detect-virt --vm
lsblk -o NAME,SIZE,TYPE,SERIAL,FSTYPE,MOUNTPOINTS
ip -br link
ip route
getenforce
sudo dnf repolist
```

Install the course tools from enabled RHEL sources. Review package changes. If a name is missing, check BaseOS and AppStream and use `dnf provides '*/program'` with the actual executable name. Use `dnf provides '*/coreutils.info*'` for the Info manual on a minimal system. Leave `tree` absent for module 05. Flatpak, TuneD and Podman are installed in their own labs.

```bash
sudo dnf install git vim-enhanced man-db man-pages info tar gzip bzip2 acl procps-ng util-linux lsof psmisc
sudo dnf install lvm2 parted xfsprogs e2fsprogs dosfstools grubby dnf-plugins-core
sudo dnf install openssh-server openssh-clients firewalld httpd audit policycoreutils-python-utils bind-utils
sudo dnf install at cronie chrony nfs-utils autofs
git clone https://github.com/Suffyan-Ali/rhcsa-complete-study-guide.git "$HOME/rhcsa-complete-study-guide"
export GUIDE="$HOME/rhcsa-complete-study-guide"
bash "$GUIDE/scripts/smoke.sh"
```

For a fixed edition use `git -C "$GUIDE" checkout v1.0.0` after that release is published. Read each privileged script before running it. If GitHub is unreachable, transfer the reviewed source archive instead and set GUIDE to its extracted directory.

## 5. Save and prove a baseline

Shut down cleanly. Using the manager, preserve powered-off copies of **all** disks, guest definitions and firmware state as appropriate. Prefer full independent copies if the storage backend cannot snapshot every attached disk together. Label them **Clean**. Test restoring one disposable copy with networking disconnected. Keep snapshots private. They contain credentials. Never run the original and a restored copy on the same network together.

Use fresh copies for destructive or conflicting labs. On every new shell, including after reboot, point to the checkout again. Start a private directory for each independent run. The subshell below creates a new directory without changing your default mask. Keep its printed path for any later step.

```bash
export GUIDE="$HOME/rhcsa-complete-study-guide"
work=$(mktemp -d "$HOME/study.XXXXXXXX")
cd "$work" && pwd
```

Read one step at a time. Stop on any unexpected failure, overwrite prompt, nonempty device, mismatched serial, service conflict or changed fingerprint. Some checks deliberately fail to demonstrate a diagnosis. A successful blank-disk check cannot detect every form of existing data. Only use newly created images. Do not copy the next destructive command along with the guard.

## 6. Keep the right state

| Checkpoint | Order and rule |
| --- | --- |
| Clean | Start fresh for each account, permission and package lab that reuses a name. Only carry changes forward when required. |
| Table practice | Clean → 08-1 → restore Clean. A GPT label remains after partition removal. |
| Volume path | Clean → 08-2 → 08-3 → 08-4 → 09-1 → 09-3 → 09-4. Preserve vgstudy and markers until the end. |
| Interchange | Separate Clean → 08-5 → 09-2. Never create a new label over the volume path. |
| Pair | Clean on both → 10-1 → 10-2 → 10-3. Save both guests together before changing keys or zones. Ensure ssh is allowed in the actual study zone, from the console, before the first login. |
| Web | Pair → 11-1. Take a snapshot with the private zone and HTTP service active. Branch from this for 11-2 through 11-5. |
| Automation | Keep 07-2 for 12-2. Use the Web zone on node2 for 12-4 then 12-5. Remove the client configuration before disabling the server. |

For a saved setting, [prove persistence](TESTING.md) **before** cleanup. Stop the guests, restore all disks in the same checkpoint and confirm identities before repeating a branch. To retire the lab, disconnect the lab NICs, confirm no guest uses study-lan and stop that network with `virsh -c qemu:///system net-destroy study-lan`. Remove its definition with `virsh -c qemu:///system net-undefine study-lan` only if created here. Keep other networks intact.
