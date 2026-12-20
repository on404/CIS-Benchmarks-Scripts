# Remediation steps - CIS Red Hat Enterprise Linux 9 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 RHEL-09-171011 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the system.
Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize data stored on this IS.\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details. '
```

Note: The "\n " characters are for formatting only. They will not be displayed on the
graphical interface.
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.2 RHEL-09-211010 RHEL 9 must be a vendor-supported release. (Manual)

Level: CAT I

Upgrade to a supported version of RHEL 9.

## 1.3 RHEL-09-211015 RHEL 9 vendor packaged system security patches and updates must be installed and up to date. (Manual)

Level: CAT II

Install RHEL 9 security patches and updates at the organizationally defined frequency.
If system updates are installed via a centralized repository that is configured on the
system, all updates can be installed with the following command:

```text
$ sudo dnf update
```

## 1.4 RHEL-09-211020 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. (Manual)

Level: CAT II

Configure RHEL 9 to display the Standard Mandatory DOD Notice and Consent Banner
before granting access to the system via command line logon.
Edit the "/etc/issue" file to replace the default text with the Standard Mandatory DOD
Notice and Consent Banner. The DOD-required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.5 RHEL-09-211030 The graphical display manager must not be the default target on RHEL 9 unless approved. (Automated)

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or set the default
target to multi-user with the following command:

```text
$ sudo systemctl set-default multi-user.target
```

## 1.6 RHEL-09-211035 RHEL 9 must enable the hardware random number generator entropy gatherer service. (Automated)

Level: CAT III

Install the rng-tools package with the following command:

```text
$ sudo dnf install rng-tools
```

Then enable the rngd service run the following command:

```text
$ sudo systemctl enable --now rngd
```

## 1.7 RHEL-09-211040 RHEL 9 systemd-journald service must be enabled. (Automated)

Level: CAT II

To enable the systemd-journald service, run the following command:

```text
$ sudo systemctl enable --now systemd-journald
```

## 1.8 RHEL-09-211045 The systemd Ctrl-Alt-Delete burst key sequence in RHEL 9 must be disabled. (Automated)

Level: CAT I

Configure the system to disable the CtrlAltDelBurstAction by added or modifying the
following line in the "/etc/systemd/system.conf" configuration file:

```text
CtrlAltDelBurstAction=none
```

Reload the daemon for this change to take effect.

```text
$ sudo systemctl daemon-reload
```

## 1.9 RHEL-09-211050 The x86 Ctrl-Alt-Delete key sequence must be disabled on RHEL 9. (Automated)

Level: CAT I

Configure RHEL 9 to disable the ctrl-alt-del.target with the following command:

```text
$ sudo systemctl disable --now ctrl-alt-del.target
$ sudo systemctl mask --now ctrl-alt-del.target
```

## 1.10 RHEL-09-211055 RHEL 9 debug-shell systemd service must be disabled. (Automated)

Level: CAT II

Configure RHEL 9 to mask the debug-shell systemd service with the following
command:

```text
$ sudo systemctl disable --now debug-shell.service
$ sudo systemctl mask --now debug-shell.service
```

## 1.11 RHEL-09-212010 RHEL 9 must require a boot loader superuser password. (Automated)

Level: CAT II

Configure RHEL 9 to require a grub bootloader password for the grub superuser
account.
Generate an encrypted grub2 password for the grub superuser account with the
following command:

```text
$ sudo grub2-setpassword
Enter password:
Confirm password:
```

## 1.12 RHEL-09-212015 RHEL 9 must disable the ability of systemd to spawn an interactive boot process. (Automated)

Level: CAT II

Configure the current GRUB 2 configuration to disable the ability of systemd to spawn
an interactive boot process with the following command:

```text
$ sudo grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
```

## 1.13 RHEL-09-212020 RHEL 9 must require a unique superusers name upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

Configure RHEL 9 to have a unique username for the grub superuser account.
Edit the "/etc/grub.d/01_users" file and add or modify the following lines with a
nondefault username for the superuser account:

```text
set superusers="<accountname>"
export superusers
```

Once the superuser account has been added, update the grub.cfg file by running:
Regenerate the GRUB configuration:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

Reboot the system:

```text
$ sudo reboot
```

## 1.14 RHEL-09-212025 RHEL 9 /boot/grub2/grub.cfg file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /boot/grub2/grub.cfg to root by running the following
command:

```text
$ sudo chgrp root /boot/grub2/grub.cfg
```

## 1.15 RHEL-09-212030 RHEL 9 /boot/grub2/grub.cfg file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /boot/grub2/grub.cfg to root by running the following
command:

```text
$ sudo chown root /boot/grub2/grub.cfg
```

## 1.16 RHEL-09-212035 RHEL 9 must disable virtual system calls. (Automated)

Level: CAT II

Document the use of virtual system calls with the ISSO as an operational requirement
or disable them with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="vsyscall=none"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="vsyscall=none"
```

## 1.17 RHEL-09-212040 RHEL 9 must clear the page allocator to prevent use-after-free attacks. (Automated)

Level: CAT II

Configure RHEL 9 to enable page poisoning with the following commands:

```text
$ sudo grubby --update-kernel=ALL --args="page_poison=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="page_poison=1"
```

## 1.18 RHEL-09-212045 RHEL 9 must clear memory when it is freed to prevent use-after-free attacks. (Automated)

Level: CAT II

Configure RHEL 9 to enable init_on_free with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="init_on_free=1"
```

Regenerate the GRUB configuration:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

Reboot the system:

```text
$ sudo reboot
```

## 1.19 RHEL-09-212050 RHEL 9 must enable mitigations against processor-based vulnerabilities. (Automated)

Level: CAT III

Configure RHEL 9 to enable kernel page-table isolation with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="pti=on"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="pti=on"
```

## 1.20 RHEL-09-212055 RHEL 9 must enable auditing of processes that start prior to the audit daemon. (Automated)

Level: CAT III

Enable auditing of processes that start prior to the audit daemon with the following
command:

```text
$ sudo grubby --update-kernel=ALL --args="audit=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

## 1.21 RHEL-09-213010 RHEL 9 must restrict access to the kernel message buffer. (Automated)

Level: CAT II

Configure RHEL 9 to restrict access to the kernel message buffer.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:

```text
kernel.dmesg_restrict = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.22 RHEL-09-213015 RHEL 9 must prevent kernel profiling by nonprivileged users. (Automated)

Level: CAT II

Configure RHEL 9 to prevent kernel profiling by nonprivileged users.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:

```text
kernel.perf_event_paranoid = 2
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.23 RHEL-09-213020 RHEL 9 must prevent the loading of a new kernel for later execution. (Automated)

Level: CAT II

Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.kexec_load_disabled = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.24 RHEL-09-213025 RHEL 9 must restrict exposed kernel pointer addresses access. (Automated)

Level: CAT II

Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.kptr_restrict = 1
```

Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.25 RHEL-09-213030 RHEL 9 must enable kernel parameters to enforce discretionary access control on hardlinks. (Automated)

Level: CAT II

Configure RHEL 9 to enable DAC on hardlinks with the following:
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
fs.protected_hardlinks = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.26 RHEL-09-213035 RHEL 9 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated)

Level: CAT II

Configure RHEL 9 to enable DAC on symlinks with the following:
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
fs.protected_symlinks = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.27 RHEL-09-213040 RHEL 9 must disable the kernel.core_pattern. (Manual)

Level: CAT II

Configure RHEL 9 to disable storing core dumps.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:

```text
kernel.core_pattern = |/bin/false
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.28 RHEL-09-213045 RHEL 9 must be configured to disable the Asynchronous Transfer Mode kernel module. (Automated)

Level: CAT II

To configure the system to prevent the atm kernel module from being loaded, add the
following line to the file /etc/modprobe.d/atm.conf (or create atm.conf if it does not exist):

```text
install atm /bin/false
blacklist atm
```

## 1.29 RHEL-09-213050 RHEL 9 must be configured to disable the Controller Area Network kernel module. (Automated)

Level: CAT II

To configure the system to prevent the can kernel module from being loaded, add the
following lines to the file /etc/modprobe.d/can.conf (or create can.conf if it does not
exist):

```text
install can /bin/false
blacklist can
```

## 1.30 RHEL-09-213055 RHEL 9 must be configured to disable the FireWire kernel module. (Automated)

Level: CAT II

To configure the system to prevent the firewire-core kernel module from being loaded,
add the following lines to the file /etc/modprobe.d/firewire-core.conf (or create firewire-
core.conf if it does not exist):

```text
install firewire-core /bin/false
blacklist firewire-core
```

## 1.31 RHEL-09-213060 RHEL 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module. (Automated)

Level: CAT II

To configure the system to prevent the sctp kernel module from being loaded, add the
following lines to the file /etc/modprobe.d/sctp.conf (or create sctp.conf if it does not
exist):

```text
install sctp /bin/false
blacklist sctp
```

## 1.32 RHEL-09-213065 RHEL 9 must disable the Transparent Inter Process Communication (TIPC) kernel module. (Automated)

Level: CAT II

To configure the system to prevent the tipc kernel module from being loaded, add the
following lines to the file /etc/modprobe.d/tipc.conf (or create tipc.conf if it does not
exist):

```text
install tipc /bin/false
blacklist tipc
```

## 1.33 RHEL-09-213070 RHEL 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated)

Level: CAT II

Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.randomize_va_space = 2
```

Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.34 RHEL-09-213075 RHEL 9 must disable access to network bpf system call from nonprivileged processes. (Automated)

Level: CAT II

Configure the currently loaded kernel parameter to the secure setting:

```text
$ sudo sysctl -w kernel.unprivileged_bpf_disabled=1
```

Configure RHEL 9 to prevent privilege escalation through the kernel by disabling access
to the bpf syscall by adding the following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.unprivileged_bpf_disabled = 1
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.35 RHEL-09-213080 RHEL 9 must restrict usage of ptrace to descendant processes. (Automated)

Level: CAT II

Configure the currently loaded kernel parameter to the secure setting:

```text
$ sudo sysctl -w kernel.yama.ptrace_scope=1
```

Configure RHEL 9 to restrict usage of ptrace to descendant processes by adding the
following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.yama.ptrace_scope = 1
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.36 RHEL-09-213085 RHEL 9 must disable core dump backtraces. (Automated)

Level: CAT II

Configure the operating system to disable core dump backtraces.
Add or modify the following line in /etc/systemd/coredump.conf:

```text
ProcessSizeMax=0
```

## 1.37 RHEL-09-213090 RHEL 9 must disable storing core dumps. (Automated)

Level: CAT II

Configure the operating system to disable storing core dumps for all users.
Add or modify the following line in /etc/systemd/coredump.conf:

```text
Storage=none
```

## 1.38 RHEL-09-213095 RHEL 9 must disable core dumps for all users. (Automated)

Level: CAT II

Configure the operating system to disable core dumps for all users.
Add the following line to the top of the /etc/security/limits.conf or in a single ".conf" file
defined in /etc/security/limits.d/:

```text
* hard core 0
```

## 1.39 RHEL-09-213100 RHEL 9 must disable acquiring, saving, and processing core dumps. (Automated)

Level: CAT II

Configure the system to disable the systemd-coredump.socket with the following
command:

```text
$ sudo systemctl mask --now systemd-coredump.socket
```

Created symlink /etc/systemd/system/systemd-coredump.socket -\> /dev/null
Reload the daemon for this change to take effect.

```text
$ sudo systemctl daemon-reload
```

## 1.40 RHEL-09-213105 RHEL 9 must disable the use of user namespaces. (Automated)

Level: CAT II

Configure RHEL 9 to disable the use of user namespaces by adding the following line to
a file, in the "/etc/sysctl.d" directory:

