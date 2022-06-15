# Networking

More networking material is in the second year folder, `Year 2/Computer/Harle/networking`.

## Subnetting

- [Subnetting exercise](subnetting/subnetting-exercise.pdf)
- [IPv4 subnetting cheat sheet](subnetting/ipv4-subnetting-cheat-sheet.pdf)

Splitting a /24 network:

| Prefix | Mask | Subnets | Addresses in each | Usable hosts |
| --- | --- | --- | --- | --- |
| /25 | 255.255.255.128 | 2 | 128 | 126 |
| /26 | 255.255.255.192 | 4 | 64 | 62 |
| /27 | 255.255.255.224 | 8 | 32 | 30 |
| /28 | 255.255.255.240 | 16 | 16 | 14 |
| /29 | 255.255.255.248 | 32 | 8 | 6 |
| /30 | 255.255.255.252 | 64 | 4 | 2 |

Two ranges in the exercise look wrong:

| Network | In the exercise | Correct range |
| --- | --- | --- |
| 192.168.1.0 /20 | 192.168.0.0 to 192.168.0.255 | 192.168.0.0 to 192.168.15.255 |
| 192.168.1.0 /15 | 192.0.0.0 to 192.1.255.255 | 192.168.0.0 to 192.169.255.255 |

The exercise also counts all addresses as hosts. Two in each subnet are reserved for the network and broadcast addresses.

## Packet Tracer

The `.pkt` files open in [Cisco Packet Tracer](https://www.netacad.com/cisco-packet-tracer).

| File | Contents |
| --- | --- |
| [`lab-4-dns.pkt`](packet-tracer/labs/lab-4-dns.pkt) | Lab 4: setting up a DNS service |
| [`lab-5-routing.pkt`](packet-tracer/labs/lab-5-routing.pkt) | Lab 5: routing |
| [`moodle-exercise.pkt`](packet-tracer/labs/moodle-exercise.pkt) | Exercise from Moodle |
| [`example-network.pkt`](packet-tracer/labs/example-network.pkt) | Example network |
| [`classroom-a326.pkt`](packet-tracer/classroom-a326/classroom-a326.pkt) | Network of classroom A326 |
| [`classroom-a326-copy.pkt`](packet-tracer/classroom-a326/classroom-a326-copy.pkt), [`classroom-a326-version-2.pkt`](packet-tracer/classroom-a326/classroom-a326-version-2.pkt) | Two other saves of the same network |

Network plan of the third floor:

![Third floor network plan](packet-tracer/classroom-a326/third-floor-network-plan.png)

`packet-tracer/maps` has maps of [Rakvere town](packet-tracer/maps/rakvere-town-map.png) and [Rakvere parish](packet-tracer/maps/rakvere-parish-map.png).
