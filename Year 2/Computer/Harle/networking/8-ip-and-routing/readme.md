# IP, Internet Protocol, ja marsruutimine

IP on protokoll mis tegeleb pakettide marsruutimisega IP võrkudes, pakub loogilist aadressiruumi ja mehhanismi mis võimaldab pakettidel liikuda võrkude vahel õigesse sihtkohta. IP aadress on tarkvaraline.

- Broadcast: levitamine üle kogu võrgu, kõikidele nodedele.
- Unicast: üks ühele andmeside, ühele nodele.
- Multicast: levitamine gruppi kuuluvatele nodedele.

## IPv4

**IPv4**, 32bittine aadressiruum, 2<sup>32</sup> aadressi, kirjeldatakse kümnendsüsteemis ja punktnotatsioonis, 4 oktetigrupina, iga oktett on 8 bitti (4*8=32), okteti minimaalne väärtus on 0 ja suurim 255.

Näiteks: 192.168.1.119 või 80.11.0.11

### IP klassid

Classfull IP, IP aadressiruum jaguneb klassidesse. (N=Network, H=host)

| Klass | id bit | Vahemik |
|---|---|---|
| A klass | 0 | 1.0.0.0-126.255.255.255 (127.x.x.x vahemik on reserveeritud ) |
| B klass | 10 | 128.0.0.0-191.255.255.255 |
| C klass | 110 | 192.0.0.0-223.255.255.255 |

Võrguosa kuuluvuse määratlemiseks on vaja võrgumaski, igal klassil on oma vaikimisi võrgumaskid, mis võrku alamvõrkudeks ei tükelda.

| Klass | Võrgumask |
|---|---|
| A klass | 255.0.0.0 |
| B klass | 255.255.0.0 |
| C klass | 255.255.255.0 |

### Alamvõrgud

Võrgu tükeldamiseks alamvõrkudeks on vaja maski muuta, mask kirjeldab kasutuselevõetud bittidega (1) milline osa on võrguaadress ja kasutamata (0) bitikohtadega mitu hostiaadressi on võimalik. Alamvõrkude loomiseks tuleb laenata hostiosa bitte vasakult paremale ja üksteise järel.

#### Näide 1

n.1 Võrguaadress 192.168.0.0 mask 255.255.255.0

Mask binaarsüsteemis 11111111.11111111.11111111.00000000 e. üks võrk milles saab olla 2<sup>8</sup> hostiaadressi, alamvõrgud puuduvad

- 192.168.0.0 võrgu aadress, seda hostile panna ei saa
- 192.168.0.1-192.168.0.254 lubatud hosti aadressid
- 192.168.0.255 võrgu viimane aadress on alati Broadcast, seda hostidele panna ei saa

#### Näide 2

n.2 Aadress 192.168.0.0 mask 255.255.255.128

Mask binaarsüsteemis

```text
11111111.11111111.11111111.10000000
1nnnnnnn.nnnnnnnn.nnnnnnnn.shhhhhhh
```

- 192.168.0.0 esimese alamvõrgu aadress, seda hostile panna ei saa
- 192.168.0.1-192.168.0.126 lubatud hosti aadressid
- 192.168.0.127 võrgu viimane aadress on alati Broadcast, seda hostidele panna ei saa
- 192.168.0.128 teise alamvõrgu aadress, seda hostile panna ei saa
- 192.168.0.129-192.168.0.254 lubatud hosti aadressid
- 192.168.0.255 võrgu viimane aadress on alati Broadcast, seda hostidele panna ei saa

Alamvõrk moodustab uue broadcast domeeni, ühest alamvõrgust teise saamiseks on vaja L3 seadme ruuteri abi.

### CIDR

CIDR (Classless Inner Domain Routing) ei kasutata klasse ega kümnendsüsteemis võrgumaske vaid märgitakse võrguosa kasutatavad bitid. Lühendab maski kirjutust oluliselt.

Võrk 192.168.0.0 mask 255.255.255.0 =192.168.0.0/24

Võrk 192.168.0.0 mask 255.255.255.128 =192.168.0.0/25

### Spetsiaalaadressid ja vahemikud