```text
user.max_user_namespaces = 0
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.41 RHEL-09-213110 RHEL 9 must implement nonexecutable data to protect its memory from unauthorized code execution. (Automated)

Level: CAT II

If /proc/cpuinfo shows that one or more processors do not enable ExecShield (lack the
"nx" feature flag), verify that the NX/XD feature is not disabled in the BIOS or UEFI. If it
is disabled, enable it.
If the noexec option is present on the kernel command line, update the GRUB 2
bootloader configuration to remove it by running the following command:

```text
$ sudo grubby --update-kernel=ALL --remove-args=noexec
```

## 1.42 RHEL-09-213115 The kdump service on RHEL 9 must be disabled. (Automated)

Level: CAT II

Disable and mask the kdump service on RHEL 9.
To disable the kdump service run the following command:

```text
$ sudo systemctl disable --now kdump
```

To mask the kdump service run the following command:

```text
$ sudo systemctl mask --now kdump
```

## 1.43 RHEL-09-214010 RHEL 9 must ensure cryptographic verification of vendor software packages. (Manual)

Level: CAT II

Install Red Hat package-signing keys on the system and verify their fingerprints match
vendor values.
Insert RHEL 9 installation disc or attach RHEL 9 installation image to the system. Mount
the disc or image to make the contents accessible inside the system.
Assuming the mounted location is "/media/cdrom", use the following command to copy
Red Hat GPG key file onto the system:

```text
$ sudo cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/
```

Import Red Hat GPG keys from key file into system keyring:

```text
$ sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
```

Using the steps listed in the Check Text, confirm the newly imported keys show as
installed on the system and verify their fingerprints match vendor values.

## 1.44 RHEL-09-214015 RHEL 9 must check the GPG signature of software packages originating from external software repositories before installation. (Automated)

Level: CAT I

Configure dnf to always check the GPG signature of software packages originating from
external software repositories before installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:

```text
gpgcheck=1
```

## 1.45 RHEL-09-214020 RHEL 9 must check the GPG signature of locally installed software packages before installation. (Automated)

Level: CAT I

Configure dnf to always check the GPG signature of local software packages before
installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:

```text
localpkg_gpgcheck=1
```

## 1.46 RHEL-09-214025 RHEL 9 must have GPG signature verification enabled for all software repositories. (Automated)

Level: CAT I

Configure all software repositories defined in "/etc/yum.repos.d/" to have "gpgcheck"
enabled:

```text
$ sudo sed -i 's/gpgcheck\s*=.*/gpgcheck=1/g' /etc/yum.repos.d/*
```

## 1.47 RHEL-09-214030 RHEL 9 must be configured so that the cryptographic hashes of system files match vendor values. (Manual)

Level: CAT II

Configure RHEL 9 so that the cryptographic hashes of system files match vendor
values.
Given output from the check command, identify the package that provides the output
and reinstall it. The following trimmed example output shows a package that has failed
verification, been identified, and been reinstalled:

```text
$ sudo rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
S.5....T.    /usr/bin/znew
$ sudo dnf provides /usr/bin/znew
[...]
gzip-1.10-8.el9.x86_64 : The GNU data compression program
[...]
$ sudo dnf -y reinstall gzip
[...]
$ sudo rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
[no output]
```

## 1.48 RHEL-09-214035 RHEL 9 must remove all software components after updated versions have been installed. (Automated)

Level: CAT III

Configure RHEL 9 to remove all software components after updated versions have
been installed.
Edit the file /etc/dnf/dnf.conf by adding or editing the following line:

```text
clean_requirements_on_remove=True
```

## 1.49 RHEL-09-215010 RHEL 9 subscription-manager package must be installed. (Automated)

Level: CAT II

The subscription-manager package can be installed with the following command:

```text
$ sudo dnf install subscription-manager
```

## 1.50 RHEL-09-215015 RHEL 9 must not have a File Transfer Protocol (FTP) server package installed. (Automated)

Level: CAT I

The ftp package can be removed with the following command (using vsftpd as an
example):

```text
$ sudo dnf remove vsftpd
```

## 1.51 RHEL-09-215020 RHEL 9 must not have the sendmail package installed. (Automated)

Level: CAT II

Remove the sendmail package with the following command:

```text
$ sudo dnf remove sendmail
```

## 1.52 RHEL-09-215025 RHEL 9 must not have the nfs-utils package installed. (Automated)

Level: CAT II

Remove the nfs-utils package with the following command:

```text
$ sudo dnf remove nfs-utils
```

## 1.53 RHEL-09-215030 RHEL 9 must not have the ypserv package installed. (Automated)

Level: CAT II

Remove the ypserv package with the following command:

```text
$ sudo dnf remove ypserv
```

## 1.54 RHEL-09-215035 RHEL 9 must not have the rsh-server package installed. (Automated)

Level: CAT II

Remove the rsh-server package with the following command:

```text
$ sudo dnf remove rsh-server
```

## 1.55 RHEL-09-215040 RHEL 9 must not have the telnet-server package installed. (Automated)

Level: CAT II

Remove the telnet-server package with the following command:

```text
$ sudo dnf remove telnet-server
```

## 1.56 RHEL-09-215045 RHEL 9 must not have the gssproxy package installed. (Automated)

Level: CAT II

Remove the gssproxy package with the following command:

```text
$ sudo dnf remove gssproxy
```

## 1.57 RHEL-09-215050 RHEL 9 must not have the iprutils package installed. (Automated)

Level: CAT II

Remove the iprutils package with the following command:

```text
$ sudo dnf remove iprutils
```

## 1.58 RHEL-09-215055 RHEL 9 must not have the tuned package installed. (Automated)

Level: CAT II

Remove the tuned package with the following command:

```text
$ sudo dnf remove tuned
```

## 1.59 RHEL-09-215060 RHEL 9 must not have a Trivial File Transfer Protocol (TFTP) server package installed. (Automated)

Level: CAT I

The "tftp-server" package can be removed with the following command:

```text
$ sudo dnf remove tftp-server
```

## 1.60 RHEL-09-215065 RHEL 9 must not have the quagga package installed. (Automated)

Level: CAT II

Remove the quagga package with the following command:

```text
$ sudo dnf remove quagga
```

## 1.61 RHEL-09-215070 A graphical display manager must not be installed on RHEL 9 unless approved. (Automated)

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or remove all
xorg packages with the following command:
Warning: If you are accessing the system through the graphical user interface, change
to the multi-user.target with the following command:

```text
$ sudo systemctl isolate multi-user.target
```

Warning: Removal of the graphical user interface will immediately render it useless. The
following commands must not be run from a virtual terminal emulator in the graphical
interface.

```text
$ sudo dnf remove "xorg*"
$ sudo systemctl set-default multi-user.target
```

## 1.62 RHEL-09-215075 RHEL 9 must have the openssl-pkcs11 package installed. (Automated)

Level: CAT II

The openssl-pkcs11 package can be installed with the following command:

```text
$ sudo dnf install openssl-pkcs11
```

## 1.63 RHEL-09-215080 RHEL 9 must have the gnutls-utils package installed. (Automated)

Level: CAT II

The gnutls-utils package can be installed with the following command:

```text
$ sudo dnf install gnutls-utils
```

## 1.64 RHEL-09-215085 RHEL 9 must have the nss-tools package installed. (Automated)

Level: CAT II

The nss-tools package can be installed with the following command:

```text
$ sudo dnf install nss-tools
```

## 1.65 RHEL-09-215090 RHEL 9 must have the rng-tools package installed. (Automated)

Level: CAT II

The rng-tools package can be installed with the following command:

```text
$ sudo dnf install rng-tools
```

## 1.66 RHEL-09-215095 RHEL 9 must have the s-nail package installed. (Automated)

Level: CAT II

The s-nail package can be installed with the following command:

```text
$ sudo dnf install s-nail
```

## 1.67 RHEL-09-215100 RHEL 9 must have the crypto-policies package installed. (Automated)

Level: CAT II

Install the crypto-policies package (if the package is not already installed) with the
following command:

```text
$ sudo dnf -y install crypto-policies
```

## 1.68 RHEL-09-215101 RHEL 9 must have the Postfix package installed. (Automated)

Level: CAT II

Install the Postfix package with the following command:

```text
$ sudo dnf install postfix
```

## 1.69 RHEL-09-215105 RHEL 9 must implement a FIPS 140-3 compliant systemwide cryptographic policy. (Manual)

Level: CAT II

Configure RHEL 9 to use a FIPS 140-3 compliant systemwide cryptographic policy.
Create subpolicies for enhancements to the systemwide crypto-policy with the following
commands:
Create or edit the SCOPES-AND-WILDCARDS policy module in a text editor and insert
options that modify the systemwide cryptographic policy as follows:

```text
$ sudo vi /etc/crypto-policies/policies/modules/SCOPES-AND-WILDCARDS.pmod
```

Add the following lines to the policy:

```text
# Disable CHACHA20-POLY1305 for the TLS protocol (OpenSSL, GnuTLS, NSS, and OpenJDK)
cipher@TLS = -CHACHA20-POLY1305
# Disable all CBC mode ciphers for the SSH protocol (libssh and OpenSSH) cipher@SSH = -*-CBC
```

Create or edit the OPENSSH-SUBPOLICY module in a text editor and insert options
that modify the systemwide crypto-policy as follows:

```text
$ sudo vi /etc/crypto-policies/policies/modules/OPENSSH-SUBPOLICY.pmod
```

Add the following lines to the policy:

```text
# Define ciphers for OpenSSH
cipher@SSH=AES-256-GCM AES-128-GCM AES-256-CTR AES-128-CTR
# Define MACs for OpenSSH
mac@SSH=HMAC-SHA2-512 HMAC-SHA2-256
```

Create or edit the REQUIRE.pmod file and add the following lines to include the
subpolicies in the FIPS configuration with the following command:

```text
$ sudo vi /etc/crypto-policies/policies/modules/REQUIRE.pmod
```

Add the following lines to REQUIRE.pmod:

```text
@OPENSSH-SUBPOLICY
@SCOPES-AND-WILDCARDS
```

Apply the policy enhancements to the FIPS systemwide cryptographic policy level with
the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Note: If additional subpolicies are being employed, they should be added to the
REQUIRE.pmod as well. REQUIRE.pmod is included in the systemwide crypto-policy
when it is set.
To make the cryptographic settings effective for already running services and
applications, restart the system:

```text
$ sudo reboot
```

## 1.70 RHEL-09-231010 A separate RHEL 9 file system must be used for user home directories (such as /home or an equivalent). (Automated)

Level: CAT II

Migrate the "/home" directory onto a separate file system/partition.

## 1.71 RHEL-09-231015 RHEL 9 must use a separate file system for /tmp. (Automated)

Level: CAT II

Migrate the "/tmp" path onto a separate file system.

## 1.72 RHEL-09-231020 RHEL 9 must use a separate file system for /var. (Automated)

Level: CAT III

Migrate the "/var" path onto a separate file system.

## 1.73 RHEL-09-231025 RHEL 9 must use a separate file system for /var/log. (Automated)

Level: CAT III

Migrate the "/var/log" path onto a separate file system.

## 1.74 RHEL-09-231030 (Automated)

Level: CAT III

Migrate the system audit data path onto a separate file system.

## 1.75 RHEL-09-231035 RHEL 9 must use a separate file system for /var/tmp. (Automated)

Level: CAT II

Migrate the "/var/tmp" path onto a separate file system.

## 1.76 RHEL-09-231040 RHEL 9 file system automount function must be disabled unless required. (Automated)

Level: CAT II

Configure RHEL 9 to disable the ability to automount devices.
The autofs service can be disabled with the following command:

```text
$ sudo systemctl mask --now autofs.service
```

## 1.77 RHEL-09-231045 RHEL 9 must prevent device files from being interpreted on file systems that contain user home directories. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/home" directory.

## 1.78 RHEL-09-231050 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that contain user home directories. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/home" directory.

## 1.79 RHEL-09-231055 RHEL 9 must prevent code from being executed on file systems that contain user home directories. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/home" directory.

## 1.80 RHEL-09-231065 RHEL 9 must prevent special devices on file systems that are imported via Network File System (NFS). (Manual)

Level: CAT II

Update each NFS mounted file system to use the "nodev" option on file systems that
are being imported via NFS.

## 1.81 RHEL-09-231070 RHEL 9 must prevent code from being executed on file systems that are imported via Network File System (NFS). (Manual)

Level: CAT II

Update each NFS mounted file system to use the "noexec" option on file systems that
are being imported via NFS.

## 1.82 RHEL-09-231075 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are imported via Network File System (NFS). (Manual)

Level: CAT II

Update each NFS mounted file system to use the "nosuid" option on file systems that
are being imported via NFS.

## 1.83 RHEL-09-231080 RHEL 9 must prevent code from being executed on file systems that are used with removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that are associated
with removable media.

## 1.84 RHEL-09-231085 RHEL 9 must prevent special devices on file systems that are used with removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on file systems that are associated
with removable media.

## 1.85 RHEL-09-231090 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are associated
with removable media.

## 1.86 RHEL-09-231095 RHEL 9 must mount /boot with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/boot" directory.

## 1.87 RHEL-09-231100 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on the /boot directory. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/boot" directory.

## 1.88 RHEL-09-231105 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/boot/efi" directory.

## 1.89 RHEL-09-231110 RHEL 9 must mount /dev/shm with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/dev/shm" file system.

## 1.90 RHEL-09-231115 RHEL 9 must mount /dev/shm with the noexec option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/dev/shm" file system.

## 1.91 RHEL-09-231120 RHEL 9 must mount /dev/shm with the nosuid option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/dev/shm" file system.

## 1.92 RHEL-09-231125 RHEL 9 must mount /tmp with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/tmp" directory.

## 1.93 RHEL-09-231130 RHEL 9 must mount /tmp with the noexec option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/tmp" directory.

## 1.94 RHEL-09-231135 RHEL 9 must mount /tmp with the nosuid option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/tmp" directory.

## 1.95 RHEL-09-231140 RHEL 9 must mount /var with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var" directory.

## 1.96 RHEL-09-231145 RHEL 9 must mount /var/log with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/log" directory.

## 1.97 RHEL-09-231150 RHEL 9 must mount /var/log with the noexec option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/log" directory.

## 1.98 RHEL-09-231155 RHEL 9 must mount /var/log with the nosuid option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/log" directory.

## 1.99 RHEL-09-231160 (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/log/audit" directory.

## 1.100 RHEL-09-231165 RHEL 9 must mount /var/log/audit with the noexec option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/log/audit" directory.

## 1.101 RHEL-09-231170 RHEL 9 must mount /var/log/audit with the nosuid option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/log/audit" directory.

## 1.102 RHEL-09-231175 RHEL 9 must mount /var/tmp with the nodev option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/tmp" directory.

## 1.103 RHEL-09-231180 RHEL 9 must mount /var/tmp with the noexec option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/tmp" directory.

## 1.104 RHEL-09-231185 RHEL 9 must mount /var/tmp with the nosuid option. (Automated)

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/tmp" directory.

## 1.105 RHEL-09-231190 RHEL 9 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection. (Manual)

Level: CAT I

Configure RHEL 9 to prevent unauthorized modification of all information at rest by
using disk encryption.
Encrypting a partition in an already installed system is more difficult, because existing
partitions will need to be resized and changed.
To encrypt an entire partition, dedicate a partition for encryption in the partition layout.

## 1.106 RHEL-09-231195 RHEL 9 must disable mounting of cramfs. (Automated)

Level: CAT III

To configure the system to prevent the cramfs kernel module from being loaded, add
the following lines to the file /etc/modprobe.d/blacklist.conf (or create blacklist.conf if it
does not exist):

```text
install cramfs /bin/false
blacklist cramfs
```

## 1.107 RHEL-09-231200 RHEL 9 must prevent special devices on non-root local partitions. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on all non-root local partitions.

## 1.108 RHEL-09-232010 RHEL 9 system commands must have mode 755 or less permissive. (Automated)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command with a mode
more permissive than "755".

```text
$ sudo chmod 755 [FILE]
```

## 1.109 RHEL-09-232015 RHEL 9 library directories must have mode 755 or less permissive. (Automated)

Level: CAT II

Configure the system-wide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64)
to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory with a
mode more permissive than 755.

```text
$ sudo chmod 755 [DIRECTORY]
```

## 1.110 RHEL-09-232020 RHEL 9 library files must have mode 755 or less permissive. (Automated)

Level: CAT II

Configure the library files to be protected from unauthorized access. Run the following
command, replacing "[FILE]" with any library file with a mode more permissive than 755.

```text
$ sudo chmod 755 [FILE]
```

## 1.111 RHEL-09-232025 RHEL 9 /var/log directory must have mode 0755 or less permissive. (Automated)

Level: CAT II

Configure the "/var/log" directory to a mode of "0755" by running the following
command:

```text
$ sudo chmod 0755 /var/log
```

## 1.112 RHEL-09-232030 RHEL 9 /var/log/messages file must have mode 0640 or less permissive. (Automated)

Level: CAT II

Configure the "/var/log/messages" file to have a mode of "0640" by running the following
command:

```text
$ sudo chmod 0640 /var/log/messages
```

## 1.113 RHEL-09-232035 RHEL 9 audit tools must have a mode of 0755 or less permissive. (Automated)

Level: CAT II

Configure the audit tools to have a mode of "0755" by running the following command:

```text
$ sudo chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with each audit tool that has a more permissive mode than 0755.

## 1.114 RHEL-09-232040 RHEL 9 permissions of cron configuration files and directories must not be modified from the operating system defaults. (Manual)

Level: CAT II

Run the following commands to restore the permissions of cron configuration files and
directories to the operating system defaults:

```text
$ sudo dnf reinstall cronie crontabs
$ rpm --setugids cronie crontabs
$ rpm --setperms cronie crontabs
```

## 1.115 RHEL-09-232045 All RHEL 9 local initialization files must have mode 0740 or less permissive. (Manual)

Level: CAT II

Set the mode of the local initialization files to "0740" with the following command:
Note: The example will be for the wadea user, who has a home directory of
"/home/wadea".

```text
$ sudo chmod 0740 /home/wadea/.<INIT_FILE>
```

## 1.116 RHEL-09-232050 All RHEL 9 local interactive user home directories must have mode 0750 or less permissive. (Manual)

Level: CAT II

Change the mode of interactive user's home directories to "0750". To change the mode
of a local interactive user's home directory, use the following command:
Note: The example will be for the user "wadea".

```text
$ sudo chmod 0750 /home/wadea
```

## 1.117 RHEL-09-232055 RHEL 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/group" to "0644" by running the following command:

```text
$ sudo chmod 0644 /etc/group
```

## 1.118 RHEL-09-232060 RHEL 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/group-" to "0644" by running the following command:

```text
$ sudo chmod 0644 /etc/group-
```

## 1.119 RHEL-09-232065 RHEL 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/gshadow" to "0000" by running the following
command:

```text
$ sudo chmod 0000 /etc/gshadow
```

## 1.120 RHEL-09-232070 RHEL 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

## 1.121 RHEL-09-232075 RHEL 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/passwd" to "0644" by running the following command:

```text
$ sudo chmod 0644 /etc/passwd
```

## 1.122 RHEL-09-232080 RHEL 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/passwd-" to "0644" by running the following command:

```text
$ sudo chmod 0644 /etc/passwd-
```

## 1.123 RHEL-09-232085 RHEL 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/shadow-" to "0000" by running the following command:

```text
$ sudo chmod 0000 /etc/shadow-
```

## 1.124 RHEL-09-232090 RHEL 9 /etc/group file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /etc/group to root by running the following command:

```text
$ sudo chown root /etc/group
```

## 1.125 RHEL-09-232095 RHEL 9 /etc/group file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/group to root by running the following command:

```text
$ sudo chgrp root /etc/group
```

## 1.126 RHEL-09-232100 RHEL 9 /etc/group- file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /etc/group- to root by running the following command:

```text
$ sudo chown root /etc/group-
```

## 1.127 RHEL-09-232103 RHEL 9 "/etc/audit/" must be owned by root. (Automated)

Level: CAT II

Change the owner of the file "/etc/audit/" to "root" by running the following command:

```text
$ sudo chown root /etc/audit/
```

## 1.128 RHEL-09-232104 RHEL 9 "/etc/audit/" must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file "/etc/audit/" to "root" by running the following command:

```text
$ sudo chgrp root /etc/audit/
```

## 1.129 RHEL-09-232105 RHEL 9 /etc/group- file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/group- to root by running the following command:

```text
$ sudo chgrp root /etc/group-
```

## 1.130 RHEL-09-232110 RHEL 9 /etc/gshadow file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /etc/gshadow to root by running the following command:

```text
$ sudo chown root /etc/gshadow
```

## 1.131 RHEL-09-232115 RHEL 9 /etc/gshadow file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/gshadow to root by running the following command:

```text
$ sudo chgrp root /etc/gshadow
```

## 1.132 RHEL-09-232120 RHEL 9 /etc/gshadow- file must be owned by root. (Automated)

Level: CAT II

## 1.133 RHEL-09-232125 RHEL 9 /etc/gshadow- file must be group-owned by root. (Automated)

Level: CAT II

## 1.134 RHEL-09-232130 RHEL 9 /etc/passwd file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /etc/passwd to root by running the following command:

```text
$ sudo chown root /etc/passwd
```

## 1.135 RHEL-09-232135 RHEL 9 /etc/passwd file must be group-owned by root. (Automated)

Level: CAT II

## 1.136 RHEL-09-232140 RHEL 9 /etc/passwd- file must be owned by root. (Automated)

Level: CAT II

## 1.137 RHEL-09-232145 RHEL 9 /etc/passwd- file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/passwd- to root by running the following command:

```text
$ sudo chgrp root /etc/passwd-
```

## 1.138 RHEL-09-232150 RHEL 9 /etc/shadow file must be owned by root. (Automated)

Level: CAT II

## 1.139 RHEL-09-232155 RHEL 9 /etc/shadow file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/shadow to root by running the following command:

```text
$ sudo chgrp root /etc/shadow
```

## 1.140 RHEL-09-232160 RHEL 9 /etc/shadow- file must be owned by root. (Automated)

Level: CAT II

Change the owner of the file /etc/shadow- to root by running the following command:

```text
$ sudo chown root /etc/shadow-
```

## 1.141 RHEL-09-232165 RHEL 9 /etc/shadow- file must be group-owned by root. (Automated)

Level: CAT II

Change the group of the file /etc/shadow- to root by running the following command:

```text
$ sudo chgrp root /etc/shadow-
```

## 1.142 RHEL-09-232170 RHEL 9 /var/log directory must be owned by root. (Automated)

Level: CAT II

Configure the owner of the directory "/var/log" to "root" by running the following
command:

```text
$ sudo chown root /var/log
```

## 1.143 RHEL-09-232175 RHEL 9 /var/log directory must be group-owned by root. (Automated)

Level: CAT II

Configure the group owner of the directory "/var/log" to "root" by running the following
command:

```text
$ sudo chgrp root /var/log
```

## 1.144 RHEL-09-232180 RHEL 9 /var/log/messages file must be owned by root. (Automated)

Level: CAT II

Change the owner of the "/var/log/messages" file to "root" by running the following
command:

```text
$ sudo chown root /var/log/messages
```

## 1.145 RHEL-09-232185 RHEL 9 /var/log/messages file must be group-owned by root. (Automated)

Level: CAT II

Change the group owner of the "/var/log/messages" file to "root" by running the
following command:

```text
$ sudo chgrp root /var/log/messages
```

## 1.146 RHEL-09-232190 RHEL 9 system commands must be owned by root. (Automated)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.147 RHEL-09-232195 RHEL 9 system commands must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
$ sudo chgrp root [FILE]
```

## 1.148 RHEL-09-232200 RHEL 9 library files must be owned by root. (Automated)

Level: CAT II

Configure the systemwide shared library files (/lib, /lib64, /usr/lib and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.149 RHEL-09-232205 RHEL 9 library files must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure the systemwide shared library files (/lib, /lib64, /usr/lib and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not group-owned by
"root".

```text
$ sudo chgrp root [FILE]
```

## 1.150 RHEL-09-232210 RHEL 9 library directories must be owned by root. (Automated)

Level: CAT II

Configure the systemwide shared library directories within (/lib, /lib64, /usr/lib and
/usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by "root".

```text
$ sudo chown root [DIRECTORY]
```

## 1.151 RHEL-09-232215 RHEL 9 library directories must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure the systemwide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64) to
be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by "root".

```text
$ sudo chgrp root [DIRECTORY]
```

## 1.152 RHEL-09-232220 RHEL 9 audit tools must be owned by root. (Automated)

Level: CAT II

Configure the audit tools to be owned by "root" by running the following command:

```text
$ sudo chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 1.153 RHEL-09-232225 RHEL 9 audit tools must be group-owned by root. (Automated)

Level: CAT II

Configure the audit tools to be group-owned by "root" by running the following
command:

```text
$ sudo chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 1.154 RHEL-09-232230 RHEL 9 cron configuration files directory must be owned by root. (Automated)

Level: CAT II

Configure any cron configuration not owned by root with the following command:

```text
$ sudo chown root [cron config file]
```

## 1.155 RHEL-09-232235 RHEL 9 cron configuration files directory must be group-owned by root. (Automated)

Level: CAT II

Configure any cron configuration not group-owned by root with the following command:

```text
$ sudo chgrp root [cron config file]
```

## 1.156 RHEL-09-232240 All RHEL 9 world-writable directories must be owned by root, sys, bin, or an application user. (Manual)

Level: CAT II

Configure all public directories to be owned by root or a system account to prevent
unauthorized and unintended information transferred via shared system resources.
Set the owner of all public directories as root or a system account using the command,
replace "[Public Directory]" with any directory path not owned by root or a system
account:

```text
$ sudo chown root [Public Directory]
```

## 1.157 RHEL-09-232245 A sticky bit must be set on all RHEL 9 public directories. (Automated)

Level: CAT II

Configure all world-writable directories to have the sticky bit set to prevent unauthorized
and unintended information transferred via shared system resources.
Set the sticky bit on all world-writable directories using the command, replace "[World-
Writable Directory]" with any directory path missing the sticky bit:

```text
$ chmod a+t [World-Writable Directory]
```

## 1.158 RHEL-09-232250 All RHEL 9 local files and directories must have a valid group owner. (Automated)

Level: CAT II

Either remove all files and directories from RHEL 9 that do not have a valid group, or
assign a valid group to all files and directories on the system with the "chgrp" command:

```text
$ sudo chgrp <group> <file>
```

## 1.159 RHEL-09-232255 All RHEL 9 local files and directories must have a valid owner. (Automated)

Level: CAT II

Either remove all files and directories from the system that do not have a valid user, or
assign a valid user to all unowned files and directories on RHEL 9 with the "chown"
command:

```text
$ sudo chown <user> <file>
```

## 1.160 RHEL-09-232260 RHEL 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual)

Level: CAT II

Restore the SELinux policy for the affected device file from the system policy database
using the following command:

```text
$ sudo restorecon -v <device_path>
```

Substitute "\<device_path\>" with the path to the affected device file (from the output of
the previous commands). An example device file path would be "/dev/ttyUSB0". If the
output of the above command does not indicate that the device was relabeled to a more
specific SELinux type label, then the SELinux policy of the system must be updated with
more specific policy for the device class specified. If a package was used to install
support for a device class, that package could be reinstalled using the following
command:

```text
$ sudo dnf reinstall <package_name>
```

If a package was not used to install the SELinux policy for a given device class, then it
must be generated manually and provide specific type labels.

## 1.161 RHEL-09-232270 RHEL 9 /etc/shadow file must have mode 0000 to prevent unauthorized access. (Automated)

Level: CAT II

Change the mode of the file "/etc/shadow" to "0000" by running the following command:

```text
$ sudo chmod 0000 /etc/shadow
```

## 1.162 RHEL-09-251010 RHEL 9 must have the firewalld package installed. (Automated)

Level: CAT II

To install the "firewalld" package run the following command:

```text
$ sudo dnf install firewalld
```

## 1.163 RHEL-09-251015 The firewalld service on RHEL 9 must be active. (Automated)

Level: CAT II

To enable the firewalld service run the following command:

```text
$ sudo systemctl enable --now firewalld
```

## 1.164 RHEL-09-251020 A RHEL 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. (Manual)

Level: CAT II

Configure the "firewalld" daemon to employ a deny-all, allow-by-exception with the
following commands:
Start by adding the exceptions that are required for mission functionality to the "drop"
zone. If SSH access on port 22 is needed, for example, run the following:

```text
$ sudo firewall-cmd --permanent --add-service=ssh --zone=drop
```

Reload the firewall rules to update the runtime configuration from the "--permanent"
changes made above:

```text
$ sudo firewall-cmd --reload
```

Set the default zone to the drop zone:

```text
$ sudo firewall-cmd --set-default-zone=drop
```

Note: This is a runtime and permanent change.
Add any interfaces to the newly modified "drop" zone:

```text
$ sudo firewall-cmd --permanent --zone=drop --change-interface=ens33
```

Reload the firewall rules for changes to take effect:

```text
$ sudo firewall-cmd --reload
```

## 1.165 RHEL-09-251030 RHEL 9 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures on impacted network interfaces are implemented. (Automated)

Level: CAT II

Configure "nftables" to be the default "firewallbackend" for "firewalld" by adding or
editing the following line in "/etc/firewalld/firewalld.conf":

```text
FirewallBackend=nftables
```

Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 1.166 RHEL-09-251035 RHEL 9 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Update the host's firewall settings and/or running services to comply with the PPSM
CLSA for the site or program and the PPSM CAL.
Then run the following command to load the newly created rule(s):

```text
$ sudo firewall-cmd --reload
```

## 1.167 RHEL-09-251040 RHEL 9 network interfaces must not be in promiscuous mode. (Manual)

Level: CAT II

Configure network interfaces to turn off promiscuous mode unless approved by the
ISSO and documented.
Set the promiscuous mode of an interface to off with the following command:

```text
$ sudo ip link set dev <devicename> multicast off promisc off
```

## 1.168 RHEL-09-251045 RHEL 9 must enable hardening for the Berkeley Packet Filter just-in-time compiler. (Automated)

Level: CAT II

Configure RHEL 9 to enable hardening for the BPF JIT compiler by adding the following
line to a file, in the "/etc/sysctl.d" directory:

```text
net.core.bpf_jit_harden = 2
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.169 RHEL-09-252010 RHEL 9 must have the chrony package installed. (Automated)

Level: CAT II

The chrony package can be installed with the following command:

```text
$ sudo dnf install chrony
```

## 1.170 RHEL-09-252015 RHEL 9 chronyd service must be enabled. (Automated)

Level: CAT II

To enable the chronyd service run the following command:

```text
$ sudo systemctl enable --now chronyd
```

## 1.171 RHEL-09-252020 RHEL 9 must securely compare internal information system clocks at least every 24 hours. (Automated)

Level: CAT II

Configure RHEL 9 to securely compare internal information system clocks at least every
24 hours with an NTP server by adding/modifying the following line in the
/etc/chrony.conf file.

```text
server [ntp.server.name] iburst maxpoll 16
```

## 1.172 RHEL-09-252025 RHEL 9 must disable the chrony daemon from acting as a server. (Automated)

Level: CAT II

Configure RHEL 9 to disable the chrony daemon from acting as a server by
adding/modifying the following line in the /etc/chrony.conf file:

```text
port 0
```

## 1.173 RHEL-09-252030 RHEL 9 must disable network management of the chrony daemon. (Automated)

Level: CAT II

Configure RHEL 9 to disable network management of the chrony daemon by
adding/modifying the following line in the /etc/chrony.conf file:

```text
cmdport 0
```

## 1.174 RHEL-09-252035 RHEL 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured. (Manual)

Level: CAT II

Configure the operating system to use two or more name servers for DNS resolution
based on the DNS mode of the system.
If the NetworkManager DNS mode is set to "none", add the following lines to
"/etc/resolv.conf":

```text
nameserver [name server 1]
nameserver [name server 2]
```

Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers.
If the NetworkManager DNS mode is set to "default", add two DNS servers to a
NetworkManager connection using the following command:

```text
$ nmcli connection modify [connection name] ipv4.dns [name server 1],[name server 2]
```

Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers. Replace [connection name] with a valid NetworkManager connection name
on the system. Replace ipv4 with ipv6 if IPv6 DNS servers are used.

## 1.175 RHEL-09-252040 RHEL 9 must configure a DNS processing mode in Network Manager. (Manual)

Level: CAT II

Configure NetworkManager in RHEL 9 to use a DNS mode.
In "/etc/NetworkManager/NetworkManager.conf" add the following line in the "[main]"
section:

```text
dns = none
```

NetworkManager must be reloaded for the change to take effect.

```text
$ sudo systemctl reload NetworkManager
```

## 1.176 RHEL-09-252045 RHEL 9 must not have unauthorized IP tunnels configured. (Automated)

Level: CAT II

Remove all unapproved tunnels from the system, or document them with the ISSO.

## 1.177 RHEL-09-252050 RHEL 9 must be configured to prevent unrestricted mail relaying. (Automated)

Level: CAT II

Modify the postfix configuration file to restrict client connections to the local network with
the following command:

```text
$ sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 1.178 RHEL-09-252060 RHEL 9 must forward mail from postmaster to the root account using a postfix alias. (Automated)

Level: CAT II

Configure a valid email address as an alias for the root account.
Append the following line to "/etc/aliases":

```text
postmaster: root
```

Then, run the following command:

```text
$ sudo newaliases
```

## 1.179 RHEL-09-252065 RHEL 9 libreswan package must be installed. (Automated)

Level: CAT II

Install the libreswan service (if it is not already installed) with the following command:

```text
$ sudo dnf install libreswan
```

## 1.180 RHEL-09-252070 There must be no shosts.equiv files on RHEL 9. (Manual)

Level: CAT I

Remove any found "shosts.equiv" files from the system.

```text
$ sudo rm /[path]/[to]/[file]/shosts.equiv
```

## 1.181 RHEL-09-252075 There must be no .shosts files on RHEL 9. (Manual)

Level: CAT I

Remove any found ".shosts" files from the system.

```text
$ sudo rm /[path]/[to]/[file]/.shosts
```

## 1.182 RHEL-09-253010 RHEL 9 must be configured to use TCP syncookies. (Automated)

Level: CAT II

Configure RHEL 9 to use TCP syncookies.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.tcp_syncookies = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.183 RHEL-09-253015 RHEL 9 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Automated)

Level: CAT II

Configure RHEL 9 to ignore IPv4 ICMP redirect messages.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.accept_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.184 RHEL-09-253020 RHEL 9 must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Automated)

Level: CAT II

Configure RHEL 9 to ignore IPv4 source-routed packets.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.accept_source_route = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.185 RHEL-09-253025 RHEL 9 must log IPv4 packets with impossible addresses. (Automated)

Level: CAT II

Configure RHEL 9 to log martian packets on IPv4 interfaces.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.log_martians=1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.186 RHEL-09-253030 RHEL 9 must log IPv4 packets with impossible addresses by default. (Automated)

Level: CAT II

Configure RHEL 9 to log martian packets on IPv4 interfaces by default.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.default.log_martians=1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.187 RHEL-09-253035 RHEL 9 must use reverse path filtering on all IPv4 interfaces. (Automated)

Level: CAT II

Configure RHEL 9 to use reverse path filtering on all IPv4 interfaces.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.rp_filter = 1
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.188 RHEL-09-253040 RHEL 9 must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated)

Level: CAT II

Configure RHEL 9 to prevent IPv4 ICMP redirect messages from being accepted.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.default.accept_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.189 RHEL-09-253045 RHEL 9 must not forward IPv4 source-routed packets by default. (Automated)

Level: CAT II

Configure RHEL 9 to not forward IPv4 source-routed packets by default.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.default.accept_source_route = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.190 RHEL-09-253050 RHEL 9 must use a reverse-path filter for IPv4 network traffic when possible by default. (Automated)

Level: CAT II

Configure RHEL 9 to use reverse path filtering on IPv4 interfaces by default.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.default.rp_filter = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.191 RHEL-09-253055 RHEL 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Automated)

Level: CAT II

Configure RHEL 9 to not respond to IPv4 ICMP echoes sent to a broadcast address.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.192 RHEL-09-253060 RHEL 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs. (Automated)

Level: CAT II

Configure RHEL 9 to not log bogus ICMP errors:
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.193 RHEL-09-253065 RHEL 9 must not send Internet Control Message Protocol (ICMP) redirects. (Automated)

Level: CAT II

Configure RHEL 9 to not allow interfaces to perform IPv4 ICMP redirects.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.send_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.194 RHEL-09-253070 RHEL 9 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. (Automated)

Level: CAT II

Configure RHEL 9 to not allow interfaces to perform Internet Protocol version 4 (IPv4)
ICMP redirects by default.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.default.send_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.195 RHEL-09-253075 RHEL 9 must not enable IPv4 packet forwarding unless the system is a router. (Automated)

Level: CAT II

Configure RHEL 9 to not allow IPv4 packet forwarding, unless the system is a router.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.forwarding = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.196 RHEL-09-254010 RHEL 9 must not accept router advertisements on all IPv6 interfaces. (Automated)

Level: CAT II

Configure RHEL 9 to not accept router advertisements on all IPv6 interfaces unless the
system is a router.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.all.accept_ra = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.197 RHEL-09-254015 RHEL 9 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. (Automated)

Level: CAT II

Configure RHEL 9 to ignore IPv6 ICMP redirect messages.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.all.accept_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.198 RHEL-09-254020 RHEL 9 must not forward IPv6 source-routed packets. (Automated)

Level: CAT II

Configure RHEL 9 to not forward IPv6 source-routed packets.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.all.accept_source_route = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.199 RHEL-09-254025 RHEL 9 must not enable IPv6 packet forwarding unless the system is a router. (Automated)

Level: CAT II

Configure RHEL 9 to not allow IPv6 packet forwarding, unless the system is a router.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.all.forwarding = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.200 RHEL-09-254030 RHEL 9 must not accept router advertisements on all IPv6 interfaces by default. (Automated)

Level: CAT II

Configure RHEL 9 to not accept router advertisements on all IPv6 interfaces by default
unless the system is a router.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.default.accept_ra = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.201 RHEL-09-254035 RHEL 9 must prevent IPv6 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated)

Level: CAT II

Configure RHEL 9 to prevent IPv6 ICMP redirect messages from being accepted.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.default.accept_redirects = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.202 RHEL-09-254040 RHEL 9 must not forward IPv6 source-routed packets by default. (Automated)

Level: CAT II

Configure RHEL 9 to not forward IPv6 source-routed packets by default.
Add or edit the following line in a single system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv6.conf.default.accept_source_route = 0
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.203 RHEL-09-255010 All RHEL 9 networked systems must have SSH installed. (Automated)

Level: CAT II

The openssh-server package can be installed with the following command:

```text
$ sudo dnf install openssh-server
```

## 1.204 RHEL-09-255015 All RHEL 9 networked systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for transmission. (Automated)

Level: CAT II

To enable the sshd service run the following command:

```text
$ systemctl enable --now sshd
```

## 1.205 RHEL-09-255020 RHEL 9 must have the openssh-clients package installed. (Automated)

Level: CAT II

The openssh-clients package can be installed with the following command:

```text
$ sudo dnf install openssh-clients
```

## 1.206 RHEL-09-255025 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a SSH logon. (Automated)

Level: CAT II

Configure RHEL 9 to display the Standard Mandatory DOD Notice and Consent Banner
before granting access to the system via ssh.
Edit the "etc/ssh/sshd_config" file or a file in "/etc/ssh/sshd_config.d" to uncomment the
banner keyword and configure it to point to a file that will contain the logon banner (this
file may be named differently or be in a different location if using a version of SSH that
is provided by a third-party vendor).
An example configuration line is:

```text
Banner /etc/issue
```

## 1.207 RHEL-09-255030 RHEL 9 must log SSH connection attempts and failures to the server. (Automated)

Level: CAT II

Configure RHEL 9 to log connection attempts add or modify the following line in
"/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d".

```text
LogLevel VERBOSE
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.208 RHEL-09-255035 RHEL 9 SSHD must accept public key authentication. (Automated)

Level: CAT II

To configure the system, add or modify the following line in "/etc/ssh/sshd_config" or in
a file in "/etc/ssh/sshd_config.d".

```text
PubkeyAuthentication yes
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.209 RHEL-09-255040 RHEL 9 SSHD must not allow blank passwords. (Automated)

Level: CAT I

To configure the system to prevent SSH users from logging on with blank passwords
edit the following line in "/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d":

```text
PermitEmptyPasswords no
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.210 RHEL-09-255045 RHEL 9 must not permit direct logons to the root account using remote access via SSH. (Automated)

Level: CAT II

To configure the system to prevent SSH users from logging on directly as root add or
modify the following line in "/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d".

```text
PermitRootLogin no
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.211 RHEL-09-255050 RHEL 9 must enable the Pluggable Authentication Module (PAM) interface for SSHD. (Automated)

Level: CAT I

Configure the RHEL 9 SSHD to use the UsePAM interface by adding or modifying the
following line in "/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d".

```text
UsePAM yes
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.212 RHEL-09-255055 RHEL 9 SSH daemon must be configured to use system-wide crypto policies (Automated)

Level: CAT II

Configure the RHEL 9 SSH daemon to use system-wide crypto policies by running the
following commands:

```text
$ sudo dnf reinstall openssh-server
```

## 1.213 RHEL-09-255060 RHEL 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections. (Automated)

Level: CAT II

Configure the RHEL 9 SSH daemon to use systemwide crypto policies.
Reinstall OpenSSH client package contents with the following command:

```text
$ sudo dnf -y reinstall openssh
```

## 1.214 RHEL-09-255064 The RHEL 9 SSH client must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH client connections. (Manual)

Level: CAT II

Configure the SSH client to use only ciphers employing FIPS 140-3 approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
```

Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.215 RHEL-09-255065 The RHEL 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Manual)

Level: CAT II

Configure the RHEL 9 SSH server to use only ciphers employing FIPS 140-3 approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
```

Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.216 RHEL-09-255070 The RHEL 9 SSH client must be configured to use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH client connections. (Manual)

Level: CAT II

Configure the SSH client to use only MACs employing FIPS 140-3 approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
```

Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.217 RHEL-09-255075 The RHEL 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Manual)

Level: CAT II

Configure the RHEL 9 SSH server to use only MACs employing FIPS 140-3 approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
```

Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.218 RHEL-09-255080 RHEL 9 must not allow a noncertificate trusted host SSH logon to the system. (Automated)

Level: CAT II

To configure RHEL 9 to not allow a noncertificate trusted host SSH logon to the system,
add or modify the following line in "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d".

```text
HostbasedAuthentication no
```

Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.219 RHEL-09-255085 RHEL 9 must not allow users to override SSH environment variables. (Automated)

Level: CAT II

Configure the RHEL 9 SSH daemon to not allow unattended or automatic logon to the
system by editing the following line in the "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d":

```text
PermitUserEnvironment no
```

Restart the SSH daemon for the setting to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.220 RHEL-09-255090 RHEL 9 must force a frequent session key renegotiation for SSH connections to the server. (Automated)

Level: CAT II

Configure RHEL 9 to force a frequent session key renegotiation for SSH connections to
the server by adding or modifying the following line in the "/etc/ssh/sshd_config" or in a
file in "/etc/ssh/sshd_config.d":

```text
RekeyLimit 1G 1h
```

Restart the SSH daemon for the settings to take effect.

```text
$ sudo systemctl restart sshd.service
```

## 1.221 RHEL-09-255095 RHEL 9 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)

Level: CAT II

Note: This setting must be applied in conjunction with RHEL-09-255100 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has become unresponsive.
Modify or append the following lines in the "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d":

```text
ClientAliveCountMax 1
```

For the changes to take effect, the SSH daemon must be restarted.

```text
$ sudo systemctl restart sshd.service
```

## 1.222 RHEL-09-255100 RHEL 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)

Level: CAT II

Note: This setting must be applied in conjunction with RHEL-09-255095 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has been unresponsive for 10 minutes.
Modify or append the following lines in the "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d":

```text
ClientAliveInterval 600
```

For the changes to take effect, the SSH daemon must be restarted.

```text
$ sudo systemctl restart sshd.service
```

## 1.223 RHEL-09-255105 RHEL 9 SSH server configuration file must be group-owned by root. (Automated)

Level: CAT II

Configure the "/etc/ssh/sshd_config" file and the contents of "/etc/ssh/sshd_config.d" to
be group-owned by root with the following command:

```text
$ sudo chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
```

## 1.224 RHEL-09-255110 RHEL 9 SSH server configuration file must be owned by root. (Automated)

Level: CAT II

Configure the "/etc/ssh/sshd_config" file and the contents of "/etc/ssh/sshd_config.d" to
be owned by root with the following command:

```text
$ sudo chown -R root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
```

## 1.225 RHEL-09-255115 RHEL 9 SSH server configuration files' permissions must not be modified. (Manual)

Level: CAT II

Run the following commands to restore the correct permissions of OpenSSH server
configuration files:

```text
$ sudo dnf reinstall -y openssh-server
$ rpm --setugids openssh-server
$ rpm --setperms openssh-server
```

## 1.226 RHEL-09-255120 RHEL 9 SSH private host key files must have mode 0640 or less permissive. (Automated)

Level: CAT II

Configure the mode of SSH private host key files under "/etc/ssh" to "0640" with the
following command:

```text
$ sudo chmod 0640 /etc/ssh/ssh_host*key
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.227 RHEL-09-255125 RHEL 9 SSH public host key files must have mode 0644 or less permissive. (Automated)

Level: CAT II

Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
$ sudo chmod 0644 /etc/ssh/*key.pub
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.228 RHEL-09-255130 RHEL 9 SSH daemon must not allow compression or must only allow compression after successful authentication. (Automated)

Level: CAT II

Configure the SSH daemon to not allow compression.
Uncomment the "Compression" keyword in "/etc/ssh/sshd_config" on the system and
set the value to "delayed" or "no":

```text
Compression no
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.229 RHEL-09-255135 RHEL 9 SSH daemon must not allow GSSAPI authentication. (Automated)

Level: CAT II

Configure the SSH daemon to not allow GSSAPI authentication.
Add or uncomment the following line to "/etc/ssh/sshd_config" or to a file in
"/etc/ssh/sshd_config.d" and set the value to "no":

```text
GSSAPIAuthentication no
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.230 RHEL-09-255140 RHEL 9 SSH daemon must not allow Kerberos authentication. (Automated)

Level: CAT II

Configure the SSH daemon to not allow Kerberos authentication.
Add the following line in "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "no":

```text
KerberosAuthentication no
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.231 RHEL-09-255145 RHEL 9 SSH daemon must not allow rhosts authentication. (Automated)

Level: CAT II

Configure the SSH daemon to not allow rhosts authentication.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "yes":

```text
IgnoreRhosts yes
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.232 RHEL-09-255150 RHEL 9 SSH daemon must not allow known hosts authentication. (Automated)

Level: CAT II

Configure the SSH daemon to not allow known hosts authentication.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "yes":

```text
IgnoreUserKnownHosts yes
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.233 RHEL-09-255155 RHEL 9 SSH daemon must disable remote X connections for interactive users. (Automated)

Level: CAT II

Configure the SSH daemon to not allow X11 forwarding.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "no":

```text
X11forwarding no
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.234 RHEL-09-255160 RHEL 9 SSH daemon must perform strict mode checking of home directory configuration files. (Automated)

Level: CAT II

Configure the SSH daemon to perform strict mode checking of home directory
configuration files.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "yes":

```text
StrictModes yes
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.235 RHEL-09-255165 RHEL 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon. (Automated)

Level: CAT II

Configure the SSH daemon to provide users with feedback on when account accesses
last occurred.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "yes":

```text
PrintLastLog yes
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.236 RHEL-09-255175 RHEL 9 SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated)

Level: CAT II

Configure the SSH daemon to prevent remote hosts from connecting to the proxy
display.
Add the following line to "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d", or
uncomment the line and set the value to "yes":

```text
X11UseLocalhost yes
```

The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.237 RHEL-09-271010 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Automated)

Level: CAT II

Configure RHEL 9 to display the Standard Mandatory DOD Notice and Consent Banner
before granting access to the system via a graphical user logon.
Create a database to contain the system-wide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/01-banner-message
```

Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
[org/gnome/login-screen]
banner-message-enable=true
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.238 RHEL-09-271015 RHEL 9 must prevent a user from overriding the banner-message-enable setting for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding the banner setting for graphical
user interfaces.
Create a database to contain the systemwide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:

```text
/org/gnome/login-screen/banner-message-enable
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.239 RHEL-09-271020 RHEL 9 must disable the graphical user interface automount function unless required. (Automated)

Level: CAT II

Configure the GNOME desktop to disable automated mounting of removable media.
The dconf settings can be edited in the /etc/dconf/db/* location.
Update the [org/gnome/desktop/media-handling] section of the "/etc/dconf/db/local.d/00-
security-settings" database file and add or update the following lines:

```text
[org/gnome/desktop/media-handling]
automount-open=false
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.240 RHEL-09-271025 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface automount function. (Manual)

Level: CAT II

Configure the GNOME desktop to not allow a user to change the setting that disables
automated mounting of removable media.
Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user modification:

```text
/org/gnome/desktop/media-handling/automount-open
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.241 RHEL-09-271030 RHEL 9 must disable the graphical user interface autorun function unless required. (Automated)

Level: CAT II

Configure the GNOME desktop to disable the autorun function on removable media.
The dconf settings can be edited in the /etc/dconf/db/* location.
Update the [org/gnome/desktop/media-handling] section of the "/etc/dconf/db/local.d/00-
security-settings" database file and add or update the following lines:

```text
[org/gnome/desktop/media-handling]
autorun-never=true
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.242 RHEL-09-271035 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface autorun function. (Automated)

Level: CAT II

Configure the GNOME desktop to not allow a user to change the setting that disables
autorun on removable media.
Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user modification:

```text
/org/gnome/desktop/media-handling/autorun-never
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.243 RHEL-09-271040 RHEL 9 must not allow unattended or automatic logon via the graphical user interface. (Automated)

Level: CAT I

Configure the GNOME desktop display manager to disable automatic login.
Set AutomaticLoginEnable to false in the [daemon] section in /etc/gdm/custom.conf. For
example:

```text
[daemon]
AutomaticLoginEnable=false
```

## 1.244 RHEL-09-271045 RHEL 9 must be able to initiate directly a session lock for all connection types using smart card when the smart card is removed. (Automated)

Level: CAT II

Configure RHEL 9 to enable a user's session lock until that user re-establishes access
using established identification and authentication procedures.
Select or create an authselect profile and incorporate the "with-smartcard-lock-on-
removal" feature with the following example:

```text
$ sudo authselect select sssd with-smartcard with-smartcard-lock-on-removal
```

Alternatively, the dconf settings can be edited in the /etc/dconf/db/* location.
Add or update the [org/gnome/settings-daemon/peripherals/smartcard] section of the
/etc/dconf/db/local.d/00-security-settings" database file and add or update the following
lines:

```text
[org/gnome/settings-daemon/peripherals/smartcard]
removal-action='lock-screen'
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.245 RHEL-09-271050 RHEL 9 must prevent a user from overriding the disabling of the graphical user smart card removal action. (Automated)

Level: CAT II

Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user override of the smart card removal action:

```text
/org/gnome/settings-daemon/peripherals/smartcard/removal-action
```

Then update the dconf system databases:

```text
$ sudo dconf update
```

## 1.246 RHEL-09-271055 RHEL 9 must enable a user session lock until that user re-establishes access using established identification and authentication procedures for graphical user sessions. (Automated)

Level: CAT II

Configure RHEL 9 to enable a user's session lock until that user re-establishes access
using established identification and authentication procedures.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following example:

```text
$ sudo vi /etc/dconf/db/local.d/00-screensaver
```

Edit the "[org/gnome/desktop/screensaver]" section of the database file and add or
update the following lines:

```text
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.247 RHEL-09-271060 RHEL 9 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:

```text
/org/gnome/desktop/screensaver/lock-enabled
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.248 RHEL-09-271065 RHEL 9 must automatically lock graphical user sessions after 15 minutes of inactivity. (Automated)

Level: CAT II

Configure RHEL 9 to initiate a screensaver after a 15-minute period of inactivity for
graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/00-screensaver
```

Edit /etc/dconf/db/local.d/00-screensaver and add or update the following lines:

```text
[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.249 RHEL-09-271070 RHEL 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:

```text
/org/gnome/desktop/session/idle-delay
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.250 RHEL-09-271075 RHEL 9 must initiate a session lock for graphical user interfaces when the screensaver is activated. (Automated)

Level: CAT II

Configure RHEL 9 to initiate a session lock for graphical user interfaces when a
screensaver is activated.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/00-screensaver [org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
$ sudo dconf update
```

## 1.251 RHEL-09-271080 RHEL 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:

```text
/org/gnome/desktop/screensaver/lock-delay
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.252 RHEL-09-271085 RHEL 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding the picture-uri setting for graphical
user interfaces.
In the file "/etc/dconf/db/local.d/00-security-settings", add or update the following lines:

```text
[org/gnome/desktop/screensaver]
picture-uri=''
```

Prevent user modification by adding the following line to "/etc/dconf/db/local.d/locks/00-
security-settings-lock":

```text
/org/gnome/desktop/screensaver/picture-uri
```

Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.253 RHEL-09-271090 RHEL 9 effective dconf policy must match the policy keyfiles. (Manual)

Level: CAT II

Update the dconf databases by running the following command:

```text
$ sudo dconf update
```

## 1.254 RHEL-09-271095 RHEL 9 must disable the ability of a user to restart the system from the login screen. (Automated)

Level: CAT II

Configure RHEL 9 to disable a user's ability to restart the system.

```text
$ gsettings set org.gnome.login-screen disable-restart-buttons true
```

Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.255 RHEL-09-271100 RHEL 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to prevent a user from overriding the disable-restart-buttons setting
for graphical user interfaces.
Create a database to contain the systemwide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following line to prevent nonprivileged users from modifying it:

```text
/org/gnome/login-screen/disable-restart-buttons
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.256 RHEL-09-271105 RHEL 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot. (Manual)

Level: CAT II

Configure RHEL 9 to ignore the Ctrl-Alt-Del sequence in the GNOME desktop.
Run the following command to set the media-keys logout setting:

```text
$ gsettings set org.gnome.settings-daemon.plugins.media-keys logout "['']"
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.257 RHEL-09-271110 RHEL 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface. (Automated)

Level: CAT II

Configure RHEL 9 to disallow the user changing the Ctrl-Alt-Del sequence in the
GNOME desktop.
Create a database to contain the systemwide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following line to the session locks file to prevent nonprivileged users from
modifying the Ctrl-Alt-Del setting:

```text
/org/gnome/settings-daemon/plugins/media-keys/logout
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.258 RHEL-09-271115 RHEL 9 must disable the user list at logon for graphical user interfaces. (Automated)

Level: CAT II

Configure RHEL 9 to disable the user list at logon for graphical user interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/02-login-screen
[org/gnome/login-screen]
disable-user-list=true
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.259 RHEL-09-291010 RHEL 9 must be configured to disable USB mass storage. (Automated)

Level: CAT II

To configure the system to prevent the usb-storage kernel module from being loaded,
add the following lines to the file "/etc/modprobe.d/usb-storage.conf" (or create "usb-
storage.conf" if it does not exist):

```text
install usb-storage /bin/false
blacklist usb-storage
```

## 1.260 RHEL-09-291015 RHEL 9 must have the USBGuard package installed. (Automated)

Level: CAT II

Install the usbguard package with the following command:

```text
$ sudo dnf install usbguard
```

Enable the service to start on boot and then start it with the following commands:

```text
$ sudo systemctl enable usbguard
$ sudo systemctl start usbguard
```

Verify the status of the service with the following command:

```text
$ sudo systemctl status usbguard
```

Note: usbguard will need to be configured to allow authorized devices once it is enabled
on RHEL 9.

## 1.261 RHEL-09-291020 RHEL 9 must have the USBGuard package enabled. (Automated)

Level: CAT II

To enable the USBGuard service run the following command:

```text
$ sudo systemctl enable --now usbguard
```

## 1.262 RHEL-09-291025 RHEL 9 must enable Linux audit logging for the USBGuard daemon. (Automated)

Level: CAT III

Configure RHEL 9 USBGuard AuditBackend to use the audit system.
Add or edit the following line in /etc/usbguard/usbguard-daemon.conf

```text
AuditBackend=LinuxAudit
```

## 1.263 RHEL-09-291030 RHEL 9 must block unauthorized peripherals before establishing a connection. (Manual)

Level: CAT II

Configure the operating system to enable the blocking of unauthorized peripherals with
the following command:
Note: This command must be run from a root shell and will create an allow list for any
usb devices currently connected to the system.

```text
# usbguard generate-policy --no-hash > /etc/usbguard/rules.conf
```

Note: Enabling and starting usbguard without properly configuring it for an individual
system will immediately prevent any access over a usb device such as a keyboard or
mouse.

## 1.264 RHEL-09-291035 RHEL 9 Bluetooth must be disabled. (Automated)

Level: CAT II

Configure RHEL 9 to disable the Bluetooth adapter when not in use.
Create or modify the "/etc/modprobe.d/bluetooth.conf" file with the following lines:

```text
install bluetooth /bin/false
blacklist bluetooth
```

Reboot the system for the settings to take effect.

## 1.265 RHEL-09-291040 RHEL 9 wireless network adapters must be disabled. (Automated)

Level: CAT II

Configure the system to disable all wireless network interfaces with the following
command:

```text
$ nmcli radio all off
```

## 1.266 RHEL-09-411010 RHEL 9 user account passwords for new users or password changes must have a 60-day maximum password lifetime restriction in /etc/login.defs. (Automated)

Level: CAT II

Configure RHEL 9 to enforce a 60-day maximum password lifetime.
Add or modify the following line in the "/etc/login.defs" file:

```text
PASS_MAX_DAYS 60
```

## 1.267 RHEL-09-411015 RHEL 9 user account passwords must have a 60-day maximum password lifetime restriction. (Automated)

Level: CAT II

Configure noncompliant accounts to enforce a 60-day maximum password lifetime
restriction.

```text
passwd -x 60 [user]
```

## 1.268 RHEL-09-411020 All RHEL 9 local interactive user accounts must be assigned a home directory upon creation. (Automated)

Level: CAT II

Configure RHEL 9 to assign home directories to all new local interactive users by
setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows.

```text
CREATE_HOME yes
```

## 1.269 RHEL-09-411025 RHEL 9 must set the umask value to 077 for all local interactive user accounts. (Manual)

Level: CAT II

Remove the umask statement from all local interactive user's initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the information system security officer, but the user
agreement for access to the account must specify that the local interactive user must
log on to their account first and then switch the user to the application account with the
correct option to gain the account's environment variables.

## 1.270 RHEL-09-411030 RHEL 9 duplicate User IDs (UIDs) must not exist for interactive users. (Automated)

Level: CAT II

Edit the file "/etc/passwd" and provide each interactive user account that has a duplicate
UID with a unique UID.

## 1.271 RHEL-09-411035 RHEL 9 system accounts must not have an interactive login shell. (Automated)

Level: CAT II

Configure RHEL 9 so that all noninteractive accounts on the system do not have an
interactive shell assigned to them.
If the system account needs a shell assigned for mission operations, document the
need with the information system security officer (ISSO).
Run the following command to disable the interactive shell for a specific noninteractive
user account:
Replace with the user that has a login shell.

```text
$ sudo usermod --shell /sbin/nologin <user>
```

Do not perform the steps in this section on the root account. Doing so will cause the
system to become inaccessible.

## 1.272 RHEL-09-411040 RHEL 9 must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure the operating system to expire temporary accounts after 72 hours with the
following command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.273 RHEL-09-411045 All RHEL 9 interactive users must have a primary group that exists. (Automated)

Level: CAT II

Configure the system so that all GIDs are referenced in "/etc/passwd" are defined in
"/etc/group".
Edit the file "/etc/passwd" and ensure that every user's GID is a valid GID.

## 1.274 RHEL-09-411050 RHEL 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)

Level: CAT II

Configure RHEL 9 to disable account identifiers after 35 days of inactivity after the
password expiration.
Run the following command to change the configuration for useradd:

```text
$ sudo useradd -D -f 35
```

The recommendation is 35 days, but a lower value is acceptable.

## 1.275 RHEL-09-411055 Executable search paths within the initialization files of all local interactive RHEL 9 users must only contain paths that resolve to the system default or the users home directory. (Automated)

Level: CAT II

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.

## 1.276 RHEL-09-411060 All RHEL 9 local interactive users must have a home directory assigned in the /etc/passwd file. (Automated)

Level: CAT II

Create and assign home directories to all local interactive users on RHEL 9 that
currently do not have a home directory assigned.

## 1.277 RHEL-09-411065 All RHEL 9 local interactive user home directories defined in the /etc/passwd file must exist. (Automated)

Level: CAT II

Create home directories to all local interactive users that currently do not have a home
directory assigned. Use the following commands to create the user home directory
assigned in "/etc/ passwd":
Note: The example will be for the user wadea, who has a home directory of
"/home/wadea", a user identifier (UID) of "wadea", and a Group Identifier (GID) of "users
assigned" in "/etc/passwd".

```text
$ sudo mkdir /home/wadea
$ sudo chown wadea /home/wadea
$ sudo chgrp users /home/wadea
$ sudo chmod 0750 /home/wadea
```

## 1.278 RHEL-09-411070 All RHEL 9 local interactive user home directories must be group-owned by the home directory owner's primary group. (Automated)

Level: CAT II

Change the group owner of a local interactive user's home directory to the group found
in "/etc/passwd". To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user "wadea", who has a home directory of
"/home/wadea", and has a primary group of users.

```text
$ sudo chgrp users /home/wadea
```

## 1.279 RHEL-09-411075 RHEL 9 must automatically lock an account when three unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure RHEL 9 to lock an account when three unsuccessful logon attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
deny = 3
```

## 1.280 RHEL-09-411080 RHEL 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)

Level: CAT II

To configure RHEL 9 to lock out the "root" account after a number of incorrect logon
attempts using "pam_faillock.so", first enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Edit the "/etc/security/faillock.conf" by uncommenting or adding the following line:

```text
even_deny_root
```

## 1.281 RHEL-09-411085 RHEL 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)

Level: CAT II

To configure RHEL 9 to lock out the "root" account after a number of incorrect logon
attempts within 15 minutes using "pam_faillock.so", enable the feature using the
following command:

```text
$ sudo authselect enable-feature with-faillock
```

Then edit the "/etc/security/faillock.conf" file as follows:

```text
fail_interval = 900
```

## 1.282 RHEL-09-411090 RHEL 9 must maintain an account lock until the locked account is released by an administrator. (Automated)

Level: CAT II

Configure RHEL 9 to lock an account until released by an administrator after three
unsuccessful logon attempts with the command:

```text
$ sudo authselect enable-feature with-faillock
```

Edit the "/etc/security/faillock.conf" file as follows:

```text
unlock_time = 0
```

## 1.283 RHEL-09-411095 RHEL 9 must not have unauthorized accounts. (Manual)

Level: CAT II

Remove unauthorized local interactive user accounts with the following command
where \<unauthorized_user\> is the unauthorized account:

```text
$ sudo userdel  <unauthorized_user>
```

## 1.284 RHEL-09-411100 The root account must be the only account having unrestricted access to RHEL 9 system. (Automated)

Level: CAT I

Change the UID of any account on the system, other than root, that has a UID of "0".
If the account is associated with system commands or applications, the UID should be
changed to one greater than "0" but less than "1000". Otherwise, assign a UID of
greater than "1000" that has not already been assigned.

## 1.285 RHEL-09-411105 RHEL 9 must ensure account lockouts persist. (Automated)

Level: CAT II

Configure RHEL 9 maintain the contents of the faillock directory after a reboot.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
dir = /var/log/faillock
```

## 1.286 RHEL-09-411110 RHEL 9 groups must have unique Group ID (GID). (Automated)

Level: CAT II

Edit the file "/etc/group" and provide each group that has a duplicate GID with a unique
GID.

## 1.287 RHEL-09-411115 Local RHEL 9 initialization files must not execute world-writable programs. (Automated)

Level: CAT II

Set the mode on files being executed by the local initialization files with the following
command:

```text
$ sudo chmod 0755 <file>
```

## 1.288 RHEL-09-412035 RHEL 9 must automatically exit interactive command shell user sessions after 10 minutes of inactivity. (Automated)

Level: CAT II

Configure RHEL 9 to exit interactive command shell user sessions after 10 minutes of
inactivity.
Add or edit the following line in "/etc/profile.d/tmout.sh":

```text
#!/bin/bash
declare -xr TMOUT=600
```

## 1.289 RHEL-09-412040 RHEL 9 must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated)

Level: CAT III

Configure RHEL 9 to limit the number of concurrent sessions to "10" for all accounts
and/or account types.
Add the following line to the top of the /etc/security/limits.conf or in a ".conf" file defined
in /etc/security/limits.d/:

```text
* hard maxlogins 10
```

## 1.290 RHEL-09-412045 RHEL 9 must log username information when unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure RHEL 9 to log username information when unsuccessful logon attempts
occur.
Enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
audit
```

## 1.291 RHEL-09-412050 RHEL 9 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated)

Level: CAT II

Configure the RHEL 9 to enforce a delay of at least four seconds between logon
prompts following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to 4 or greater:

```text
FAIL_DELAY 4
```

## 1.292 RHEL-09-412055 RHEL 9 must define default permissions for the bash shell. (Automated)

Level: CAT II

Configure RHEL 9 to define default permissions for all authenticated users using the
bash shell.
Add or edit the lines for the "umask" parameter in the "/etc/bashrc" file to "077":

```text
umask 077
```

## 1.293 RHEL-09-412060 RHEL 9 must define default permissions for the c shell. (Automated)

Level: CAT II

Configure RHEL 9 to define default permissions for all authenticated users using the c
shell.
Add or edit the lines for the "umask" parameter in the "/etc/csh.cshrc" file to "077":

```text
umask 077
```

## 1.294 RHEL-09-412065 RHEL 9 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Automated)

Level: CAT II

Configure RHEL 9 to define default permissions for all authenticated users in such a
way that the user can only read and modify their own files.
Add or edit the lines for the "UMASK" parameter in the "/etc/login.defs" file to "077":

```text
UMASK 077
```

## 1.295 RHEL-09-412070 RHEL 9 must define default permissions for the system default profile. (Automated)

Level: CAT II

Configure RHEL 9 to define default permissions for all authenticated users in such a
way that the user can only read and modify their own files.
Add or edit the lines for the "umask" parameter in the "/etc/profile" file to "077":

```text
umask 077
```

## 1.296 RHEL-09-412075 RHEL 9 must display the date and time of the last successful account logon upon logon. (Automated)

Level: CAT III

Configure RHEL 9 to provide users with feedback on when account accesses last
occurred by setting the required configuration options in "/etc/pam.d/postlogin".
Add the following line to the top of "/etc/pam.d/postlogin":

```text
session required pam_lastlog.so showfailed
```

## 1.297 RHEL-09-412080 RHEL 9 must terminate idle user sessions. (Automated)

Level: CAT II

Configure RHEL 9 to log out idle sessions by editing the /etc/systemd/logind.conf file
with the following line:

```text
StopIdleSessionSec=900
```

The "logind" service must be restarted for the changes to take effect. To restart the
"logind" service, run the following command:

```text
$ sudo systemctl restart systemd-logind
```

## 1.298 RHEL-09-431010 RHEL 9 must use a Linux Security Module configured to enforce limits on system services. (Automated)

Level: CAT I

Configure RHEL 9 to verify correct operation of security functions.
Edit the file "/etc/selinux/config" and add or modify the following line:

```text
SELINUX=enforcing
```

A reboot is required for the changes to take effect.

## 1.299 RHEL-09-431015 RHEL 9 must enable the SELinux targeted policy. (Automated)

Level: CAT II

Configure RHEL 9 to use the targetd SELINUX policy.
Edit the file "/etc/selinux/config" and add or modify the following line:

```text
SELINUXTYPE=targeted
```

A reboot is required for the changes to take effect.

## 1.300 RHEL-09-431016 RHEL 9 must elevate the SELinux context when an administrator calls the sudo command. (Manual)

Level: CAT II

Configure RHEL 9 to elevate the SELinux context when an administrator calls the sudo
command.
Edit a file in the "/etc/sudoers.d" directory with the following command:

```text
$ sudo visudo -f /etc/sudoers.d/<customfile>
```

Use the following example to build the in the /etc/sudoers.d directory to allow any
administrator belonging to a designated sudoers admin group to elevate their SELinux
context with the use of the sudo command:

```text
%{designated_group_or_user_name} ALL=(ALL) TYPE=sysadm_t ROLE=sysadm_r ALL
```

Remove any configurations that conflict with the above from the following locations:

```text
/etc/sudoers
/etc/sudoers.d/
```

## 1.301 RHEL-09-431020 RHEL 9 must configure SELinux context type to allow the use of a nondefault faillock tally directory. (Automated)

Level: CAT II

Configure RHEL 9 to allow the use of a nondefault faillock tally directory while SELinux
enforces a targeted policy.
First enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Create a nondefault faillock tally directory (if it does not already exist) with the following
example:

```text
$ sudo mkdir /var/log/faillock
```

Then add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
dir = /var/log/faillock
```

Update the /etc/selinux/targeted/contexts/files/file_contexts.local with "faillog_t" context
type for the nondefault faillock tally directory with the following command:

```text
$ sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Next, update the context type of the nondefault faillock directory/subdirectories and files
with the following command:

```text
$ sudo restorecon -R -v /var/log/faillock
```

## 1.302 RHEL-09-431025 RHEL 9 must have policycoreutils package installed. (Automated)

Level: CAT II

The policycoreutils package can be installed with the following command:

```text
$ sudo dnf install policycoreutils
```

## 1.303 RHEL-09-431030 RHEL 9 policycoreutils-python-utils package must be installed. (Automated)

Level: CAT II

Install the policycoreutils-python-utils service package (if the policycoreutils-python-utils
service is not already installed) with the following command:

```text
$ sudo dnf install policycoreutils-python-utils
```

## 1.304 RHEL-09-432010 RHEL 9 must have the sudo package installed. (Automated)

Level: CAT II

The sudo package can be installed with the following command:

```text
$ sudo dnf install sudo
```

## 1.305 RHEL-09-432015 RHEL 9 must require reauthentication when using the "sudo" command. (Automated)

Level: CAT II

Configure RHEL 9 to reauthenticate "sudo" commands after the specified timeout:
Add the following line to "/etc/sudoers" or a file in "/etc/sudoers.d":

```text
Defaults timestamp_timeout=0
```

## 1.306 RHEL-09-432020 RHEL 9 must use the invoking user's password for privilege escalation when using "sudo". (Manual)

Level: CAT II

Define the following in the Defaults section of the /etc/sudoers file or a single
configuration file in the /etc/sudoers.d/ directory:

```text
Defaults !targetpw
Defaults !rootpw
Defaults !runaspw
```

## 1.307 RHEL-09-432025 RHEL 9 must require users to reauthenticate for privilege escalation. (Automated)

Level: CAT II

Configure RHEL 9 to not allow users to execute privileged actions without
authenticating.
Remove any occurrence of "!authenticate" found in "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory.

```text
$ sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.308 RHEL-09-432030 RHEL 9 must restrict privilege elevation to authorized personnel. (Automated)

Level: CAT II

Remove the following entries from the /etc/sudoers file or configuration file under
/etc/sudoers.d/:

```text
ALL     ALL=(ALL) ALL
ALL     ALL=(ALL:ALL) ALL
```

## 1.309 RHEL-09-432035 RHEL 9 must restrict the use of the "su" command. (Automated)

Level: CAT II

Configure RHEL 9 to require users to be in the "wheel" group to run "su" command.
In file "/etc/pam.d/su", uncomment the following line:
"#auth required pam_wheel.so use_uid"

```text
$ sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
```

If necessary, create a "wheel" group and add administrative users to the group.

## 1.310 RHEL-09-433010 RHEL 9 fapolicy module must be installed. (Automated)

Level: CAT II

The fapolicyd package can be installed with the following command:

```text
$ sudo dnf install fapolicyd
```

## 1.311 RHEL-09-433015 RHEL 9 fapolicy module must be enabled. (Automated)

Level: CAT II

Enable the fapolicyd with the following command:

```text
$ systemctl enable --now fapolicyd
```

## 1.312 RHEL-09-433016 The RHEL 9 fapolicy module must be configured to employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual)

Level: CAT II

Configure RHEL 9 to employ a deny-all, permit-by-exception application allow listing
policy with "fapolicyd".
With the "fapolicyd" installed and enabled, configure the daemon to function in
permissive mode until the allow list is built correctly to avoid system lockout. Do this by
editing the "/etc/fapolicyd/fapolicyd.conf" file with the following line:

```text
permissive = 1
```

Build the allow list in a file within the "/etc/fapolicyd/rules.d" directory, ensuring the last
rule is "deny perm=any all : all".
Once it is determined the allow list is built correctly, set the "fapolicyd" to enforcing
mode by editing the "permissive" line in the /etc/fapolicyd/fapolicyd.conf file.

```text
permissive = 0
```

## 1.313 RHEL-09-611010 RHEL 9 must ensure the password complexity module in the system-auth file is configured for three retries or less. (Automated)

Level: CAT II

Configure RHEL 9 to limit the "pwquality" retry option to "3".
Add or update the following line in the "/etc/security/pwquality.conf" file or a file in the
"/etc/security/pwquality.conf.d/" directory to contain the "retry" parameter:

```text
retry = 3
```

## 1.314 RHEL-09-611025 RHEL 9 must not allow blank or null passwords. (Automated)

Level: CAT I

If PAM is managed with authselect, use the following command to remove instances of
"nullok":

```text
$ sudo authselect enable-feature without-nullok
```

Otherwise, remove any instances of the "nullok" option in the "/etc/pam.d/password-
auth" and "/etc/pam.d/system-auth" files to prevent logons with empty passwords.
Note: Manual changes to the listed file may be overwritten by the "authselect" program.

## 1.315 RHEL-09-611030 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Automated)

Level: CAT II

Configure RHEL 9 to include the use of the pam_faillock.so module in the
/etc/pam.d/system-auth file.
If PAM is managed with authselect, enable the feature with the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Otherwise, add/modify the appropriate sections of the "/etc/pam.d/system-auth" file to
match the following lines:
Note: The "preauth" line must be listed before pam_unix.so.

```text
auth required pam_faillock.so preauth
auth required pam_faillock.so authfail
account required pam_faillock.so
```

## 1.316 RHEL-09-611035 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file. (Automated)

Level: CAT II

Configure RHEL 9 to include the use of the pam_faillock.so module in the
/etc/pam.d/password-auth file. If PAM is managed with authselect, enable the feature
with the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Otherwise, add/modify the appropriate sections of the "/etc/pam.d/password-auth" file to
match the following lines:
Note: The "preauth" line must be listed before pam_unix.so.

```text
auth required pam_faillock.so preauth
auth required pam_faillock.so authfail
account required pam_faillock.so
```

## 1.317 RHEL-09-611040 RHEL 9 must ensure the password complexity module is enabled in the password-auth file. (Automated)

Level: CAT II

Configure RHEL 9 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):

```text
password required pam_pwquality.so
```

## 1.318 RHEL-09-611045 RHEL 9 must ensure the password complexity module is enabled in the system-auth file. (Automated)

Level: CAT II

Configure RHEL 9 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/system-auth" file(or modify the line to have the
required value):

```text
password required pam_pwquality.so
```

## 1.319 RHEL-09-611050 RHEL 9 password-auth must be configured to use a sufficient number of hashing rounds. (Automated)

Level: CAT II

Configure RHEL 9 to use 100000 hashing rounds for hashing passwords.
Add or modify the following line in "/etc/pam.d/password-auth" and set "rounds" to
"100000".

```text
password sufficient pam_unix.so sha512 rounds=100000
```

Note: Running authselect will overwrite this value unless a custom authselect policy is
created.

## 1.320 RHEL-09-611055 RHEL 9 system-auth must be configured to use a sufficient number of hashing rounds. (Automated)

Level: CAT II

Configure RHEL 9 to use 100000 hashing rounds for hashing passwords.
Add or modify the following line in "/etc/pam.d/system-auth" and set "rounds" to 100000.

```text
password sufficient pam_unix.so sha512 rounds=100000
```

Note: Running authselect will overwrite this value unless a custom authselect policy is
created.

## 1.321 RHEL-09-611060 RHEL 9 must enforce password complexity rules for the root account. (Automated)

Level: CAT II

Configure RHEL 9 to enforce password complexity on the root account.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"enforce_for_root" parameter:

```text
enforce_for_root
```

## 1.322 RHEL-09-611065 RHEL 9 must enforce password complexity by requiring that at least one lowercase character be used. (Automated)

Level: CAT II

Configure RHEL 9 to enforce password complexity by requiring at least one lowercase
character be used by setting the "lcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "lcredit"
parameter:

```text
lcredit = -1
```

## 1.323 RHEL-09-611070 RHEL 9 must enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure RHEL 9 to enforce password complexity by requiring at least one numeric
character be used by setting the "dcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "dcredit"
parameter:

```text
dcredit = -1
```

## 1.324 RHEL-09-611075 RHEL 9 passwords for new users or password changes must have a 24 hours minimum password lifetime restriction in /etc/login.defs. (Automated)

Level: CAT II

Configure RHEL 9 to enforce 24 hours as the minimum password lifetime.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):

```text
PASS_MIN_DAYS 1
```

## 1.325 RHEL-09-611080 RHEL 9 passwords must have a 24 hours minimum password lifetime restriction in /etc/shadow. (Automated)

Level: CAT II

Configure noncompliant accounts to enforce a 24 hour minimum password lifetime:

```text
$ sudo passwd -n 1 [user]
```

## 1.326 RHEL-09-611085 RHEL 9 must require users to provide a password for privilege escalation. (Automated)

Level: CAT II

Configure RHEL 9 to not allow users to execute privileged actions without
authenticating with a password.
Remove any occurrence of "NOPASSWD" found in "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory.

```text
$ sudo find /etc/sudoers /etc/sudoers.d -type f -exec sed -i '/NOPASSWD/ s/^/# /g' {} \;
```

## 1.327 RHEL-09-611090 RHEL 9 passwords must be created with a minimum of 15 characters. (Automated)

Level: CAT II

Configure RHEL 9 to enforce a minimum 15-character password length.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "minlen"
parameter:

```text
minlen = 15
```

## 1.328 RHEL-09-611100 RHEL 9 must enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure RHEL 9 to enforce password complexity by requiring at least one special
character be used by setting the "ocredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ocredit"
parameter:

```text
ocredit = -1
```

## 1.329 RHEL-09-611105 RHEL 9 must prevent the use of dictionary words for passwords. (Automated)

Level: CAT II

Configure RHEL 9 to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"dictcheck" parameter:

```text
dictcheck=1
```

## 1.330 RHEL-09-611110 RHEL 9 must enforce password complexity by requiring that at least one uppercase character be used. (Automated)

Level: CAT II

Configure RHEL 9 to enforce password complexity by requiring that at least one
uppercase character be used by setting the "ucredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ucredit"
parameter:

```text
ucredit = -1
```

## 1.331 RHEL-09-611115 RHEL 9 must require the change of at least eight characters when passwords are changed. (Automated)

Level: CAT II

Configure RHEL 9 to require the change of at least eight of the total number of
characters when passwords are changed by setting the "difok" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "difok"
parameter:

```text
difok = 8
```

## 1.332 RHEL-09-611120 RHEL 9 must require the maximum number of repeating characters of the same character class be limited to four when passwords are changed. (Automated)

Level: CAT II

Configure RHEL 9 to require the change of the number of repeating characters of the
same character class when passwords are changed by setting the "maxclassrepeat"
option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"maxclassrepeat" parameter:

```text
maxclassrepeat = 4
```

## 1.333 RHEL-09-611125 RHEL 9 must require the maximum number of repeating characters be limited to three when passwords are changed. (Automated)

Level: CAT II

Configure RHEL 9 to require the change of the number of repeating consecutive
characters when passwords are changed by setting the "maxrepeat" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"maxrepeat" parameter:

```text
maxrepeat = 3
```

## 1.334 RHEL-09-611130 RHEL 9 must require the change of at least four character classes when passwords are changed. (Automated)

Level: CAT II

Configure RHEL 9 to require the change of at least four character classes when
passwords are changed by setting the "minclass" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"minclass" parameter:

```text
minclass = 4
```

## 1.335 RHEL-09-611135 RHEL 9 must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords. (Automated)

Level: CAT II

Configure RHEL 9 to use the SHA-512 algorithm for password hashing.
Add or change the following line in the "[defaults]" section of "/etc/libuser.conf" file:

```text
crypt_style = sha512
```

## 1.336 RHEL-09-611140 RHEL 9 must be configured to use the shadow file to store only encrypted representations of passwords. (Automated)

Level: CAT II

Configure RHEL 9 to store only SHA512 encrypted representations of passwords.
Add or update the following line in the "/etc/login.defs" file:

```text
ENCRYPT_METHOD SHA512
```

## 1.337 RHEL-09-611145 RHEL 9 must not be configured to bypass password requirements for privilege escalation. (Automated)

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Remove any occurrences of " pam_succeed_if " in the "/etc/pam.d/sudo" file.

## 1.338 RHEL-09-611155 RHEL 9 must not have accounts configured with blank or null passwords. (Automated)

Level: CAT II

Configure all accounts on RHEL 9 to have a password or lock the account with the
following commands:
Perform a password reset:

```text
$ sudo passwd [username]
```

To lock an account:

```text
$ sudo passwd -l [username]
```

## 1.339 RHEL-09-611160 RHEL 9 must use the common access card (CAC) smart card driver. (Manual)

Level: CAT II

Configure RHEL 9 to load the CAC driver.

```text
$ sudo opensc-tool --set-conf-entry app:default:card_driver:cac
```

Restart the pcscd service to apply the changes:

```text
$ sudo systemctl restart pcscd
```

## 1.340 RHEL-09-611165 RHEL 9 must enable certificate based smart card authentication. (Automated)

Level: CAT II

Edit the file "/etc/sssd/sssd.conf" or a configuration file in "/etc/sssd/conf.d" and add or
edit the following line:

```text
pam_cert_auth = True
```

## 1.341 RHEL-09-611170 RHEL 9 must implement certificate status checking for multifactor authentication. (Automated)

Level: CAT II

Configure RHEL 9 to implement certificate status checking for multifactor authentication.
Review the "/etc/sssd/conf.d/certificate_verification.conf" file to determine if the system
is configured to prevent OCSP or certificate verification.
Add the following line to the "/etc/sssd/conf.d/certificate_verification.conf" file:

```text
certificate_verification = ocsp_dgst=sha512
```

Set the correct ownership and permissions on the
"/etc/sssd/conf.d/certificate_verification.conf" file by running these commands:

```text
$ sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
$ sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.342 RHEL-09-611175 RHEL 9 must have the pcsc-lite package installed. (Automated)

Level: CAT II

The pcsc-lite package can be installed with the following command:

```text
$ sudo dnf install pcsc-lite
```

## 1.343 RHEL-09-611180 The pcscd service on RHEL 9 must be active. (Automated)

Level: CAT II

To enable the pcscd socket, run the following command:

```text
$ sudo systemctl enable --now pcscd.socket
```

## 1.344 RHEL-09-611185 RHEL 9 must have the opensc package installed. (Automated)

Level: CAT II

The opensc package can be installed with the following command:

```text
$ sudo dnf install opensc
```

## 1.345 RHEL-09-611190 RHEL 9, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)

Level: CAT II

Create a new private and public key pair that utilizes a passcode with the following
command:

```text
$ sudo ssh-keygen -n [passphrase]
```

## 1.346 RHEL-09-611195 RHEL 9 must require authentication to access emergency mode. (Automated)

Level: CAT II

Configure RHEL 9 to require authentication for emergency mode.
Add or modify the following line in the "/usr/lib/systemd/system/emergency.service" file:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
```

## 1.347 RHEL-09-611200 RHEL 9 must require authentication to access single-user mode. (Automated)

Level: CAT II

Configure RHEL 9 to require authentication for single-user mode.
Add or modify the following line in the "/usr/lib/systemd/system/rescue.service" file:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
```

## 1.348 RHEL-09-631010 RHEL 9, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual)

Level: CAT II

Configure RHEL 9, for PKI-based authentication, to validate certificates by constructing
a certification path (which includes status information) to an accepted trust anchor.
Obtain a valid copy of the DOD root CA file from the PKI CA certificate bundle from
cyber.mil and copy the DoD_PKE_CA_chain.pem into the following file:

```text
/etc/sssd/pki/sssd_auth_ca_db.pem
```

## 1.349 RHEL-09-631015 RHEL 9 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)

Level: CAT II

Configure RHEL 9 to map the authenticated identity to the user or group account by
adding or modifying the certmap section of the "/etc/sssd/sssd.conf" file based on the
following example:

```text
[certmap/testing.test/rule_name]
matchrule = .*EDIPI@mil
maprule = (userCertificate;binary={cert!bin})
domains = testing.test
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.350 RHEL-09-631020 RHEL 9 must prohibit the use of cached authenticators after one day. (Manual)

Level: CAT II

Configure the SSSD to prohibit the use of cached authentications after one day.
Edit the file "/etc/sssd/sssd.conf" or a configuration file in "/etc/sssd/conf.d" and add or
edit the following line just below the line [pam]:

```text
offline_credentials_expiration = 1
```

## 1.351 RHEL-09-651010 RHEL 9 must have the AIDE package installed. (Automated)

Level: CAT II

Install AIDE, initialize it, and perform a manual check.
Install AIDE:

```text
$ sudo dnf install aide
```

Initialize AIDE:

```text
$ sudo /usr/sbin/aide --init
```

Example output:

```text
Start timestamp: 2023-06-05 10:09:04 -0600 (AIDE 0.16)
AIDE initialized database at /var/lib/aide/aide.db.new.gz
Number of entries:      86833 ---------------------------------------------------
The attributes of the (uncompressed) database(s): ---------------------------------------------------/var/lib/aide/aide.db.new.gz
  MD5      : coZUtPHhoFoeD7+k54fUvQ==
  SHA1     : DVpOEMWJwo0uPgrKZAygIUgSxeM=
  SHA256   : EQiZH0XNEk001tcDmJa+5STFEjDb4MPE
             TGdBJ/uvZKc=
  SHA512   : 86KUqw++PZhoPK0SZvT3zuFq9yu9nnPP
             toei0nENVELJ1LPurjoMlRig6q69VR8l
             +44EwO9eYyy9nnbzQsfG1g==
End timestamp: 2023-06-05 10:09:57 -0600 (run time: 0m 53s)
```

The new database will need to be renamed to be read by AIDE:

```text
$ sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

Perform a manual check:

```text
$ sudo /usr/sbin/aide --check
```

Example output:

```text
2023-06-05 10:16:08 -0600 (AIDE 0.16)
AIDE found NO differences between database and filesystem. Looks okay!!
...
```

## 1.352 RHEL-09-651015 RHEL 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)

Level: CAT II

Configure the file integrity tool to run automatically on the system at least weekly and to
notify designated personnel if baseline configurations are changed in an unauthorized
manner. The AIDE tool can be configured to email designated personnel with the use of
the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis

```text
$ sudo more /etc/cron.daily/aide
#!/bin/bash
/usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily aide integrity check run" root@sysname.mil
```

## 1.353 RHEL-09-651020 RHEL 9 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories. (Manual)

Level: CAT II

Configure the file integrity tool to use FIPS 140-3 cryptographic hashes for validating file
and directory contents.
If AIDE is installed, ensure the "sha512" rule is present on all uncommented file and
directory selection lists. Exclude any log files, or files expected to change frequently, to
reduce unnecessary notifications.

## 1.354 RHEL-09-651025 RHEL 9 must use cryptographic mechanisms to protect the integrity of audit tools. (Automated)

Level: CAT II

Add or update the following lines to "/etc/aide.conf", to protect the integrity of the audit
tools.

```text
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

## 1.355 RHEL-09-651030 RHEL 9 must be configured so that the file integrity tool verifies Access Control Lists (ACLs). (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all uncommented file and
directory selection lists.

## 1.356 RHEL-09-651035 RHEL 9 must be configured so that the file integrity tool verifies extended attributes. (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 1.357 RHEL-09-652010 RHEL 9 must have the rsyslog package installed. (Automated)

Level: CAT II

The rsyslogd package can be installed with the following command:

```text
$ sudo dnf install rsyslogd
```

## 1.358 RHEL-09-652015 RHEL 9 must have the packages required for encrypting offloaded audit logs installed. (Automated)

Level: CAT II

The rsyslog-gnutls package can be installed with the following command:

```text
$ sudo dnf install rsyslog-gnutls
```

## 1.359 RHEL-09-652020 The rsyslog service on RHEL 9 must be active. (Automated)

Level: CAT II

To enable the rsyslog service, run the following command:

```text
$ sudo systemctl enable --now rsyslog
```

## 1.360 RHEL-09-652025 RHEL 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. (Manual)

Level: CAT II

Configure RHEL 9 to not receive remote logs using rsyslog.
Remove the lines in /etc/rsyslog.conf and any files in the /etc/rsyslog.d directory that
match any of the following:

```text
module(load="imtcp")
module(load="imudp")
module(load="imrelp")
input(type="imudp" port="514")
input(type="imtcp" port="514")
input(type="imrelp" port="514")
```

The rsyslog daemon must be restarted for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.361 RHEL-09-652030 All RHEL 9 remote access methods must be monitored. (Automated)

Level: CAT II

Add or update the following lines to the "/etc/rsyslog.conf" file or a file in "/etc/rsyslog.d":

```text
auth.*;authpriv.*;daemon.* /var/log/secure
```

The "rsyslog" service must be restarted for the changes to take effect with the following
command:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.362 RHEL-09-652040 RHEL 9 must authenticate the remote logging server for offloading audit logs via rsyslog. (Automated)

Level: CAT II

Configure RHEL 9 to authenticate the remote logging server for offloading audit logs by
setting the following option in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":

```text
$ActionSendStreamDriverAuthMode x509/name
```

## 1.363 RHEL-09-652045 RHEL 9 must encrypt the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. (Automated)

Level: CAT II

Configure RHEL 9 to encrypt offloaded audit records via rsyslog by setting the following
options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":

```text
$ActionSendStreamDriverMode 1
```

## 1.364 RHEL-09-652050 RHEL 9 must encrypt via the gtls driver the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. (Automated)

Level: CAT II

Configure RHEL 9 to use the gtls driver to encrypt offloaded audit records by setting the
following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":

```text
$DefaultNetstreamDriver gtls
```

## 1.365 RHEL-09-652055 RHEL 9 must be configured to forward audit records via TCP to a different system or media from the system being audited via rsyslog. (Manual)

Level: CAT II

Configure RHEL 9 to offload audit records onto a different system or media from the
system being audited via TCP using rsyslog by specifying the remote logging server in
"/etc/rsyslog.conf"" or "/etc/rsyslog.d/[customfile].conf" with the name or IP address of
the log aggregation server.

```text
*.* @@[remoteloggingserver]:[port]"
```

## 1.366 RHEL-09-652060 RHEL 9 must use cron logging. (Automated)

Level: CAT II

Configure "rsyslog" to log all cron messages by adding or updating the following line to
"/etc/rsyslog.conf" or a configuration file in the /etc/rsyslog.d/ directory:

```text
cron.* /var/log/cron
```

The rsyslog daemon must be restarted for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.367 RHEL-09-653010 RHEL 9 audit package must be installed. (Automated)

Level: CAT II

Install the audit service package (if the audit service is not already installed) with the
following command:

```text
$ sudo dnf install audit
```

## 1.368 RHEL-09-653015 RHEL 9 audit service must be enabled. (Automated)

Level: CAT II

To enable the auditd service run the following command:

```text
$ sudo systemctl enable --now auditd
```

## 1.369 RHEL-09-653020 RHEL 9 audit system must take appropriate action when an error writing to the audit storage volume occurs. (Automated)

Level: CAT II

Configure RHEL 9 to shut down by default upon audit failure (unless availability is an
overriding concern).
Add or update the following line (depending on configuration "disk_error_action" can be
set to "SYSLOG" or "SINGLE" depending on configuration) in "/etc/audit/auditd.conf"
file:

```text
disk_error_action = HALT
```

If availability has been determined to be more important, and this decision is
documented with the information system security officer (ISSO), configure the operating
system to notify SA staff and ISSO staff in the event of an audit processing failure by
setting the "disk_error_action" to "SYSLOG".

## 1.370 RHEL-09-653025 RHEL 9 audit system must take appropriate action when the audit storage volume is full. (Automated)

Level: CAT II

Configure RHEL 9 to shut down by default upon audit failure (unless availability is an
overriding concern).
Add or update the following line (depending on configuration "disk_full_action" can be
set to "SYSLOG" or "SINGLE" depending on configuration) in "/etc/audit/auditd.conf"
file:

```text
disk_full_action = HALT
```

If availability has been determined to be more important, and this decision is
documented with the information system security officer (ISSO), configure the operating
system to notify SA staff and ISSO staff in the event of an audit processing failure by
setting the "disk_full_action" to "SYSLOG".

## 1.371 RHEL-09-653030 RHEL 9 must allocate audit record storage capacity to store at least one week's worth of audit records. (Manual)

Level: CAT II

Allocate enough storage capacity for at least one week of audit records when audit
records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, resize the
partition with sufficient space to contain one week of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space will need be to be created.

## 1.372 RHEL-09-653035 RHEL 9 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Automated)

Level: CAT II

Configure RHEL 9 to initiate an action to notify the SA and ISSO (at a minimum) when
allocated audit record storage volume reaches 75 percent of the repository maximum
audit record storage capacity by adding/modifying the following line in the
/etc/audit/auditd.conf file.

```text
space_left  = 25%
```

## 1.373 RHEL-09-653040 RHEL 9 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. (Automated)

Level: CAT II

Configure RHEL 9 to initiate an action to notify the SA and ISSO (at a minimum) when
allocated audit record storage volume reaches 75 percent of the repository maximum
audit record storage capacity by adding/modifying the following line in the
/etc/audit/auditd.conf file.

```text
space_left_action = email
```

## 1.374 RHEL-09-653045 RHEL 9 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. (Automated)

Level: CAT II

Configure RHEL 9 to initiate an action when allocated audit record storage volume
reaches 95 percent of the repository maximum audit record storage capacity by
adding/modifying the following line in the /etc/audit/auditd.conf file.

```text
admin_space_left  = 5%
```

## 1.375 RHEL-09-653050 RHEL 9 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. (Automated)

Level: CAT II

Configure "auditd" service to take action in the event of allocated audit record storage
volume reaches 95 percent of the repository maximum audit record storage capacity.
Edit the following line in "/etc/audit/auditd.conf" to ensure that the system is forced into
single user mode in the event the audit record storage volume is about to reach
maximum capacity:

```text
admin_space_left_action = single
```

The audit daemon must be restarted for changes to take effect.

## 1.376 RHEL-09-653055 RHEL 9 audit system must take appropriate action when the audit files have reached maximum size. (Automated)

Level: CAT II

Configure RHEL 9 to rotate the audit log when it reaches maximum size.
Add or update the following line in "/etc/audit/auditd.conf" file:

```text
max_log_file_action = ROTATE
```

## 1.377 RHEL-09-653060 RHEL 9 must label all offloaded audit logs before sending them to the central log server. (Automated)

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "name_format" option:

```text
name_format = hostname
```

The audit daemon must be restarted for changes to take effect.

## 1.378 RHEL-09-653065 RHEL 9 must take appropriate action when the internal event queue is full. (Automated)

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "overflow_action" option:

```text
overflow_action = syslog
```

The audit daemon must be restarted for changes to take effect.

## 1.379 RHEL-09-653070 RHEL 9 System Administrator (SA) and/or information system security officer (ISSO) (at a minimum) must be alerted of an audit processing failure event. (Automated)

Level: CAT II

Configure "auditd" service to notify the SA and ISSO in the event of an audit processing
failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:

```text
action_mail_acct = root
```

The audit daemon must be restarted for changes to take effect.

## 1.380 RHEL-09-653075 RHEL 9 audit system must audit local events. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for local events by adding or updating the
following line in "/etc/audit/auditd.conf":

```text
local_events = yes
```

The audit daemon must be restarted for the changes to take effect.

## 1.381 RHEL-09-653080 RHEL 9 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)

Level: CAT II

Change the group of the directory of "/var/log/audit" to be owned by a correct group.
Identify the group that is configured to own audit log:

```text
$ sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf
```

Change the ownership to that group:

```text
$ sudo chgrp ${GROUP} /var/log/audit
```

## 1.382 RHEL-09-653085 RHEL 9 audit log directory must be owned by root to prevent unauthorized read access. (Automated)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct owner as "root" with the following command:

```text
$ sudo chown root /var/log/audit
```

## 1.383 RHEL-09-653090 RHEL 9 audit logs file must have mode 0600 or less permissive to prevent unauthorized access to the audit log. (Automated)

Level: CAT II

Configure the audit logs to have a mode of "0600" with the following command:
Replace "[audit_log_file]" with the path to each audit log file. By default, these logs are
located in "/var/log/audit/.

```text
$ sudo chmod 0600 /var/log/audit/[audit_log_file]
```

Check the group that owns the system audit logs:

```text
$ sudo grep -iw log_group /etc/audit/auditd.conf
```

If log_group is set to a user other than root, configure the permissions the following way:

```text
$ sudo chmod 0640 $log_file
$ sudo chmod 0440 $log_file.*
```

Otherwise, configure the permissions the following way:

```text
$ sudo chmod 0600 $log_file
$ sudo chmod 0400 $log_file.*
```

## 1.384 RHEL-09-653095 RHEL 9 must periodically flush audit records to disk to prevent the loss of audit records. (Automated)

Level: CAT II

Configure RHEL 9 to flush audit to disk by adding or updating the following rule in
"/etc/audit/auditd.conf":

```text
freq = 100
```

The audit daemon must be restarted for the changes to take effect.

## 1.385 RHEL-09-653100 RHEL 9 must produce audit records containing information to establish the identity of any individual or process associated with the event. (Automated)

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "log_format" option:

```text
log_format = ENRICHED
```

The audit daemon must be restarted for changes to take effect.

## 1.386 RHEL-09-653105 RHEL 9 must write audit records to disk. (Automated)

Level: CAT II

Configure the audit system to write log files to the disk.
Edit the /etc/audit/auditd.conf file and add or update the "write_logs" option to "yes":

```text
write_logs = yes
```

The audit daemon must be restarted for changes to take effect.

## 1.387 RHEL-09-653110 RHEL 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated)

Level: CAT II

Configure the files in directory "/etc/audit/rules.d/" and the "/etc/audit/auditd.conf" file to
have a mode of "0640" with the following commands:

```text
$ sudo chmod 0640 /etc/audit/rules.d/audit.rules
$ sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.388 RHEL-09-653115 RHEL 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access. (Automated)

Level: CAT II

Set the mode of /etc/audit/auditd.conf file to 0640 with the command:

```text
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.389 RHEL-09-653120 RHEL 9 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated)

Level: CAT III

Configure RHEL 9 to allocate sufficient audit_backlog_limit to capture processes that
start prior to the audit daemon with the following command:

```text
$ sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
```

## 1.390 RHEL-09-653125 RHEL 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

Edit the aliases map file (by default /etc/aliases) used by Postfix and configure a root
alias (using the user ISSO as an example):

```text
root:    ISSO
```

and then update the aliases database with the command:

```text
$ sudo newaliases
```

## 1.391 RHEL-09-653130 RHEL 9 audispd-plugins package must be installed. (Automated)

Level: CAT II

The audispd-plugins package can be installed with the following command:

```text
$ sudo dnf install audispd-plugins
```

## 1.392 RHEL-09-654010 RHEL 9 must audit uses of the "execve" system call. (Automated)

Level: CAT II

Configure RHEL 9 to audit the execution of the "execve" system call.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k execpriv
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.393 RHEL-09-654015 RHEL 9 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chmod", "fchmod", and "fchmodat" syscalls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.394 RHEL-09-654020 RHEL 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chown", "fchown", "fchownat", and "lchown"" system calls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.395 RHEL-09-654025 RHEL 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)

Level: CAT II

Configure RHEL 9 to audit the execution of the "setxattr", "fsetxattr", "lsetxattr",
"removexattr", "fremovexattr", and "lremovexattr" system calls by adding or updating the
following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.396 RHEL-09-654030 RHEL 9 must audit all uses of umount system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "umount" command by adding or updating the following rules in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.397 RHEL-09-654035 RHEL 9 must audit all uses of the chacl command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chacl" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.398 RHEL-09-654040 RHEL 9 must audit all uses of the setfacl command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "setfacl" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.399 RHEL-09-654045 RHEL 9 must audit all uses of the chcon command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chcon" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=unset -k perm_mod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.400 RHEL-09-654050 RHEL 9 must audit all uses of the semanage command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "semanage" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.401 RHEL-09-654055 RHEL 9 must audit all uses of the setfiles command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "setfiles" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.402 RHEL-09-654060 RHEL 9 must audit all uses of the setsebool command. (Automated)

Level: CAT II

Configure RHEL 9 to generate an audit event for any successful/unsuccessful use of
the "setsebool " command by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=1000 -F auid!=unset -F key=privileged
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.403 RHEL-09-654065 RHEL 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate an audit event for any successful/unsuccessful use of
the "rename", "unlink", "rmdir", "renameat", and "unlinkat" system calls by adding or
updating the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S rename,unlink,rmdir,renameat,unlinkat -F
auid>=1000 -F auid!=unset -k delete
-a always,exit -F arch=b64 -S rename,unlink,rmdir,renameat,unlinkat -F
auid>=1000 -F auid!=unset -k delete
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.404 RHEL-09-654070 RHEL 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate an audit event for any successful/unsuccessful use of
the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system
calls by adding or updating the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k perm_access
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.405 RHEL-09-654075 RHEL 9 must audit all uses of the delete_module system call. (Automated)

Level: CAT II

Configure RHEL 9 to generate an audit event for any successful/unsuccessful use of
the "delete_module" system call by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=unset -k module_chng
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k module_chng
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.406 RHEL-09-654080 RHEL 9 must audit all uses of the init_module and finit_module system calls. (Automated)

Level: CAT II

Configure RHEL 9 to generate an audit event for any successful/unsuccessful use of
the "init_module" and "finit_module" system calls by adding or updating the following
rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k module_chng
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k module_chng
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.407 RHEL-09-654085 RHEL 9 must audit all uses of the chage command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chage" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-chage
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.408 RHEL-09-654090 RHEL 9 must audit all uses of the chsh command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "chsh" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.409 RHEL-09-654095 RHEL 9 must audit all uses of the crontab command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "crontab" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=unset -k privileged-crontab
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.410 RHEL-09-654100 RHEL 9 must audit all uses of the gpasswd command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "gpasswd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-gpasswd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.411 RHEL-09-654105 RHEL 9 must audit all uses of the kmod command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "kmod" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid>=1000 -F auid!=unset -k modules
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.412 RHEL-09-654110 RHEL 9 must audit all uses of the newgrp command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "newgrp" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.413 RHEL-09-654115 RHEL 9 must audit all uses of the pam_timestamp_check command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "pam_timestamp_check" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=unset -k privileged-pam_timestamp_check
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.414 RHEL-09-654120 RHEL 9 must audit all uses of the passwd command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "passwd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.415 RHEL-09-654125 RHEL 9 must audit all uses of the postdrop command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "postdrop" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.416 RHEL-09-654130 RHEL 9 must audit all uses of the postqueue command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "postqueue" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.417 RHEL-09-654135 RHEL 9 must audit all uses of the ssh-agent command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "ssh-agent" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=1000 -F auid!=unset -k privileged-ssh
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.418 RHEL-09-654140 RHEL 9 must audit all uses of the ssh-keysign command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "ssh-keysign" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=1000 -F auid!=unset -k privileged-ssh
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.419 RHEL-09-654145 RHEL 9 must audit all uses of the su command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "su" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.420 RHEL-09-654150 RHEL 9 must audit all uses of the sudo command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "sudo" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.421 RHEL-09-654155 RHEL 9 must audit all uses of the sudoedit command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "sudoedit" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.422 RHEL-09-654160 RHEL 9 must audit all uses of the unix_chkpwd command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "unix_chkpwd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.423 RHEL-09-654165 RHEL 9 must audit all uses of the unix_update command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "unix_update" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.424 RHEL-09-654170 RHEL 9 must audit all uses of the userhelper command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "userhelper" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.425 RHEL-09-654175 RHEL 9 must audit all uses of the usermod command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "usermod " command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=1000 -F auid!=unset -k privileged-usermod
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.426 RHEL-09-654180 RHEL 9 must audit all uses of the mount command. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records upon successful/unsuccessful attempts to
use the "mount" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.427 RHEL-09-654185 Successful/unsuccessful uses of the init command in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "init" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/init -F perm=x -F auid>=1000 -F auid!=unset -k privileged-init
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.428 RHEL-09-654190 Successful/unsuccessful uses of the poweroff command in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "poweroff" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/poweroff -F perm=x -F auid>=1000 -F auid!=unset -k privileged-poweroff
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.429 RHEL-09-654195 Successful/unsuccessful uses of the reboot command in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "reboot" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/reboot -F perm=x -F auid>=1000 -F auid!=unset -k privileged-reboot
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.430 RHEL-09-654200 Successful/unsuccessful uses of the shutdown command in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "shutdown" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/shutdown -F perm=x -F auid>=1000 -F auid!=unset -k privileged-shutdown
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.431 RHEL-09-654205 Successful/unsuccessful uses of the umount system call in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "umount" system call by adding or updating the following rules in
"/etc/audit/audit.rules" and adding the following rules to
"/etc/audit/rules.d/perm_mod.rules" or updating the existing rules in files in the
"/etc/audit/rules.d/" directory:

```text
-a always,exit -F arch=b32 -S umount -F auid>=1000 -F auid!=unset -k privileged-umount
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.432 RHEL-09-654210 Successful/unsuccessful uses of the umount2 system call in RHEL 9 must generate an audit record. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "umount2" system call by adding or updating the following rules in a file in
"/etc/audit/rules.d".

```text
-a always,exit -F arch=b32 -S umount2 -F auid>=1000 -F auid!=unset -k privileged-umount
-a always,exit -F arch=b64 -S umount2 -F auid>=1000 -F auid!=unset -k privileged-umount
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.433 RHEL-09-654215 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers -p wa -k identity
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.434 RHEL-09-654220 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers.d/".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers.d/ -p wa -k identity
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.435 RHEL-09-654225 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/group".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/group -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.436 RHEL-09-654230 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/gshadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/gshadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.437 RHEL-09-654235 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/security/opasswd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/security/opasswd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.438 RHEL-09-654240 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/passwd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/passwd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.439 RHEL-09-654245 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/shadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/shadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.440 RHEL-09-654250 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/var/log/faillock".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/faillock -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

```text
$ sudo service auditd restart
```

## 1.441 RHEL-09-654255 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/var/log/lastlog".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/lastlog -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

```text
$ sudo service auditd restart
```

## 1.442 RHEL-09-654260 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog. (Automated)

Level: CAT II

Configure RHEL 9 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/var/log/tallylog".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/tallylog -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

## 1.443 RHEL-09-654265 RHEL 9 must take appropriate action when a critical audit processing failure occurs. (Automated)

Level: CAT II

Configure RHEL 9 to shut down when auditing failures occur.
Add the following line to the bottom of the /etc/audit/rules.d/audit.rules file:

```text
-f 2
```

## 1.444 RHEL-09-654270 RHEL 9 audit system must protect logon UIDs from unauthorized change. (Automated)

Level: CAT II

Configure RHEL 9 auditing to prevent modification of login UIDs once they are set by
adding the following line to /etc/audit/rules.d/audit.rules:

```text
--loginuid-immutable
```

The audit daemon must be restarted for the changes to take effect.

## 1.445 RHEL-09-654275 RHEL 9 audit system must protect auditing rules from unauthorized change. (Automated)

Level: CAT II

Configure the audit system to set the audit rules to be immutable by adding the
following line to end of "/etc/audit/rules.d/audit.rules"

```text
-e 2
```

The audit daemon must be restarted for the changes to take effect.

## 1.446 RHEL-09-671010 RHEL 9 must enable FIPS mode. (Automated)

Level: CAT I

Configure the operating system to implement FIPS mode with the following command

```text
$ sudo fips-mode-setup --enable
```

Reboot the system for the changes to take effect.

## 1.447 RHEL-09-671015 RHEL 9 must employ FIPS 140-3 approved cryptographic hashing algorithms for all stored passwords. (Automated)

Level: CAT II

Lock all interactive user accounts not using SHA-512 hashing until the passwords can
be regenerated with SHA-512.

## 1.448 RHEL-09-671020 RHEL 9 IP tunnels must use FIPS 140-3 approved cryptographic algorithms. (Automated)

Level: CAT II

Configure Libreswan to use the system cryptographic policy.
Add the following line to "/etc/ipsec.conf":

```text
include /etc/crypto-policies/back-ends/libreswan.config
```

## 1.449 RHEL-09-671025 RHEL 9 pam_unix.so module must be configured in the password-auth file to use a FIPS 140-3 approved cryptographic hashing algorithm for system authentication. (Automated)

Level: CAT II

Configure RHEL 9 to use a FIPS 140-3 approved cryptographic hashing algorithm for
system authentication.
Edit/modify the following line in the "/etc/pam.d/password-auth" file to include the
sha512 option for pam_unix.so:

```text
password sufficient pam_unix.so sha512
```

## 1.450 RHEL-09-672020 RHEL 9 cryptographic policy must not be overridden. (Manual)

Level: CAT I

Configure RHEL 9 to correctly implement the systemwide cryptographic policies by
reinstalling the crypto-policies package contents.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
Setting system policy to FIPS
```

Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.451 RHEL-09-672025 RHEL 9 must use mechanisms meeting the requirements of applicable federal laws, executive orders, directives, policies, regulations, standards, and guidance for authentication to a cryptographic module. (Manual)

Level: CAT II

Configure Kerberos to use system cryptographic policy.
Create a symlink pointing to system crypto policy in the Kerberos configuration using
the following command:

```text
$ sudo ln -s /etc/crypto-policies/back-ends/krb5.config /usr/share/crypto-policies/FIPS/krb5.txt
```

## 1.452 RHEL-09-672050 RHEL 9 must implement DOD-approved encryption in the bind package. (Automated)

Level: CAT II

Configure BIND to use the system crypto policy.
Add the following line to the "options" section in "/etc/named.conf":

```text
include "/etc/crypto-policies/back-ends/bind.config";
```
