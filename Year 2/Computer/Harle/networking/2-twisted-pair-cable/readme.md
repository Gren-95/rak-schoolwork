# Vasekeerupaari kaabli tehnoloogiad

![Vasekeerupaari kaabel](src/utp-cable.svg)

Copper Twisted Pair, Tänapäevastes LAN võrkudes kõige enamakasutatav kaablitüüp, 8 isoleeritud vask traati, 4 paari, mis on kahe kaupa kokku keerutatud, kindla sammu alusel traatide kokku keerutamine vähendab elektro-magneetilist (EMI) mõju side kvaliteedile ja võimaldab seega suuremaid andmeedastus kiirusi. Traadid võivad olla ühekiulised Solid või mitme kiulised Stranded

![Ühekiuline ja mitmekiuline traat](src/solid-and-stranded-conductor.svg)

Ühekiulised traadid on jäigad ja taluvad seetõttu vähe korduvat painutamist, sobivad seetõttu asukohtadesse kus kaableid korduvalt pole vaja liigutada (karbikud, kaablirennid, redelid, tunnelid jms), hinna poolest odavamad kui mitmekiulised traadid. Mitme kiulised traadid on pehmemad ja taluvad hästi korduvat painutust, kasutatakse tavaliselt kasutaja seadme ühendamiseks, ei sobi välikasutusse, traadiotsad oksüdeeruvad oluliselt kiiremini.

## RJ45 pistik ja ühendusskeemid

Traatide isolatsioonid on värvikoodiga, et võimaldada korrektse ühenduse loomist. Standard võrgukaabli pistikute RJ45 (Registered Jack 45) ühendusskeemid TIA/EIA 568A ja TIA/EIA 568B

RJ45 (8 pin 8 conductor -8P8C) pistik mis vajab ühenduse saavutuseks enamasti kaablitangidega kokku-vajutamist.

| RJ45 varjeta | RJ45 varjega | RJ45 varjeta, modulaarne, traadijuhikuga. |
|---|---|---|
| ![RJ45 varjeta](src/rj45-unshielded.svg) | ![RJ45 varjega](src/rj45-shielded.svg) | ![RJ45 varjeta, modulaarne, traadijuhikuga](src/rj45-modular-with-guide.svg) |

Traadid lähevad RJ pistikusse vastavalt EIA/TIA standardile A või B skeemi järgi, traate loetakse klemmide poolselt otsalt vasakult paremale kui pesalukusti (register) on pööratud sinust eemale.

![EIA/TIA 568A](src/t568a-pairs.svg)

![EIA/TIA 568B](src/t568b-pairs.svg)

### RJ45 pistikupesa elektriline signaliseerimis skeem

![RJ45 pesa signaalid](src/rj45-socket-signals.svg)

## Otsekaabel ja pööratud kaabel

Vasest keerupaari võrgukaabel mille otsad on sama standardi järgi on **otsekaabel** Sraight Through, kaabel mille üks ots on **A** ja teine **B** on **pööratud kaabel** Cross Over cable (Vastab standardile 100Base TX e. 100Mb/s). Gigabit Crossover puhul on vaja pöörata ka sinise ja pruuni paarid.

![Pööratud kaabli ühendusskeem](src/crossover-cable-wiring.svg)

Millal on vaja otsekaablit millal pööratud kaablit oleneb aktiivseadmete füüsiliste portide ühendusest, eksisteerib kolm tehnoloogiat. **MDI** (Medium Dependent Interface) füüsiline Tx ja Rx kokku pööramine peab toimuma kaabliga, **MDIX** (Medium Dependent Interface Crossed) Tx ja Rx kokku pööramine toimub mooduli siseselt, Auto **MDIX** (Medium Dependent Interface Crossed automatical) moodul tuvastab Tx ja RX paarid automaatselt ja suunab vajadusel risti.

![MDI pooled ja pööratud kaabel](src/mdi-crossover.svg)

Ühendus peab olema selline, et saatja ja vastuvõtja paarid viiakse kokku, kas võrgumooduli siseselt või kaabliga, kehtib reegel, et pööramine peab toimuma paaritu arv kordi, tänapäeva võrguseadmed on enamasti Auto MDIX (kehtib enamasti Gigabit kiirusega liideste kohta), seega seadmed keeravad ühenduse enda jaoks ise õigeks, vanemate seadmete puhul tuleb konsulteerida dokumentatsiooniga.

