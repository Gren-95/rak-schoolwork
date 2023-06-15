# Arvutivõrkude alusmõisted

## Võrkude tüübid

- **LAN** (Local Area Network): Kohtvõrk, väikesel geograafilisel alal asuv kokku ühendatud arvutite võrk (tüüpiliselt alla 1km laiusega), ühendust teiste võrkudega tüüpiliselt renditakse teenusepakkujalt, meediana kasutatakse enamasti vasekeerupaar või optilist kaablit. Teenindab mitmeid kasutajaid.
- **MAN** (Metropolitan Area Network): Metropolvõrk, võrk mis katab suuremat ala ja seal olevaid LAN võrke, tüüpiliselt alla 50km laiusega, omanikuks enamasti omanike ühisus või ISP
- **WLAN** (Wireless Local Area Network): Juhtmeta kohtvõrk, LAN arvutite omavaheline ühendamine samasse võrku toimub raadiosagedusliku meediaga. Teenindab mitmeid võrke.
- **WAN** (Wide Area Network): Laivõrk, laial geograafilisel alal asuv võrk mis ühendab kokku paljusid võrke sh. LAN võrke, kõige suurem WAN võrk on Internet, WAN võrkudes kasutatakse enamasti kaabeltehnoloogiaid.
- **WWAN** Wireless Wide Area Network: Juhtmeta laivõrk, kasutab ühendusmeediana mobiilside võrke (kärgstruktuuriga võrke) n. 4G, LTE või ka näiteks WiMAX tehnoloogiat.
- **PAN/WPAN** Personal Area Network: Personaalne kohtvõrk/Juhtmeta personaalvõrk, lühimaaühendusega personaalne võrk (vähem kui 10m) kasutaja seadmete kokku ühendamiseks, teenindab 1 kasutajat. Kõige populaarsem WPAN on Bluetooth tehnoloogial võrgud.

## Põhimõisted

- **Protocol** Protokoll: reeglistik mille alusel toimuvad andmeside protsessid, protokollid võivad olla realiseeritud nii riist- kui tarkvaraliselt. Andmeside toimimiseks peavad suhtlevad sõlmed toetama ühtesid ja samu protokolle.
- **Standard:** Kokkulepitud raamistik mille alusel tagatakse ühesugust toimimist ja ühilduvust.
- **Node:** võrgusõlm: seade millel on võrguvõimelisus ja võrgus suhtlemise oskus.
- **Topoloogiad** (Topology), on arvutivõrgu füüsilised või loogilised ühenduspõhimõtted. Siini topoloogia (Bus), täht topoloogia (Star), kontuur topoloogia (Partial mesh, Fully connected mesh), hierarhiline topoloogia (Hierarchical), punktist punkti (Point to Point), punktist mitmikpunkti (Point to Multipoint), hübriid (Hybrid) on sageli esinevad topoloogiad.
- **Packet:** pakett kindla vorminguga digitaalne transpordi konteiner andmete saatmiseks, sisaldab sihtaadressi ja tavaliselt ka lähteaadressi, lisaks hulga parameetreid mis aitavad pakettidel võrgus toime tulla, erinevate protokollide paketivormingud on erinevad.
- **Frame** Kaader: digitaalne võrgu ülekandeühik, sisaldab enamasti sünkroniseerimisühikuid kaadri alguse ja lõpu märgistamiseks, sisaldab ka tavaliselt andmelaadungi (Data Payload) kontrollmehhanismi.

## Signaal ja häired

- **Crosstalk** (XT) ülekostvus: elektrisignaali saatmisel üle metalltraadi tekkiv nähtus, kus elektromagnet väli hakkab mõjutama teistes traatides liikuva signaali parameetreid, põhjustades tavaliselt side halvenemise ja sidekiiruse langemise.
- **Ethernet:** (IEEE juhtmega kohtvõrgu tehnoloogia 802.3) kasutab CSMA/CD pöördumisviisi ja andmete edastamiseks kaadrit (Ethernet Frame)
- **Tx Transmit:** saatjaelement andmesides
- **Rx Receive:** vastuvõtjaelement andmesides
- **EMI Electro Magnetic Interference:** elektromagneetiline häire, mõju mida elektromagnetism negatiivselt avaldab andmeside kvaliteedile.
- **RFI Radio Frequency interference:** raadiosageduslik häire, mõju mida raadiosagedused negatiivselt avaldavad juhtmevaba side kvaliteedile.

## Seadmed ja andmeside viisid

- **Aktiivseadmed**, võrgukomponendid mis võimendavad vastuvõetud signaali edastamisel või muundavad signaali. (kommutaatorid, ruuterid, pääsupunktid, meedia konverterid jne.)
- **Broadcast:** Üldlevi, ühelt kõigile
- **Unicast:** Üksiklevi, ühelt teisele
- **Multicast:** Multilevi, ühelt pajudele, kes kuuluvad samasse multicast gruppi
- **Peer to Peer (P2P)** võrdõiguslik võrk igaüks võrgus saab jagada ja kasutada ressursse
- **Client-Server,** serveril põhinev võrk, server jagab ressursse võrku kliendid on ressursside tarbijad
- **Passiivseadmed**, võrgukomponendid millest signaal läbi liigub kuid komponent ei võimenda ega töötle signaali. (kaablid, ühenduspaneelid, antennid jne.)
- **NIC:** Network Interface Card, kaartmoodul võrguvõimelisuse saavutamiseks.
- **Signal modulating:** signaali modulatsioon. Analog-modulatsioon võimaldab üle analoog kandja saata mitut erinevat analoogsignaali , digitaal-modulatsiooni eesmärk on saata bitijada üle analoogkandja.
- **Simplex:** Ühepoolne kommunikatsioon, kanal töötab ühes suunas
- **Half duplex:** Kahepoolne kommunikatsioon, kanal töötab korraga ainult ühes suunas
- **Duplex:** Kahepoolne kommunikatsioon, samal ajal saab nii saata kui vastu võtta

## More material

- [Pictures: topologies](pictures/topologies/readme.md): bus, star, ring, mesh, network sizes, data centers and SDN
- [Pictures: osi-and-protocols](pictures/osi-and-protocols/readme.md): OSI model, protocol maps, IP, TCP and UDP headers
- [Pictures: signals](pictures/signals/readme.md): waves, modulation, noise and line codes
