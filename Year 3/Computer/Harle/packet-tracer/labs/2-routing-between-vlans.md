# Lab 2: Routing Between VLANs with One Cable

The clinic from [lab 1](1-vlans-and-trunks.md) wants staff to reach the printer network, and guests to reach nothing but their own gateway. One router port has to serve every VLAN. This is called router on a stick.

![Router with subinterfaces connected to a switch by one trunk](src/router-on-a-stick.svg)

| Subinterface | VLAN | Gateway address |
|---|---|---|
| g0/0.15 | 15 STAFF | 10.40.15.1/24 |
| g0/0.25 | 25 GUEST | 10.40.25.1/24 |
| g0/0.45 | 45 PRINT | 10.40.45.1/24 |

The router is `CLINIC-R1`, connected to `FLOOR1` port g0/2.

## Tasks

1. Add VLAN 45 to the switches. Put a printer on `FLOOR2` port fa0/13 and turn the port on.
2. Make g0/2 on `FLOOR1` a trunk, and let VLAN 45 through the trunk between the floors.
3. Create the subinterfaces on the router.
4. Let the router give out addresses in STAFF and GUEST.
5. Give the printer 10.40.45.10 and print a test ping from STAFF.
6. Stop GUEST from reaching the other two networks.
7. Follow a packet from STAFF to the printer in simulation mode. How many times does it cross the router's cable?

## Solution

On `FLOOR1`:

```text
vlan 45
 name PRINT
interface g0/2
 switchport mode trunk
 switchport trunk native vlan 777
 switchport trunk allowed vlan 15,25,45
 switchport nonegotiate
 no shutdown
interface g0/1
 switchport trunk allowed vlan add 45
```

On `FLOOR2`:

```text
vlan 45
 name PRINT
interface fa0/13
 switchport access vlan 45
 no shutdown
interface g0/1
 switchport trunk allowed vlan add 45
```

On the router:

```text
hostname CLINIC-R1
interface g0/0
 no shutdown
interface g0/0.15
 encapsulation dot1Q 15
 ip address 10.40.15.1 255.255.255.0
interface g0/0.25
 encapsulation dot1Q 25
 ip address 10.40.25.1 255.255.255.0
 ip access-group GUEST-IN in
interface g0/0.45
 encapsulation dot1Q 45
 ip address 10.40.45.1 255.255.255.0

ip dhcp excluded-address 10.40.15.1 10.40.15.20
ip dhcp excluded-address 10.40.25.1 10.40.25.20
ip dhcp pool STAFF
 network 10.40.15.0 255.255.255.0
 default-router 10.40.15.1
ip dhcp pool GUEST
 network 10.40.25.0 255.255.255.0
 default-router 10.40.25.1

ip access-list extended GUEST-IN
 deny ip 10.40.25.0 0.0.0.255 10.40.15.0 0.0.0.255
 deny ip 10.40.25.0 0.0.0.255 10.40.45.0 0.0.0.255
 permit ip any any
```

## Check

```text
show ip interface brief
show ip route connected
show ip dhcp binding
show access-lists
```

## Answers

- **Task 7:** twice, once in and once out, with a different VLAN tag each time. All traffic between VLANs shares that one cable, so larger networks use a layer 3 switch.
- **Why does g0/0 itself have no address?** Every VLAN has its own subinterface. The physical port only has to be on.
- **Why `permit ip any any` at the end?** Without it, a hidden rule at the end of the list blocks everything else, DHCP included.