## Paindetugevdus

**Paindetugevdus** e. kaabliking e. murdumiskaitse on oluline vahend võrgu kaabelduse töökindluse tõstmiseks, murdumiskaitse võtab kaabli ja pistiku ühenduskohas koormuse enda kanda ja kaitseb seega traadipaare füüsilise koormuse eest.

![Murdumiskaitsed](src/rj45-boots.svg)

## RJ45 pistiku ühendamise demo

![RJ45 pistiku ühendamine](src/crimping-rj45-plug.svg)

## 110 bloki ühendamise demo

![110 bloki ühendamine](src/punching-down-110-block.svg)

## Kaabli otste ja kaabli testimine demo

![Kaabli testimine](src/cable-testing.svg)

![Kaablitester](src/cable-tester.svg)

Vasekeerupaari tehnoloogia tööriistad on üldiselt üsna taskukohase hinnaga, kaabeldust ja ühendusi on võimalik teostada üsna odavate tehniliste vahenditega, samuti on tööprotsess üsna lihtne. Kaablite sertifitseerimise seadmed seevastu on väga kallid.

## Tootjaspetsiifilised lahendused

Eksisteerivad ka tootjaspetsiifilised lahendused, näiteks:

**GG45** (Nexans) 8 juhti on viidud pistikus ja pesas üksteisest võimalikult kaugele, ühilduvus RJ45-ga, kasutusel 10Gib/s võrkudes.

![GG45 pesa](src/gg45-jack.svg)

![GG45 pistik](src/gg45-plug.svg)

**TERA** (Simeon) võimaldab kaabli jagamist kuni nelja erineva teenuse vahel: LAN, IP-telefon, Valveseadmed, televisioon. Kasutusel 10Gib/s võrkudes.

![TERA pesa](src/tera-wall-outlet.svg)

![TERA pistik](src/tera-plug.svg)

**EC-7,** 4 paari, iga 600MHz, 1GiB paar, võimalik 4 erinevat teenust samas kaabli kaudu.

![EC-7 pistik](src/ec7-plug.svg)

## Kaabli välimine kate

**Kaabli välimine kate** (isolatsioon) ülesandeks on traadipaaride isoleerimine ja kaitsmine, kaablihülsse on mitmest materjalist ja need on erinevate otstarvetega.

- **PVC** (Poly Vinyl Chloride): kõige odavam isolatsioon, pole UV ega termiliselt suure taluvusega, ei talu naftatooteid, põlemisel äärmiselt mürgise suitsuga, sobib asukohtadesse kus ei ole palju inimesi, või asukohtadesse kus on eraldi kaablitunnelid vms. mis ei puutu olmeõhuga oluliselt kokku.
- **LSZH** (Low Smoke Zero Halogen): põlemisel eraldub vähem suitsu kui PVC puhul, suits ei ole niivõrd mürgine, sobib asukohtadesse kus kaablid puutuvad olmeõhuga kokku ja kus on palju inimesi ruumides.
- **Plenum:** spetsiaal kattega kaabel (kevlar või teflon) kaabel on isekustuv ja eritab põlemisel minimaalselt suitsu, võib paigaldada oleme-õhu šahtidesse, kõige kallim hülsitüüp.
- **Raiser:** vertikaalse tulelevikutõkkega kaabel, osaliselt isekustuv, põlemisel tekitab suitsu, kasutatakse tavaliselt liftišahtides mille kaudu ei ventileerita olmeõhku.
- **Spetsiaalkatted:** UV kindlus, termiline taluvus, õli ja kemikaali kindel (tööstuslik), mehaaniline taluvus, soomus jne. kaablid tuleb valida vastavalt sihtkasutusele, vale isolatsiooni kasutamine põhjustab varem või hiljem probleeme.

## Kaabli märgistus

**Kaablile prinditud info,** iga 1 m tagant on kaablitele prinditud info kaabli omaduste kohta, lisaks meetrikood mis aitab vedamisel pikkuseid mõõta

![Kaablile prinditud info](src/cable-jacket-marking.svg)

**AWG** American Wire Gauge: juhtme läbimõõdu standard, mida väiksem on AWG seda suurem on juhi läbilõige.

## Varje tüübid

![Varje tüübid](src/shielding-types.svg)