LAN privaatvahemikud (neid aadresse WAN võrkudes kasutada ei saa, sest pole seal marsruuditavad)

- 10.0.0.0 - 10.255.255.255
- 172.16.0.0 - 172.31.255.255
- 192.168.0.0 - 192.168.255.255
- 127.0.0.0 -127.255.255.255 on reserveeritud Loop Back, ehk aadress iseandaga ühendumiseks
- 169.254.0.0/16 Link local aadress, APIPA, juhul kui Windows OS ei saa võrgust IP aadressi ja seda staatiliselt seadistatud pole, siis genereeritakse aadress automaatselt.
- 224.0.0.0/4 multicast aadressid, reserveeritud multicast teenustele.
- 255.255.255.255/32 reserveeritud kogu võrguruumi broadcast aadress
- 0.0.0.0/0 Default route

## IPv6

IPv6 on 128 bitine adresseerimissüsteem, 2<sup>128</sup> aadressi, esitatakse kuueteistkümned süsteemis,

Näiteks: FE80:0000:0000:0000:0202:B3FF:FE1E:8329 aadressi saab lühendada kirjutades nulle üks kord ja/või eemaldades järjestikused nullid :: kuid seda tehnikat saab aadressis kasutada ainult üks kord.

N\. FE80:0:0:0:0202:B3FF:FE1E:8329 ja FE80::0202:B3FF:FE1E:8329

Võrguosa kirjeldamiseks (N) kasutatakse prefikseid

2001:db8::/32 tähendab 32 bitti on võrgu aadress ülejäänud bitid on hostide jaoks

### Mõned reserveeritud aadressid

- fc00::/7 Unique Local Adress
- fe80::/10 Link Local
- ::1/128 Loopback
- ::/128 Unspecified
- ::/0 default route

![IPv4 ja IPv6 päised](src/ipv4-and-ipv6-headers.svg)

## Marsruutimine

IP protokoll on marsruuditav protokoll, marsruuditakse võrguosa maskinumbri (IPv4) või prefiksiosa (IPv6) aluseks võttes.

Marsruutimine määrab teekonna mida mööda paketid IP võrkudes saadetakse. Toimub marsruutimistabeli alusel.

Gateway on võrgulüüs e. pääs teise võrku.

0.0.0.0/0 marsruut tähistab ükskõik mis võrku ükskõik mis maskiga, ruuterite puhul nimetatakse sellist aadressi "Gateway of the last resort" või "Default gateway"

Igal marsruudis on tabelis Cost, mida väiksem see on seda eelistatavama marsruudiga on tegemist.

### Marsruuter

- Seade mis võimaldab paketisidet IP arvutivõrkude vahel.
- Marsruutimis protokoll, määrab kidas ruuterid üksteisega suhtlevad.
  - **Routing Information Protocol (RIP, RIPv2)**
  - **Interior Gateway Routing Protocol** (**IGRP**)
  - **Border Gateway Protocol** (**BGP**)
  - **Open Shortest Path First** (**OSPF**)
  - **Intermediate System to Intermediate System** (**IS-IS**)
- Marsruutimistabel, routing information base (RIB) on andmebaas marsruutide kohta ruuterites ja võrguga ühendatud arvutites.
- Sisaldab infot kuidas jõuda sihtvõrkku (millise IP võrgu adressi kaudu).

![Windowsi marsruutimistabel](src/windows-route-table.svg)

- Statical Route, staatiline marsruut, kirjed pole automaatsed.
- Dynamic route, dünaamiline marsruut, saadakse automaatselt marsruutimise protokolli vahendusel.

### Ruuterite liigid

- Core Router: WAN ja ISP võrkude ruuter.
- Edge router: ISP perimeetri servminee ruuter.
- Home/Busines router (Residential/busines gateway): ISP kliendi ruuter, sellised ruuterid pakuvad NAT (Network address translation) teenust ja veel hulgaliselt sisse lisateenuseid.

Labor: IP ja marsruutimine

## More material

- [Protocols and security](../book-notes/protocols-and-security.md): TCP, ARP, subnet table, NAT and firewalls
- [Pictures](pictures/readme.md): address classes, private ranges, subnetting, IPv4 and IPv6
