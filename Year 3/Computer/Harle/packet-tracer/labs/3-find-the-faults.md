# Lab 3: Find the Faults

Build the network from [lab 2](2-routing-between-vlans.md) and save it as a new file. Then have a classmate add two or three of the faults below without telling you which. If you work alone, add them all, wait a day and start looking.

## Rules

1. Write down what does not work before touching anything.
2. Start from the cable and go up: link, VLAN, trunk, address, route, access list.
3. Change one thing at a time, and test after each change.
4. If a change did not help, undo it.

## Faults to add

| | Where | Command |
|---|---|---|
| A | Router, g0/0 | `shutdown` |
| B | Router, g0/0.15 | `encapsulation dot1Q 51` and the address again |
| C | `FLOOR1`, g0/1 | `switchport trunk allowed vlan remove 25` |
| D | `FLOOR1`, g0/2 | `switchport mode access` |
| E | `FLOOR2`, fa0/2 | `switchport access vlan 25` |
| F | STAFF computer | Gateway 10.40.51.1, set by hand |
| G | Router, g0/0.45 | `ip address 10.40.54.1 255.255.255.0` |
| H | `FLOOR2` | `no vlan 45` |

## How they look

Try to match these before reading the answers.

1. Nobody gets out of their own VLAN, and no computer gets an address.
2. Guests on the second floor get no address. On the first floor everything is fine.
3. One STAFF computer reaches others in its network, but nothing else.
4. A STAFF computer on the second floor gets an address that starts with 10.40.25.
5. Everything works apart from the printer, and the printer cannot reach its gateway.
6. Only STAFF cannot reach its gateway, on both floors.

## Answers

| Symptom | Fault | Shown by |
|---|---|---|
| 1 | A or D | `show ip interface brief` on the router, `show interfaces trunk` on the switch |
| 2 | C | `show interfaces trunk`, list of allowed VLANs |
| 3 | F | `ipconfig` on the computer |
| 4 | E | `show vlan brief` |
| 5 | G or H | `show ip interface brief`, `show vlan brief`. A port whose VLAN is missing disappears from the list |
| 6 | B | `show vlans` or `show running-config` on the router |

## Table to fill in

| What did not work | What I checked | Cause | Fix | Works now? |
|---|---|---|---|---|
| | | | | |
| | | | | |
