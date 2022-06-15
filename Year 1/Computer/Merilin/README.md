# Linux and Digital Skills: Merilin (First Year)

## Contents

| File | What it is |
| --- | --- |
| [CentOS: past, present, future](linux/centos-report.pdf) | Report in English, 12 pages |
| [Manjaro in a virtual machine](linux/manjaro-virtual-machine-guide.pdf) | Step by step guide in Estonian with screenshots, 32 pages |
| [Manjaro setup notes](linux/manjaro-setup.md) | What to do after installing: drivers, firewall, shell, virtual machines |
| [Desktop configs](linux/desktop-configs/readme.md) | Fish, DNF, Conky and Neofetch settings |
| [Digital skills test results](digital-skills-test-results.pdf) | EU self-assessment from April 2022: level 6, advanced, in all five areas |

## CentOS report

Covers the history of CentOS, its supported processors and repositories, IBM buying Red Hat, and why CentOS 8 ended early in 2021. It compares four alternatives: AlmaLinux, Rocky Linux, Red Hat Enterprise Linux and Oracle Linux.

The report says that CentOS 7 was discontinued together with CentOS 8. CentOS 7 was in fact supported until June 2024.

## Manjaro guide

The guide uses Hyper-V on Windows 10 Pro, Enterprise or Education:

1. Turn on Hyper-V (Win + R, `optionalfeatures`)
2. Create the virtual machine: at least 30 GB of disk space, 2 processor cores and about half of the computer's memory
3. Install Manjaro GNOME, with ext4 or btrfs as the file system
4. Eject the installation image and restart
5. Export and import the machine with PowerShell

Commands for step 5, run as administrator. Replace the names with your own:

```powershell
mkdir -Name 'vm' -Path 'C:\'
Export-VM -Name 'MachineName' -Path 'C:\vm\'
Import-VM -Path 'C:\vm\MachineName\Virtual Machines\filename.vmcx'
```

To import on the same computer, the guide first deletes the old machine and its disk. Check that the export in `C:\vm` is complete before doing that.
