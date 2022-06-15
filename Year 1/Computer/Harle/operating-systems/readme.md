# Operating Systems

## Concepts

How the user, applications, shell, kernel, drivers and hardware connect. A computer starts in this order: BIOS, POST, boot manager, boot loader, kernel.

![Kernel, shell and drivers](concepts/kernel-and-shell-diagram.png)

Programming languages, licences, BIOS and types of software:

![Software, licences and BIOS](concepts/software-and-bios-notes.png)

- [Timeline of operating systems](concepts/operating-system-timeline.png): Unix, Linux, Windows and macOS
- [A program is a recipe](concepts/program-is-a-recipe-sketch.png): first sketch of the notes above

## Windows

- [Windows settings manual](windows/windows-settings-manual.pdf): what each settings category does
- [Diskpart commands](windows/create-virtual-disk-diskpart.txt): create a virtual disk of 1000 MB and split it into partitions
- [Setup notes](windows/windows-setup.md): cleaning up a new install, replacement programs, Group Policy Editor and God Mode

**Check the disk number before running the diskpart commands.** They assume the new virtual disk is disk 1. If disk 1 is a real drive, the commands will change that drive.

## macOS

- [Setup notes](macos/macos-setup.md): commands that make a test machine lighter
