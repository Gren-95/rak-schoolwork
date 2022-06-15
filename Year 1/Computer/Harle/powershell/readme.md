# PowerShell

## Books

- PowerShell 101, a beginner's guide by Mike F. Robbins: buy it on [Leanpub](https://leanpub.com/powershell101), or read it free on [Microsoft Learn](https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/00-introduction).
- [PowerShell tutorial](https://riptutorial.com/Download/powershell.pdf) (PDF from RIP Tutorial): short examples by topic, 247 pages

## Scripts

| Script | What it does |
| --- | --- |
| [`form-demo.ps1`](scripts/form-demo.ps1) | Practice window with buttons, checkboxes and a text box |
| [`set-power-plan.ps1`](scripts/set-power-plan.ps1) | Switches Windows to the high performance power plan |
| [`shutdown-classroom-a326.ps1`](scripts/shutdown-classroom-a326/shutdown-classroom-a326.ps1) | Window with a button for each of the 17 computers in room A326. The computer shuts down after 60 seconds. On GitHub: [rak-shutdown-script](https://github.com/Gren-95/rak-shutdown-script). |
| [`windows-toolbox.ps1`](scripts/windows-toolbox.ps1) | Old Windows toolbox by Chris Titus. Use the current version from [ChrisTitusTech/winutil](https://github.com/ChrisTitusTech/winutil) instead. |

To run a script on Windows, open PowerShell in its folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\form-demo.ps1
```

## Before running

- `form-demo.ps1` expects `download.ico` and `hacker.png` in `C:\Users\Administrator\Documents\icon`. They are no longer here, so use your own pictures and change the paths. It also looks for the power plan script at `C:\Users\Administrator\Documents\Untitled1.ps1`.
- The shutdown script only works for an administrator on the same network as the classroom computers. Use it only where you have permission.

## Cheat sheets

From [Christian Lempa's cheat sheets](https://github.com/ChristianLempa/cheat-sheets), as they were in October 2023: [powershell](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/windows/powershell.md), [powershell-remote](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/windows/powershell-remote.md), [windows-terminal](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/windows/windows-terminal.md), [chocolatey](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/tools/chocolatey.md), [environment-variables-in-windows](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/windows/environment-variables-in-windows.md), [wsl](https://github.com/ChristianLempa/cheat-sheets/blob/3fff7a0835542f68a0ef18d364a0ad65af50ac5e/tools/wsl.md).
