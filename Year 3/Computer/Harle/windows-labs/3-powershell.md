# Lab 3: PowerShell

## Part 1: Finding commands

Command names are a verb and a noun, so they can be guessed.

```powershell
Get-Command -Noun *Address*
Get-Help Get-NetIPAddress -Examples
Get-Alias dir
```

1. What does `dir` really run?
2. Which command shows the computer's DNS servers?

## Part 2: Objects, not text

In the old Command Prompt, the result is only text. In PowerShell it is an object, so it can be filtered and sorted.

```powershell
Get-Process | Get-Member
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 5 Name, Id
Get-ChildItem $HOME\Downloads -File | Where-Object Length -gt 100MB
```

3. Show the five newest files in Downloads.
4. Count how many of your services are running.

## Part 3: Who is talking to the internet

```powershell
Get-NetTCPConnection -State Established |
  Select-Object RemoteAddress, RemotePort, OwningProcess,
    @{ Name = 'Program'; Expression = { (Get-Process -Id $_.OwningProcess).Name } }
```

5. Which program has the most connections?
6. Compare with `netstat -ano`. Which one is easier to work with, and why?

## Part 4: Small script

Save as `disk-report.ps1`. It writes the free space to a CSV file, one line for each disk and run.

```powershell
$report = "$HOME\disk-report.csv"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
  Select-Object @{ Name = 'Time'; Expression = { Get-Date -Format s } },
    DeviceID,
    @{ Name = 'FreeGB'; Expression = { [math]::Round($_.FreeSpace / 1GB, 1) } } |
  Export-Csv -Path $report -Append -NoTypeInformation
```

7. If Windows refuses to run it, allow scripts for this window only: `Set-ExecutionPolicy -Scope Process RemoteSigned`.
8. Add a warning for disks with less than 10 GB free.

## Answers

1. `Get-ChildItem`.
2. `Get-DnsClientServerAddress`.
3. `Get-ChildItem $HOME\Downloads -File | Sort-Object LastWriteTime -Descending | Select-Object -First 5`
4. `(Get-Service | Where-Object Status -eq Running).Count`
5. Depends on the computer. Add `| Group-Object Program | Sort-Object Count -Descending` to count them.
6. `Get-NetTCPConnection`, because it can be filtered by column.
8. For example, at the end of the script:

   ```powershell
   Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
     Where-Object FreeSpace -lt 10GB |
     ForEach-Object { Write-Warning "$($_.DeviceID) is almost full" }
   ```
