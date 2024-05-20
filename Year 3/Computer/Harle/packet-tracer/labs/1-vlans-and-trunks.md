# Lab 1: VLANs and Trunks

A small clinic has two floors. Staff, patients' Wi-Fi and phones must not see each other, although they share the same switches.

![Two switches with a trunk, and devices from three VLANs on both](src/vlans.svg)

| VLAN | Name | Network | Ports on both switches |
|---|---|---|---|
| 15 | STAFF | 10.40.15.0/24 | fa0/1 to fa0/8 |
| 25 | GUEST | 10.40.25.0/24 | fa0/9 to fa0/12 |
| 35 | VOICE | 10.40.35.0/24 | together with STAFF |
| 90 | ADMIN | 10.40.90.0/24 | management address only |
| 666 | UNUSED | none | all other ports, turned off |
| 777 | NATIVE | none | untagged traffic on the trunk |

The switches are `FLOOR1` (10.40.90.2) and `FLOOR2` (10.40.90.3), joined from g0/1 to g0/1. On each floor, put a STAFF computer on fa0/2 and a GUEST computer on fa0/9.

## Tasks

1. Create the VLANs on both switches.
2. Set the ports, and give the STAFF ports the voice VLAN as well.
3. Ping between the two STAFF computers before there is a trunk. Why does it fail?
4. Make the trunk. Let through only the VLANs that are needed, and stop the switches from negotiating.
5. Ping again: STAFF to STAFF, GUEST to GUEST, STAFF to GUEST.
6. Put all the unused ports in VLAN 666 and turn them off.
7. Set the native VLAN to 1 on one side only. What does the switch report?

## Solution

The same on both switches, apart from the name and address:

```text
hostname FLOOR1
vlan 15
 name STAFF
vlan 25
 name GUEST
vlan 35
 name VOICE
vlan 90
 name ADMIN
vlan 666
 name UNUSED
vlan 777
 name NATIVE

interface range fa0/1 - 8
 switchport mode access
 switchport access vlan 15
 switchport voice vlan 35
 spanning-tree portfast
interface range fa0/9 - 12
 switchport mode access
 switchport access vlan 25
 spanning-tree portfast
interface range fa0/13 - 24, g0/2
 switchport mode access
 switchport access vlan 666
 shutdown

interface g0/1
 switchport mode trunk
 switchport trunk native vlan 777
 switchport trunk allowed vlan 15,25,35,90
 switchport nonegotiate

interface vlan 90
 ip address 10.40.90.2 255.255.255.0
 no shutdown
```

## Check

```text
show vlan brief
show interfaces trunk
show interfaces g0/1 switchport
```

## Answers

- **Task 3:** a normal port carries one VLAN. The link between the switches is still in VLAN 1, so VLAN 15 has no way across.
- **Task 5:** the first two work. STAFF to GUEST does not, because going from one VLAN to another needs a router. See [lab 2](2-routing-between-vlans.md).
- **Task 7:** a native VLAN mismatch message from CDP. Untagged traffic would end up in the wrong VLAN.

## Why turn off negotiation

With DTP the ports agree by themselves whether to become a trunk:

| | access | trunk | dynamic auto | dynamic desirable |
|---|---|---|---|---|
| **access** | access | broken | access | access |
| **trunk** | broken | trunk | trunk | trunk |
| **dynamic auto** | access | trunk | access | trunk |
| **dynamic desirable** | access | trunk | trunk | trunk |

Two `dynamic auto` ports both wait, so no trunk is made. A bigger problem is that a computer on a dynamic port can ask for a trunk and get into every VLAN. So set the mode by hand, and add `switchport nonegotiate` on trunks. With that command the other end has to be set by hand too.
