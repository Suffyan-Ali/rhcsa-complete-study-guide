# Primary references

Scope review on **31 December 2026**. Start with the EX200 page for assessment scope and use the RHEL 10 manuals for implementation. The individual IDs, phrasing, sample problems and timing in this course are original study aids. The exam page specifies the major version. Use the minor release and booking instructions that apply to your seat.

## Red Hat and Ubuntu

- [EX200 scope and exam format](https://www.redhat.com/en/services/training/ex200-red-hat-certified-system-administrator-rhcsa-exam)
- [RHEL developer downloads](https://developers.redhat.com/products/rhel/download)
- [Ubuntu Virtual Machine Manager](https://ubuntu.com/os/docs/latest/how-to/virtualization/vm-tooling/virtual-machine-manager/)
- [RHEL 10 documentation library](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10)
- [RHEL installation from media](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/interactively_installing_rhel_from_installation_media/index)
- [RHEL Flatpak applications](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/administering_rhel_by_using_the_gnome_desktop_environment/installing-applications-by-using-flatpak)
- [DNF software management](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_software_with_the_dnf_tool/index)
- [Security hardening](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/security_hardening/index)
- [SELinux policy and labels](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/using_selinux/index)
- [System monitoring and performance](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/monitoring_and_managing_system_status_and_performance/index)
- [Kernel administration](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_monitoring_and_updating_the_kernel/index)
- [Systemd unit files](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/using_systemd_unit_files_to_customize_and_optimize_your_system/index)
- [Log-based diagnosis](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/risk_reduction_and_recovery_operations/troubleshooting-problems-by-using-log-files)
- [Storage devices](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_storage_devices/index)
- [Logical volumes](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_managing_logical_volumes/index)
- [File systems](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_file_systems/index)
- [On-demand NFS](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_file_systems/mounting-file-systems-on-demand)
- [NetworkManager and addressing](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_managing_networking/index)
- [OpenSSH](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/securing_networks/using-secure-communications-between-two-systems-with-openssh)
- [Firewalld zones and services](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_firewalls_and_packet_filters/using-and-configuring-firewalld)
- [Chrony](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_time_synchronization/using-chrony)
- [Podman and containers](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/building_running_and_managing_containers/index)
- [NFS exports](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/configuring_and_using_network_file_services/deploying-an-nfs-server)
- [Kernel command line](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/managing_monitoring_and_updating_the_kernel/configuring-kernel-command-line-parameters)
- [Universal Base Image 10](https://catalog.redhat.com/en/software/containers/ubi10/ubi/)
- [Installation media rescue](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/interactively_installing_rhel_over_the_network/troubleshooting-after-installation)

## Upstream behavior and manual pages

- [Linux system calls and manual pages](https://man7.org/linux/man-pages/)
- [GNU Bash reference](https://www.gnu.org/software/bash/manual/bash.html)
- [GNU Coreutils manual](https://www.gnu.org/software/coreutils/manual/coreutils.html)
- [Flatpak command guide](https://docs.flatpak.org/en/latest/using-flatpak.html)
- [systemd.timer manual](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html)
- [Crontab syntax](https://man7.org/linux/man-pages/man5/crontab.5.html)
- [Access control lists](https://man7.org/linux/man-pages/man5/acl.5.html)
- [Path resolution](https://man7.org/linux/man-pages/man7/path_resolution.7.html)

When an option differs, record `cat /etc/redhat-release`, identify the installed package with `rpm -qf` and use the local manual for that package. Upstream documentation can describe newer features. Check the exam page again before booking.
