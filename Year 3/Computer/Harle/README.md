# Networking and Cybersecurity: Third Year (Rakvere Ametikool)

Notes and labs about computer networks and Windows. The network notes are in Estonian, the labs in English.

## Contents

| Folder | Topic |
| --- | --- |
| [`network-notes`](network-notes/readme.md) | How data moves in a network, and the common protocols |
| [`windows-labs`](windows-labs/readme.md) | How Windows works, and four exercises |
| [`packet-tracer`](packet-tracer/readme.md) | VLAN and routing labs, and practice files |
| [`pics`](pics/) | [IP address plan](#ip-plan) and [system call diagram](#system-calls-and-apis) |

## Structure

```text
.
├── network-notes/
│   ├── readme.md
│   └── src/
├── packet-tracer/
│   ├── labs/
│   └── readme.md
├── pics/
│   ├── ip-plan.png
│   └── system-calls-and-apis.png
└── windows-labs/
    └── readme.md
```

## Topics

### Network notes

- Layers, IPv4 and IPv6 addresses, subnet masks
- ARP, TCP and UDP
- Checking a connection step by step
- DHCP, DNS, NAT, file transfer, email and the web

### Windows labs

- Processes, threads, handles and the registry
- User accounts and folder rights
- PowerShell
- Services, event logs and performance

### IP plan

An address plan for a company with two separate networks:

- **Client network (`KLIENDIVÕRK`):** network printers and workstations, in the `192.168.123.x` range
- **Admin network (`ADMIN VÕRK`):** router, firewall, physical and virtual servers, switches and Wi-Fi access points, in the `10.11.12.x` range

![IP address plan for the client and admin networks](pics/ip-plan.png)

### System calls and APIs

How users, software, the operating system and hardware interact, and where scripts and automation fit in.

![Diagram of users, software, system calls, drivers and hardware](pics/system-calls-and-apis.png)

### Packet Tracer

Open these files with Cisco Packet Tracer. Every file is described in [`packet-tracer/readme.md`](packet-tracer/readme.md).

- `labs/` has my own exercises: VLANs, trunks, routing between VLANs and finding faults
- `.pkt` files are practice networks, including ARP, DHCP, NAT, RIP, spanning tree, VLAN and wireless
- `.bak` files are automatic backups
