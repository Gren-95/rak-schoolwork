# Protocols, Subnets and Firewalls

This adds to [network basics](../1-network-basics/readme.md) and [IP and routing](../8-ip-and-routing/readme.md).

## Ways to send data

| | Circuit switching | Packet switching |
|---|---|---|
| How | One line is reserved for the whole call | Data is cut into packets that share the lines |
| Example | Old telephone network | Internet |

| | Connection-oriented | Connectionless |
|---|---|---|
| How | Agrees first, then sends and checks | Just sends |
| Example | TCP | UDP, IP, Ethernet |

To turn sound into digital form, it must be measured at least twice as often as its highest frequency.

## Layers

| OSI layer | Unit | Examples | TCP/IP layer |
|---|---|---|---|
| 7 Application | Data | HTTP, DNS, SMTP | Application |
| 6 Presentation | Data | Encoding, encryption | Application |
| 5 Session | Data | Sessions between programs | Application |
| 4 Transport | Segment | TCP, UDP, ports | Transport |
| 3 Network | Packet | IP, ICMP, routers | Internet |
| 2 Data link | Frame | Ethernet, MAC, switches | Network access |
| 1 Physical | Bit | Cable, radio, hubs | Network access |

## TCP

A connection opens in three steps:

1. The client sends `SYN`.
2. The server answers `SYN, ACK`.
3. The client sends `ACK`.

| Header field | What it does |
|---|---|
| Source and destination port | Which program |
| Sequence number | Puts the pieces back in order |
| Acknowledgment number | Which byte is expected next |
| Window | How much can be sent before waiting for an answer |
| Flags | SYN, ACK, FIN, RST and others |
| Checksum | Finds errors |

## IPv4 header

The fields that help most in troubleshooting are **TTL** (goes down by one at every router, and at zero the packet is dropped), **Protocol** (1 ICMP, 6 TCP, 17 UDP) and the source and destination address.

## ARP

ARP finds the MAC address that belongs to an IP address in the same network.

1. The computer looks in its ARP table.
2. If the address is not there, it asks everyone: who has this IP?
3. The owner answers with its MAC address.
4. The answer is saved for a while.

If the target is in another network, the computer asks for the MAC address of its gateway instead.

## Subnets

The network address is the IP address `AND` the mask:

```text
192.168.1.100   11000000.10101000.00000001.01100100
/26 mask        11111111.11111111.11111111.11000000
network         11000000.10101000.00000001.01000000  = 192.168.1.64
```

Splitting a /24:

| Prefix | Borrowed bits | Subnets | Hosts in each |
|---|---|---|---|
| /25 | 1 | 2 | 126 |
| /26 | 2 | 4 | 62 |
| /27 | 3 | 8 | 30 |
| /28 | 4 | 16 | 14 |
| /29 | 5 | 32 | 6 |
| /30 | 6 | 64 | 2 |

Exercise: split 192.168.1.0/24 into 8 subnets. The answer is /27, in steps of 32: .0, .32, .64, .96, .128, .160, .192 and .224.

## IPv6 next to IPv4

| Purpose | IPv4 | IPv6 |
|---|---|---|
| Public address | Any public range | 2000::/3 |
| Private address | 10/8, 172.16/12, 192.168/16 | FD00::/8 |
| Automatic local address | 169.254.0.0/16 | FE80::/64 |
| Multicast | 224.0.0.0/4 | FF00::/8 |
| This computer | 127.0.0.1 | ::1 |
| No address | 0.0.0.0 | :: |
| Finding the MAC address | ARP broadcast | Neighbor Solicitation, multicast |
| Joining a group | IGMP | MLD |
| Broadcast | Yes | No, multicast is used |

**Anycast** gives the same address to several servers, and the nearest one answers.

An IPv6 device can get its address from the router's announcements (stateless) or from a DHCPv6 server (stateful).

## Routing

| Protocol | How it picks a route | Used in |
|---|---|---|
| Static | Typed in by hand | Small networks, default route |
| RIP | Fewest routers on the way, 15 at most | Old or very small networks |
| OSPF | Lowest cost, based on link speed | Inside a company |
| BGP | Rules between networks | Between internet providers |

## NAT

Many devices share one public address. It also hides the inside addresses, but it is not a firewall.

Downsides: connecting in from outside needs port forwarding, programs that put an IP address inside the data can break, and the router has more work to do.

## Virtual networks in Hyper-V

| Switch type | Who can talk |
|---|---|
| External | Virtual machines, host and the real network |
| Internal | Virtual machines and host |
| Private | Virtual machines only |

## Firewalls

| Type | Looks at |
|---|---|
| Packet filter | Addresses and ports of each packet |
| Stateful | Also whether the packet belongs to an open connection |
| Application | The content of the protocol, such as HTTP |
| URL filter | The web address |

- Block everything, then allow what is needed.
- Put public servers in a perimeter network (DMZ), so that a hacked web server cannot reach the inside.
- Test from outside, for example with `nmap`. Only scan networks you are allowed to scan.
- Use a firewall both at the edge of the network and on every computer.

### Linux

Netfilter in the kernel does the work. `iptables` is the older tool for it and `nftables` the newer one.

| Action | What happens |
|---|---|
| ACCEPT | Let through |
| DROP | Thrown away silently |
| REJECT | Thrown away, and the sender is told |

| Chain | Traffic |
|---|---|
| INPUT | To this computer |
| OUTPUT | From this computer |
| FORWARD | Through this computer |

### Windows

```powershell
Get-NetFirewallProfile
New-NetFirewallRule -DisplayName "Allow HTTPS" -Direction Inbound -Protocol TCP -LocalPort 443 -Action Allow
netsh advfirewall show allprofiles
```

## Windows network commands

| Command | Shows |
|---|---|
| `ipconfig /all` | Addresses, DNS, DHCP server, MAC |
| `ping` | Whether the other end answers |
| `tracert` | The routers on the way |
| `pathping` | The same, with packet loss at each router |
| `arp -a` | IP and MAC pairs |
| `route print` | Routing table |
| `netstat -ano` | Open connections and the program's process ID |
| `nslookup` | DNS answers |
| `Test-NetConnection server -Port 443` | Whether a port is open |

---

Source: Janek Saar, *Networking technologies* (course slides), see [books](../books/readme.md). The PowerShell commands, `nftables` and some of the table rows are my additions.
