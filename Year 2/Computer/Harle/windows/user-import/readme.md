# User Import

Creates Active Directory users from a CSV list with PowerShell.

## Files

- [import-users.ps1](import-users.ps1): creates the users from the list
- [users.csv](users.csv): 207 demo users for the `test.lan` domain

## How to run

Keep the script and `users.csv` in the same folder and run it on the domain controller:

```powershell
.\import-users.ps1 -WhatIf   # preview, changes nothing
.\import-users.ps1           # create the users
```

## Good to know

- It asks for the password that every new user gets. In class this was `Par240XXX`.
- The OUs `Firma`, `Kasutajad` and `Adminnid` must exist first, otherwise it stops before creating anyone.
- Users that already exist are skipped, so it is safe to run again.

## Columns in users.csv

| Column | Example |
|---|---|
| `GivenName` | Tweek |
| `Surname` | Tweak |
| `DisplayName` | Tweek Tweak |
| `UserPrincipalName` | Tweek.Tweak@test.lan |
| `Path` | OU=Adminnid,OU=Kasutajad,OU=Firma,DC=Test,DC=Lan |

The part of `UserPrincipalName` before the `@` becomes the login name, so keep it to 20 characters or fewer.
