# Windows Server Services

Active Directory, DNS, DHCP, Group Policy, files and printing. See also [Windows deployment and user import](../../windows/readme.md).

## Active Directory

A domain controller holds the list of users, computers and groups, and checks logins with Kerberos. All of them can accept changes and copy them to each other.

| Part | What it is |
|---|---|
| `ntds.dit` | The database, in `%systemroot%\NTDS` |
| SYSVOL | Shared folder with login scripts and Group Policy files |
| Schema partition | What kinds of objects can exist, same in the whole forest |
| Configuration partition | Sites and domains, same in the whole forest |
| Domain partition | Users, computers and groups of one domain |
| Global Catalog | A short copy of every object in the forest, for searching |

An object's full name in LDAP goes from the object up to the domain:

```text
CN=Mari Maasikas,OU=Sales,DC=example,DC=com
```

- Have at least two domain controllers.
- Kerberos needs the clocks to match, within 5 minutes by default. The domain takes its time from the PDC emulator.
- Use organizational units (OU) to give out admin rights and to link policies. Use groups to give access to files.
- To raise the functional level, upgrade the domain controllers first, then the domain, and the forest last.
- Different password rules for some groups are possible with fine-grained password policies.
- Turn on the AD Recycle Bin before you need it. It cannot be turned off again.

New domain in a new forest:

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName "example.com"
```

Checking its health:

| Command | Checks |
|---|---|
| `dcdiag` | The domain controller itself |
| `repadmin /replsummary` | Copying between domain controllers |
| `ntdsutil` | Database repair and restore |

After a normal restore, the other domain controllers overwrite the old data with theirs. To bring back something that was deleted, the restore has to be **authoritative**. A backup older than the tombstone lifetime cannot be used.

### Admin accounts

- Have two accounts: a normal one for daily work and an admin one for admin work.
- Give the smallest rights that are enough, through groups and not directly to people.
- Do admin work from your own computer with RSAT instead of logging in to the server.
- `auditpol /get /category:*` shows what is being logged.
- **Account logon** events are written where the password is checked (domain controller), **logon** events where the user signs in.

## DNS

| Record | Points to |
|---|---|
| A, AAAA | IPv4, IPv6 address |
| CNAME | Another name |
| MX | Mail server |
| NS | Name server of the zone |
| PTR | Name for an IP address |
| SRV | Server for a service. Windows uses it to find a domain controller |
| TXT | Text, such as mail rules |

- Computers in a domain must use the domain's DNS server, not a public one. Otherwise they cannot find the domain controller. This is the most common cause of login trouble.
- The TTL says how long an answer is remembered. Lower it a day before moving a service.
- Zones stored in Active Directory are copied together with it, and allow secure updates only.

When DNS does not answer, Windows can still try LLMNR and NetBIOS on the local network. Attackers misuse both, so companies often turn them off.

```powershell
nslookup -type=srv _ldap._tcp.dc._msdcs.example.com
ipconfig /flushdns
```

## DHCP

An address is given in four steps, remembered as DORA:

1. **Discover**: the client asks if there is a DHCP server.
2. **Offer**: a server offers an address.
3. **Request**: the client asks for that address.
4. **Acknowledge**: the server confirms it.

- The client asks to renew when half of the lease time is over.
- A scope has an address range, exclusions, a lease time and options.
- Common options: 3 gateway, 6 DNS servers, 15 domain name, 66 and 67 network boot.
- A reservation gives the same address to the same MAC every time. Good for printers.
- The narrower setting wins: server, scope, class, then reservation.
- In a domain, a Windows DHCP server has to be authorized before it gives out addresses.
- Discover is a broadcast, so other networks need a DHCP relay on the router.

## Group Policy

Policies are applied in this order, and the later one wins:

1. Local computer
2. Site
3. Domain
4. OU, from the top one down to the nearest

| Setting | Effect |
|---|---|
| Enforced | Cannot be overridden further down |
| Block inheritance | Ignores policies from above, but not enforced ones |
| Link order | With several links in one place, number 1 wins |
| Security filtering | Only for chosen users, computers or groups |
| WMI filter | Only if a condition is true, such as a Windows version |
| Loopback | User settings depend on the computer. For classrooms and kiosks |

Computers refresh their policies every 90 to 120 minutes, and domain controllers every 5 minutes.

```powershell
gpupdate /force
gpresult /r
gpresult /h report.html
```

If a policy does not work, check with `gpresult` that it is applied, then look at the link, the filters and the log `Applications and Services Logs > Microsoft > Windows > GroupPolicy > Operational`.

To give every admin the same templates, copy the ADMX and ADML files to the central store: `\\domain\SYSVOL\domain\Policies\PolicyDefinitions`.

## File shares and NTFS

- With both share and NTFS permissions, the **stricter** one applies over the network. On the computer itself only NTFS counts.
- A simple way is to give a wide share permission and set the real limits in NTFS.
- Deny wins over allow, but a permission set directly on a file wins over an inherited one.

| Action | Permissions afterwards |
|---|---|
| Copy | From the new folder |
| Move to another drive | From the new folder |
| Move on the same drive | Keeps its own |

```powershell
New-SmbShare -Name Data -Path D:\Data -FullAccess "EXAMPLE\FileAdmins" -ChangeAccess "EXAMPLE\Staff"
Get-SmbShare
Get-SmbOpenFile
icacls D:\Data /save permissions.txt /t
icacls D:\ /restore permissions.txt
```

**DFS** puts shares from several servers under one path and can keep copies of them in sync.

### Samba on Linux

| Command | What it does |
|---|---|
| `testparm` | Checks `smb.conf` |
| `smbpasswd -a user` | Adds a Samba user |
| `pdbedit -L` | Lists the users |
| `smbstatus` | Who is connected |

Mounting a Windows share. It asks for the password, so it does not stay in the command history:

```bash
sudo mount -t cifs //server/share /mnt/winshare -o username=user
```

The slides also name SWAT, a web page for Samba settings. It has been removed from Samba.

## Printing

| Permission | Allows |
|---|---|
| Print | Print, and cancel your own jobs |
| Manage documents | Pause and cancel everyone's jobs |
| Manage printer | Change settings and permissions |

If printing fails, check in this order: printer and paper, network (`ping`), the queue (`Get-PrintJob`), the Print Spooler service, the driver, the firewall.

---

Source: Janek Saar, *Network services and management* (course slides), see [books](../books/readme.md). The slides cover Windows Server 2008 R2 to 2012, and I added some newer notes.
