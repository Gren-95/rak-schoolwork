# Võrgumärkmed

Kuidas andmed ühest arvutist teise jõuavad, kiht kihi haaval. Põhjalikumalt kaablitest, kommutaatoritest ja marsruutimisest: [teise aasta võrgumärkmed](../../../../Year%202/Computer/Harle/networking/readme.md).

## Suur pilt

![TCP/IP kihid ja tuntumad protokollid](src/tcp-ip-layers.svg)

Klient küsib ja server vastab. Üks ja sama arvuti võib olla korraga mõlemat.

Iga kiht lisab andmetele oma päise ja annab need allapoole. Vastuvõtja võtab päised vastupidises järjekorras maha.

![Andmete pakkimine kihiti](src/encapsulation.svg)

| Kiht | Aadress | Kelleni viib |
|---|---|---|
| Transport | Pordi number | Õige programmini |
| Internet | IP-aadress | Õige arvutini, ka teises võrgus |
| Võrguühendus | MAC-aadress | Järgmise seadmeni samas võrgus |

MAC-aadress vahetub igas ruuteris. IP-aadress jääb samaks, kui vahel ei ole NAT-i.

## IPv4 ja mask

Mask näitab, kus lõpeb võrgu osa ja algab seadme osa.

![IP-aadress ja mask kahendkujul](src/address-and-mask.svg)

| Prefiks | Mask | Seadmeid |
|---|---|---|
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /27 | 255.255.255.224 | 30 |
| /28 | 255.255.255.240 | 14 |
| /29 | 255.255.255.248 | 6 |
| /30 | 255.255.255.252 | 2 |

Enne saatmist võrdleb arvuti sihtaadressi oma võrguga:

- sama võrk: saadab otse;
- teine võrk: saadab vaikelüüsile ehk ruuterile.

Vale mask teeb selle otsuse valeks. Siis töötab osa ühendusi ja osa mitte.

## IPv6

- 128 bitti, kirjutatakse kuueteistkümnendsüsteemis kaheksa rühmana.
- Rühma algusest võib nullid ära jätta, ja ühe pika nullide jada võib asendada märgiga `::`.
- `2001:0db8:0000:0000:0000:0000:0000:0015` on lühidalt `2001:db8::15`.
- Kohtvõrgu prefiks on tavaliselt /64, sest siis saab seade endale ise aadressi teha.
- ARP-i asemel on naabrite otsimine (Neighbor Discovery), mis kasutab ICMPv6 sõnumeid.

Kuueteistkümnendsüsteemis on üks märk neli bitti: `0` = 0000, `9` = 1001, `A` = 1010, `F` = 1111.

## ARP

ARP leiab IP-aadressile vastava MAC-aadressi. Arvuti küsib kõigilt korraga, õige seade vastab, ja vastus jääb mõneks ajaks tabelisse.

ARP ei kontrolli, kas vastaja räägib tõtt. Ründaja võib öelda, et ruuteri aadress on tema oma, ja kogu liiklus käib siis tema kaudu. Selle vastu aitavad kommutaatori ARP-kontroll (Dynamic ARP Inspection) ja krüpteeritud ühendused.

```text
arp -a
```

## TCP ja UDP

| | TCP | UDP |
|---|---|---|
| Ühendus | Luuakse enne saatmist | Ei ole |
| Kadunud andmed | Saadetakse uuesti | Jäävad kadunuks |
| Järjekord | Pannakse õigeks | Nagu tuleb |
| Sobib | Veeb, e-post, failid | Kõned, mängud, DNS |

TCP alustab kolme sõnumiga: `SYN`, `SYN+ACK`, `ACK`. Lõpetamiseks on `FIN`, katkestamiseks `RST`.

- **Aken** ütleb, kui palju võib saata enne kinnitust. Aeglane vastuvõtja teeb akna väiksemaks.
- **MSS** on andmete hulk ühes segmendis, Ethernetis IPv4 puhul tavaliselt 1460 baiti.
- **SACK** lubab öelda, millised tükid on kohal, nii et uuesti tuleb saata ainult puuduvad.
- **Sokkel** on IP-aadress koos pordiga, näiteks `10.40.15.21:51344`.

| Pordid | Milleks |
|---|---|
| 0 kuni 1023 | Tuntud teenused |
| 1024 kuni 49151 | Registreeritud programmid |
| 49152 kuni 65535 | Ajutised, kliendi poolel |

## Kas ühendus töötab

Kontrolli lähemalt kaugemale. Esimene, mis ei vasta, näitab, kus viga on.

1. `ping 127.0.0.1`: kas arvuti enda võrgutarkvara töötab.
2. `ping` vaikelüüsile: kas kohtvõrk töötab.
3. `ping 1.1.1.1`: kas internet töötab.
4. `ping example.com`: kas nimed töötavad.
5. `tracert 1.1.1.1` (Linuxis `traceroute`): kus tee katkeb.

Ping kasutab ICMP-d, mille tulemüür võib kinni panna. Kui ping ei vasta, ei tähenda see veel, et teenus ei tööta.

## Teenused

### DHCP

Annab seadmele aadressi, maski, lüüsi ja DNS-serveri neljas sammus: Discover, Offer, Request, Acknowledge. Server kasutab UDP porti 67 ja klient 68. Serveritele, printeritele ja võrguseadmetele pane kindel aadress.

### DNS

Muudab nime aadressiks. Arvuti küsib oma DNS-serverilt, ja see küsib vajadusel edasi: juurserver, siis `.ee` server, siis domeeni enda server. Vastus jääb meelde kirjes märgitud ajaks (TTL).

Tavaliselt on kasutusel UDP port 53, pikkade vastuste puhul TCP port 53. Pahavara peidab end vahel DNS-i päringutesse, sest neid lastakse peaaegu alati läbi. Kahtlased on väga pikad, juhuslikud ja väga sagedased nimed.

`whois` näitab, millal domeen registreeriti. Paar päeva vana domeen pangakirjas on ohumärk.

### NAT

Muudab sisevõrgu aadressi avalikuks. Kodus jagavad kõik seadmed ühte avalikku aadressi, ja ruuter eristab ühendusi portide järgi (PAT). Turvauurijale tähendab see, et avaliku aadressi järgi ei näe, milline seade majas midagi tegi. Selleks on vaja ruuteri logi.

### Failid

| Protokoll | Port | Märkus |
|---|---|---|
| FTP | TCP 21, andmed eraldi ühenduses | Parool liigub avatult |
| SFTP | TCP 22 | Töötab üle SSH, krüpteeritud |
| TFTP | UDP 69 | Ilma paroolita, seadmete tarkvara laadimiseks |
| SMB | TCP 445 | Windowsi jagatud kaustad. Mitte kunagi internetti avada |

### E-post

SMTP saadab, IMAP hoiab kirjad serveris ja POP3 laeb need alla. Saatja nime on lihtne võltsida. Seda aitavad kontrollida SPF, DKIM ja DMARC.

### Veeb

| Kood | Tähendus |
|---|---|
| 2xx | Korras |
| 3xx | Mine mujale |
| 4xx | Viga päringus, näiteks 404 |
| 5xx | Viga serveris |

HTTPS on HTTP krüpteeritud ühenduses, port 443. Tabaluku märk ütleb, et ühendust ei saa pealt kuulata. See ei ütle, et leht on aus.
