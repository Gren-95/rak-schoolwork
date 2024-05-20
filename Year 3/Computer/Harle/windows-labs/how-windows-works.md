# How Windows Works

## Two modes

Programs run in **user mode**, each in its own memory. If one crashes, the others go on. The kernel and most drivers run in **kernel mode** and can reach everything, so a bad driver can stop the whole computer with a blue screen.

A program cannot use the disk or network card itself. It asks the kernel through the Windows API.

## Processes

| Word | Meaning |
|---|---|
| Process | A running program with its own memory |
| Thread | One line of work inside a process. Every process has at least one |
| Handle | A process's ticket to a file, registry key or other object |
| Service | A program that runs in the background, also when nobody is logged in |
| PID | The process's number |

Things worth knowing when looking for malware:

- `svchost.exe` runs services, and there are many of them. A real one is in `C:\Windows\System32`, and its parent is `services.exe`.
- `lsass.exe` holds login data. There is only one in the list.
- A Word document that starts PowerShell is a warning sign.

## Registry

The database of settings, arranged like folders.

| Root | Settings for |
|---|---|
| `HKEY_LOCAL_MACHINE` (HKLM) | The whole computer |
| `HKEY_CURRENT_USER` (HKCU) | The user who is logged in |
| `HKEY_USERS` (HKU) | All loaded users |
| `HKEY_CLASSES_ROOT` (HKCR) | Which program opens which file |
| `HKEY_CURRENT_CONFIG` (HKCC) | The current hardware profile |

Programs that start at login are often listed here, and malware likes the same place:

```text
HKLM\Software\Microsoft\Windows\CurrentVersion\Run
HKCU\Software\Microsoft\Windows\CurrentVersion\Run
```

## Files

NTFS has rights for each user, encryption, compression, and a journal that helps after a power cut.

It also has **alternate data streams**: a second, hidden content in the same file. Windows uses one to mark files that came from the internet. Something can also be hidden in one, and the file size does not show it. `Get-Item file.txt -Stream *` lists them.

## Startup

1. UEFI starts the Windows Boot Manager.
2. `winload.efi` loads the kernel and the most important drivers. Secure Boot checks their signatures.
3. The kernel starts `smss.exe`, which starts the sessions.
4. `services.exe` starts the services, and `winlogon.exe` shows the login screen.
5. After login, `explorer.exe` starts the desktop.

## Where to look

| Tool | Command | For |
|---|---|---|
| Task Manager | `taskmgr` | What is using the computer now |
| Resource Monitor | `resmon` | Which file or connection a program is using |
| Performance Monitor | `perfmon` | Measuring over time |
| Event Viewer | `eventvwr` | What happened earlier |
| Services | `services.msc` | Background programs |
| Computer Management | `compmgmt.msc` | Users, disks, devices and logs together |
| Registry Editor | `regedit` | Registry |

| Event log | What is in it |
|---|---|
| System | Windows itself, drivers and services |
| Application | Programs |
| Security | Logins and access: 4624 is a successful login, 4625 a failed one |

## Keeping it safe

- Install updates.
- Use a normal account for daily work, and an administrator account only when needed.
- Keep Defender and the firewall on.
- Turn off services that are not used.
- Keep a backup that is not connected to the computer.
