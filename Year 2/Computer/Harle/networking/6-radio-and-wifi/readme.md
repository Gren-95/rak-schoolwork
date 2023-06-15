# Raadio ja WiFi

IEEE 802.11 standart sätestab WLAN tehnoloogia standardid, omab alamstandardeid a,b,g,n,ac,ax Kasutab raadio sagedusi 2,4GHz ja/või 5GHz, sagedusala jaotub kanaliteks, iga kanal on sagedusala väiksem lõik raadiovõrgu loomiseks. Erinevaid kanaleid läheb tarvis erinevate WLAN võrkude RFI vastastikmõju vähendamiseks.

| 802.11 | Sagedus (GHz) | Kanali laius (MHz) | Maks. Kiirus\* (Mbit/s) | MIMO kanaleid lubatud | Levi (m) sees | Levi (m) õues |
|---|---|---|---|---|---|---|
| a | 5 | 20 | 1,5 | - | 35 | 120 |
| b | 2.4 | 22 | 11 | - | 35 | 140 |
| g | 2.4 | 20 | 54 | - | 38 | 140 |
| n | 2.4/5 | 20 | 72 | 4 | 70 | 250 |
| n | 2.4/5 | 40 | 450 | 4 | 70 | 250 |
| ac | 5 | 20 | 450 | 8 | 35 |  |
| ac | 5 | 40 | 867 | 8 | 35 |  |
| ac | 5 | 80 | 1730 | 8 | 35 |  |
| ac | 5 | 160 | 2600 | 8 | 35 |  |
| ax |  |  |  |  |  |  |

\* teoreetiline kiirus

## 2,4GHz kanalid

2,4GHz jaotumine, 22MHz kanaliteks. 1,6,11 on üle-kattuvuseta kanalid. Kanal 14 pole Euroopas lubatud.

![2,4GHz kanalid](src/2.4ghz-channels.svg)

## 5GHz kanalid

5GHz jaotumine kanaliteks, esineb regionaalseid piiranguid milliseid kanaleid, millisel juhul võib kasutada, 36-48 on ainult siseruumide jaoks, siseruumid 52-64 DFS ja TPC, 100-128 DFS ja TPC, 149-165 SRD.

![5GHz kanalid](src/5ghz-channels.svg)

DFS = Dynamic Frequency Selection; TPC = Transmit Power Control; SRD = Short Range Devices 25 mW max power.

DFS on tehnoloogia mis skaneerib Doppler ilmaradari signaali olemasolu, kui ilmaradar avastatakse blokeeritakse Wifi võrgus nende sageduste (kanalite) kasutamine ja WiFi peab kasutama teisi sagedusi (kanaleid), kui ilmaradari signaal puudub saab sagedusi/kanaleid kasutada.

## Antennid

2,4GHz Ultra high frequency (UHF), Detsimeeter lainepikkus. 5GHz Super high frequency (SHF), Sentimeeter lainepikkus. Signaali tugevust mõõdetakse **dbm** (detsibelli millivati kohta) ühikuga.  dbi -**i** tähistab isotroopset teoreetilist antenni ja sellega võrdlust. WiFi antennid jagunevad tehniliselt: ühesuuna (directional) ja mitme suuna (omni directional), ühe suuna alamliigid on: Yagi-, Parabool-, võrk-, paneel- ja sektorantenn, mitme suuna alamliigid on: vertikaalne omni-, monopole-, dipoole-, ring-, horisontaalmast ja koonusantenn.

![Antenni polarisatsioon](src/antenna-polarization.svg)

![Antennide tüübid](src/antenna-types.svg)

Monopole omniantenni signaalilevi mudel:

![Monopole omniantenni signaalilevi mudel](src/omni-antenna-radiation.svg)

High gain antenna tähendab antenni signaaliala fokuseerimist kitsamale alale suurendades sellega levi ulatust.

![Antenni paigutus majas](src/antenna-placement.svg)

Antenn tuleb positsioneerida vastavalt tehnilistele eripäradele, valesti paigaldatud antenn tähendab halvemat levi ja väiksemaid võimalikke kiirusi.

## Raadiolaine levi

Raadiolaine liikumisel keskkonnas tekkivad hälbed, mis mõjutavad signaali kvaliteeti ja ülekande võimaliku kiirust. WiFi raadiolainete puhul on tähtis otsenähtavus (LOS, Line of Sight) kõik objektid saatja ja vastuvõtja vahel mõjutavad esialgset signaali.

![Peegeldumine, hajumine, neeldumine, murdumine ja difraktsioon](src/radio-wave-effects.svg)

## Antenni konfiguratsioonid

![SISO, SIMO, MISO ja MIMO](src/siso-simo-miso-mimo.svg)

- Single Input Single Output
- Single Input Multiple Output
- Multiple Input Single Output
- Multiple Input Multiple Output

Mitu antenni suurendavad võrgu läbilaskevõimet, seeläbi kogu võrgu kiirust, mitmik antennid võimaldavad ka paremat signaali veaparandust.

## SSID

**SSID** on WiFi võrgu nimi, mida raadioeetris levitatakse ja mille alusel on võimalik võrguga liituda.

ServiceSetIDentifier

## WiFi režimid

- Ad hoc: WiFi võrgukaardist WiFi võrgukaarti ilma täiendavate võrguseadmeteta.
- Access Point Mode (AP, infrastructure): Muudab kaabelvõrgu ühenduse juhtmeta võrguks ja lubab seeläbi juhtmeta klientide liitumise.
- Station Mode: kliendi režiim, lubab liituda olemasolevate WiFI võrkudega või teiste klientidega.
- Bridge Mode: võrgusild ühendub kliendina raadiovõrku ja võimaldab enda külge ühendada juhtmega võrguseadmeid, mis saavad ühenduse muu võrguga läbi silla raadioeetri.
- Point to Point Mode: punktist punkti ühendus, sillad ühenduvad üksteisega (tavaliselt kasutades suundantenne)sobib hästi pikemate vahemaade linkimiseks.
- Point to Multi Point Mode: punktist mitmikpunkti, tsentraalne sild suudab luua lingi mitme teise sillaga samal ajal ühenduvad sillad saavad olla ainult ühes lingis.
- Wireless Mesh, juhtmeta kontuurvõrk, igal sillal võrgus saab olla mitu linki
- Repeater Mode, võrgulaiendaja, kordab ja võimendab pääsupunktist vastuvõetud raadio signaali, võrgukaabliga ühenduses pole. Peab olema sama SSID, kanal ja turbesätted.
- WDS (Wireless Distribution Service) Bridge, võrgulaiendaja erim, ühe AP külge saab ühendada mitu teist AP-d luues suurema ulatusega sama võrgu. Peab olema sama SSID, kanal ja turbesätted, TKIP pole toetatud. Pole ametlik standard seetõttu on ühilduvus problemaatiline.
- Hotspot: AP millel on veebileht ja täiendav autentimissüsteem kasutajate haldamiseks.

## More material

- [Slides](radio-and-wifi-slides.pdf)
- [Pictures: wifi](pictures/wifi/readme.md): channels, wireless modes, coverage maps and access points
- [Pictures: antennas](pictures/antennas/readme.md): antenna types, radiation patterns and radio connectors
