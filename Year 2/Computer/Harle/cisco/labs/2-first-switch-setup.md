# Lab 2: First Setup of a Switch

A bicycle shop has bought a used switch. Clear it, name it, protect it and make it possible to manage it over SSH.

![Admin PC and switch in the management network](src/first-switch.svg)

| Device | Address |
|---|---|
| Switch `SHOP-SW1`, VLAN 1 | 10.20.0.2/24 |
| Admin PC | 10.20.0.10/24 |
| Gateway, not built here | 10.20.0.1 |

## Tasks

1. Remove the old configuration and VLANs, and restart the switch.
2. Name it `SHOP-SW1` and turn off looking up mistyped commands.
3. Protect privileged mode with a hashed password.
4. Create the user `manager`, and ask for this user name on the console and over the network.
5. Allow SSH version 2 only. Telnet must not work.
6. Log out idle users after 5 minutes.
7. Show a warning before login. Do not write "welcome" in it.
8. Give the switch its address and gateway.
9. Turn off ports 10 to 24, which are not used.
10. Save, restart, and check that everything is still there.

## Solution

Clearing the switch:

```text
enable
erase startup-config
delete flash:vlan.dat
reload
```

Setting it up. The passwords are only examples:

```text
enable
configure terminal
hostname SHOP-SW1
no ip domain-lookup
enable secret Lab-Enable-1
username manager privilege 15 secret Lab-User-1
service password-encryption
banner motd #Private equipment. Do not log in without permission.#

ip domain-name shop.example
crypto key generate rsa general-keys modulus 2048
ip ssh version 2

line console 0
 login local
 exec-timeout 5 0
 logging synchronous
line vty 0 15
 login local
 transport input ssh
 exec-timeout 5 0

interface vlan 1
 ip address 10.20.0.2 255.255.255.0
 no shutdown
ip default-gateway 10.20.0.1

interface range fa0/10 - 24
 shutdown
end
copy running-config startup-config
```

## Check

| Do this | It should |
|---|---|
| `ssh -l manager 10.20.0.2` on the PC | Ask for the password and log in |
| `telnet 10.20.0.2` on the PC | Be refused |
| `show ip ssh` | Say version 2.0 |
| `show interfaces status` | Show ports 10 to 24 as disabled |
| `show startup-config` | Show no password as plain text |

## Questions

- **Why `secret` and not `password`?** `secret` is stored as a hash. The passwords hidden by `service password-encryption` can be turned back in a second.
- **Why does the switch need a gateway?** Only so that it can be managed from another network. It forwards frames without one.
- **What if SSH does not start?** The host name and domain name have to be set before the key is made.
