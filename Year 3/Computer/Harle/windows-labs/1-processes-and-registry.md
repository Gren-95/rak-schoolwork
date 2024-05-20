# Lab 1: Processes and Registry

Needs [Process Explorer](https://learn.microsoft.com/sysinternals/downloads/process-explorer) from Microsoft.

## Part 1: Family tree

1. Open PowerShell and start `notepad` from it. Start a second Notepad from the Start menu.
2. Find both in Process Explorer. Which program is the parent of each?
3. Ask the same in PowerShell:

   ```powershell
   Get-CimInstance Win32_Process -Filter "Name='notepad.exe'" |
     Select-Object ProcessId, ParentProcessId, CommandLine
   ```

4. Close PowerShell. Does its Notepad close too?

In Windows 11, Notepad is a Store app and both may have a different parent than expected. If so, use `charmap` instead.

## Part 2: Threads and handles

1. Open the properties of your browser in Process Explorer and look at **Threads**. How does the number change when you load a page?
2. Lock a file in PowerShell and keep the window open:

   ```powershell
   $path = "$env:TEMP\locked.txt"
   "test" | Set-Content $path
   $file = [System.IO.File]::Open($path, 'Open', 'Read', 'None')
   ```

3. Try to delete the file in File Explorer.
4. In Process Explorer press Ctrl+F and search for `locked.txt`. Who holds it?
5. Let go of it with `$file.Close()` and delete the file.

## Part 3: Your own registry key

```powershell
New-Item -Path HKCU:\Software\RegistryLab
Set-ItemProperty -Path HKCU:\Software\RegistryLab -Name Color -Value "green"
Set-ItemProperty -Path HKCU:\Software\RegistryLab -Name Count -Value 3 -Type DWord
Get-ItemProperty -Path HKCU:\Software\RegistryLab
```

1. Find the key in `regedit` and change `Count` there. Read it again in PowerShell.
2. Export the key to a file, delete it, and bring it back by opening the file.
3. Clean up:

   ```powershell
   Remove-Item -Path HKCU:\Software\RegistryLab
   ```

## What to notice

- A child process normally goes on when its parent closes.
- "The file is open in another program" means that some process still has a handle to it.
- The registry has no undo, so export a key before changing it.