| Vana nimi | Uus nimi | Väline varje | Paari varje |
|---|---|---|---|
| UTP | **U/UTP** | - | - |
| STP | **U/FTP** | - | foolium |
| FTP | **F/UTP** | foolium | - |
| S-STP | **S/FTP** | metallvõrk | foolium |
| S-FTP | **SF/UTP** | võrk ja foolium | - |
| PiMf | **F/FTP** | foolium | foolium |

## Kaabli kategooriad

| Kategooria | Sagedus | Maksimum kiirus; distants | juhi läbimõõt, min. varje vajadus |
|---|---|---|---|
| Cat5 | 100MHz | 100 Mbit/s 100m | 24-26 AWG, U/UTP |
| Cat5E | 100MHz | 1000 Mbit/s 100m | 24-26 AWG, U/UTP |
| Cat6 | 250MHz | 1000 Mbit/s 100m / 10 Gbit/s 37-55m | 22-24AWG, U/UTP |
| Cat6A | 500MHz | 10 Gbit/s 100m | 22-24AWG, F/UTP |
| Cat7\* | 600MHz | 10 Gbit/s  100m | 22-23AWG, F/UTP |
| Cat7A\* | 600-1000MHz | 10 Gbit/s 100m / 40 Gbit/s 50m\*\* / 100 Gbit/s 15m\*\* | 22-23AWG, S/FTP |
| Cat8 | 1600-2000MHz | 25 Gbit/s / 40 Gbit/s 4-30m | S/FTP |

\* Category 7 ja 7A pole ANSI/TIA-568-C.2 standardi poolt tunnustatud.

\*\* testitud ainult laboris, reaalsed kiirused pole kindlad

Võrgu kaabli eeldatav eluiga on 15-20 aastat, kaabeldus peab vastu pidama vähemalt kaks generatsiooni aktiivseadmeid, seetõttu on alati eelistatavam kasutada tuleviku kindluse huvides kõige paremat tehnoloogiat ja kvaliteeti, kaabelduse planeerimisel tuleb mõtelda pikale perspektiivile, hetke kokkuhoid võib tulevikus kordades kallimaks osutuda.

## Vase keerupaari kaablipaigalduse head praktikad

| Tee nii | Ära tee nii |
|---|---|
| Minimaalne painderaadius on vähemalt 4 kordne keerupaari kaabli läbimõõt | Ära venita, keeruta, pigista, kägista, jäta surve alla, jäta kaableid toeta, vääna või muul viisil kaablile füüsilist stressi tekita |
| Eelista kaablite punti sidumisel takjapaela | Ära keeruta paare liialt lahti, 13mm maksimum, sama kehtib ka isolatsiooni eemalduse kohta |
| Alati märgista kaablid, kaabli nr ja kuhu pesasse kaabel läheb, mõlemas kaabli otsas | Ära ületa kaablite vedamisel maksimaalset tõmbetugevust 10kg |
| Alati dokumenteeri kaabeldus | Ära vea varjeta kaableid EMI väljade lähedusest |
| Alati testi kaabeldus ja otsad üle | Ära kunagi kasuta klambripüstolit |
| Kaabelda struktuurselt | Ära kunagi ületa 100m limitatsiooni |
| Kasuta värvikoode kaablite kasutuse märkimiseks | Ära vea UTP kaableid toitekaablite lähedusest |
| Eelista kvaliteetseid komponente | Ära rulli kaableid liialt väikse läbimõõduga kokku |
| Kasuta mitme ja ühekiulist kaablit selleks ettenähtud kohtades | Ära kasuta kaablit lahendustes milleks kaabel pole disainitud |
| Järgi tootja reegleid ja standardeid |  |
| Jäta piisav kaablivaru, võimalusel vähemalt 1m |  |

## More material

- [Cabling installation](../book-notes/cabling-installation.md) and [cable testing](../book-notes/cable-testing.md): notes from the books
- [Slides](twisted-pair-cable-slides.pdf)
- [Older slides](twisted-pair-cable-slides-older.pdf)
- [Pictures: twisted-pair](pictures/twisted-pair/readme.md): cable structure and shielding types, plus coaxial cable
- [Pictures: copper-connectors](pictures/copper-connectors/readme.md): RJ45 plugs and jacks, T568A and T568B wiring, GG45, TERA and EC7
