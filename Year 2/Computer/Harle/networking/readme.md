# Networking

Computer networks theory, one folder per topic. Each topic folder has the teacher's notes (in Estonian) in `readme.md`, the slides as PDF, and extra drawings in `pictures/`. The pictures used in the notes are in `src/`. All SVG drawings are my own.

## Topics

| Topic | What it covers |
|---|---|
| [1. Network basics](1-network-basics/readme.md) | Network types (LAN, WAN, WLAN), basic terms, interference, simplex and duplex |
| [2. Twisted pair cable](2-twisted-pair-cable/readme.md) | RJ45 and T568A/B wiring, crossover cables, shielding, cable categories, installation tips |
| [3. Fiber optic cable](3-fiber-optic-cable/readme.md) | Single-mode and multi-mode, distances and speeds, connectors, splicing, color codes, WDM and Bidi |
| [4. Structured cabling](4-structured-cabling/readme.md) | Horizontal and vertical cabling, work area, equipment rooms, grounding, racks |
| [5. Wired network devices](5-wired-network-devices/readme.md) | Switches, routers, SFP, PoE, IP phones, NAS and SAN, DSL, PON |
| [6. Radio and Wi-Fi](6-radio-and-wifi/readme.md) | 802.11 standards, 2.4 and 5 GHz channels, antennas, Wi-Fi modes |
| [7. Ethernet switching](7-ethernet-switching/readme.md) | Frames, MAC addresses, switching methods, VLANs, [CSMA/CA](7-ethernet-switching/csma-ca/readme.md) and [CSMA/CD](7-ethernet-switching/csma-cd/readme.md) |
| [8. IP and routing](8-ip-and-routing/readme.md) | IPv4 classes, subnets and CIDR, IPv6, routing tables and protocols |

## Other material

- [Mind map](mind-map.md): the whole subject by OSI layer
- [Links](links.md): web pages and videos by topic
- [Test](test/readme.md): results of the networking test
- [Notes from the books](book-notes/readme.md): cabling rules, testing, fire ratings, server rooms, firewalls, Windows Server, monitoring
- [Books and manuals](books/readme.md): Cisco, Ubiquiti, cabling, device manuals and textbooks, with links to the publishers

Cisco labs and command notes are in [cisco](../cisco/readme.md).

## Folder tree

```text
networking/
├── 1-network-basics/
├── 2-twisted-pair-cable/
├── 3-fiber-optic-cable/
├── 4-structured-cabling/
├── 5-wired-network-devices/
├── 6-radio-and-wifi/
├── 7-ethernet-switching/
│   ├── csma-ca/
│   └── csma-cd/
├── 8-ip-and-routing/
├── book-notes/
├── books/
├── test/
├── links.md
└── mind-map.md
```
