# Lab 2: User Accounts and Folder Rights

Anna and Karl share a computer. Both need a common folder, but Karl may only read it. Run PowerShell as administrator, and use a virtual machine.

## Part 1: Users

```powershell
$password = Read-Host "Password for the test users" -AsSecureString
New-LocalUser -Name anna -Password $password -FullName "Anna Test"
New-LocalUser -Name karl -Password $password -FullName "Karl Test"
Add-LocalGroupMember -Group Users -Member anna, karl
```

1. Which groups is each of them in? Use `net user anna`.
2. Log in as Anna and try to install a program. What does Windows ask for?
3. Try to open Karl's folder in `C:\Users` as Anna.

In a Windows that is not in English, the group `Users` has another name. `Get-LocalGroup` shows it.

## Part 2: Rights through groups

```powershell
New-LocalGroup -Name ProjectWrite
New-LocalGroup -Name ProjectRead
Add-LocalGroupMember -Group ProjectWrite -Member anna
Add-LocalGroupMember -Group ProjectRead -Member karl

New-Item -ItemType Directory -Path C:\Project
icacls C:\Project /inheritance:r
icacls C:\Project /grant "*S-1-5-32-544:(OI)(CI)F" "ProjectWrite:(OI)(CI)M" "ProjectRead:(OI)(CI)RX"
icacls C:\Project
```

`*S-1-5-32-544` is the Administrators group, which has the same number in every language.

| Try as | Read a file | Change a file |
|---|---|---|
| Anna | should work | should work |
| Karl | should work | should be refused |

Now move Karl to `ProjectWrite`. Does it work at once, or only after he logs in again?

## Part 3: Clean up

```powershell
Remove-LocalUser -Name anna, karl
Remove-LocalGroup -Name ProjectWrite, ProjectRead
Remove-Item -Recurse C:\Project
```

The folders in `C:\Users` stay. Delete those profiles under **System Properties > Advanced > User Profiles**.

## What to notice

- Give rights to groups. When people change, the folders do not have to be touched.
- Group membership is read at login, so a change works from the next one.
- When a user is deleted and made again with the same name, the old rights do not come back. Windows uses the account's number (SID), not its name.
