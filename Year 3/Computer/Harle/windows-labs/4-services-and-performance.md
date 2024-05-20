# Lab 4: Services and Performance

## Part 1: What slows the computer down

1. Open Task Manager with Ctrl+Shift+Esc, and go to **Performance**.
2. Write down the processor, memory, disk and network use when nothing is happening.
3. Copy a large file, then play a video. Which value goes up in each case?
4. Load one processor core for 20 seconds and watch the graph:

   ```powershell
   $end = (Get-Date).AddSeconds(20)
   while ((Get-Date) -lt $end) { }
   ```

5. Why does the total not go to 100 %?
6. Sort **Processes** by memory. Do the same under **Details**, where the PID is shown.

## Part 2: A service

The print spooler is good for testing, because it is easy to see when it is missing.

```powershell
Get-Service Spooler | Select-Object Status, StartType, DependentServices
Stop-Service Spooler
Get-Printer
Start-Service Spooler
```

1. What does `Get-Printer` say while the service is stopped?
2. Find both changes in Event Viewer, under **Windows Logs > System**, or like this:

   ```powershell
   Get-WinEvent -FilterHashtable @{ LogName = 'System'; StartTime = (Get-Date).AddHours(-1) } |
     Select-Object -First 20 TimeCreated, Id, ProviderName, Message
   ```

   Newer Windows versions do not log every normal stop and start. If there is nothing, look for an error instead.
3. What is the difference between **Automatic**, **Manual** and **Disabled**?

Run PowerShell as administrator to stop and start services.

## Part 3: Measuring over time

One look at Task Manager says little. Measure every 5 seconds for a minute, and use the computer normally meanwhile:

```powershell
Get-Counter -Counter '\Memory\Available MBytes', '\Processor(_Total)\% Processor Time' -SampleInterval 5 -MaxSamples 12 |
  ForEach-Object {
    [pscustomobject]@{
      Time     = $_.Timestamp
      FreeMB   = [math]::Round($_.CounterSamples[0].CookedValue)
      CpuUsage = [math]::Round($_.CounterSamples[1].CookedValue, 1)
    }
  } | Export-Csv "$HOME\load.csv" -NoTypeInformation
```

Open the file in a spreadsheet and draw a line chart. When was the memory lowest, and what were you doing then?

In a Windows that is not in English, the counters have translated names. `Get-Counter -ListSet *` lists them.

## Answers

- **Part 1, question 5:** the loop runs in one thread, and one thread uses one core at a time.
- **Part 2, question 1:** an error saying that the spooler service cannot be reached.
- **Part 2, question 3:** Automatic starts with Windows, Manual when something needs it, and Disabled never.
