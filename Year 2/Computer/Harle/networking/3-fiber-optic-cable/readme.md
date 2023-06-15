# Optilise kaabli tehnoloogiad

![Optiline kaabel](src/fiber-cable-cutaway.svg)

![Optiline kiud](src/fiber-core-closeup.svg)

Optilse kaabli puhul kasutatakse klaasi või plastfiibri kiudu, mille kaudu saab saata valgus signaale üle pikemate vahemaade kui vasekeerukaabli puhul, samuti ei häiri optilist kaablit EMI ja RFI, lisaks on optilise kaabli pealtkuulamine tehniliselt väga keerukas. Optilise kaabli otste ühendamine on tehniliselt keerukam ja kulukam tegevus kui vasekaabli puhul, samuti on kaablimeeter oluliselt kallima hinnaga. LAN kiirusstandardid on samad kui vasekeerupaari kaabli puhul (10/100/1000/10G/40G/100G).

## Kiudude tüübid

- **Simplex:** ühe valguskiuga kaabel kasutatakse nii ühepoolses kui kahepoolses sides üle sama kiu.
- **Duplex:** 2 valguskiuga kaabel kasutatakse kahepoolse side puhul, saatmiseks ja vastuvõtuks on erinevad kiud.
- **Single-mode:** ühe kiu sees kasutatakse ühte valgusteed, levib kuni 50x kaugemale kui Multi-mode
- **Multi-mode:** ühe kiu sees kasutatakse mitut valgusteed.

![Multi-mode ja single-mode kiud](src/multimode-and-single-mode.svg)

## Pikkused ja kiirused

OM (Optical Multimode) kaablitüübid, maksimum pikkused ja kiirused, 1) @850nm 2) @1300nm

|  | Fast Ethernet 100Mb | 1 Gb Ethernet | 1 Gb Ethernet | 10 Gb Ethernet | 40 Gb Ethernet | 100 Gb Ethernet |
|---|---|---|---|---|---|---|
| OM1 (62.5/125) | 2000 m | 300 m / 600m | 550 m | 33 m / 300 m | - | - |
| OM2 (50/125) | 2000 m | 550 m | 550 m | 82 m / 300m | - | - |
| OM3 (50/125) \*LO | 2000 m | 550 m | 550 m | 300 m / 300 m | 100 m | 100 m |
| OM4 (50/125) \*LO | 2000 m | 550 m | 550 m | 550 m / 300m | 150 m | 150 m |

\*LO Laser Optimized

SMF (Single Mode  optical Fibre ) 1550nm,

| Tüüp | Kaugus |
|---|---|
| OS1 Indoor | 16km |
| OS2 Outdoor | 40km |

## Konnektorid

Kõige levinumad optilise kaabli konnektorid on SC ja LC

| SC-SC Duplex | LC-LC Duplex |
|---|---|
| ![SC-SC Duplex](src/sc-duplex.svg) | ![LC-LC Duplex](src/lc-duplex.svg) |

**Erinevad fiibri otsad**

![Erinevad fiibri otsad](src/fiber-connector-types.svg)

## Omadused ja paigaldus

- Optilisel kaablil on 10x suurem tõmbetugevus kui vasekeerupaarikaablil, siiski ei või kaablile liigset stressi tekitada.
- Optilist kaablit kasutatakse LAN võrkudes enamasti vertikaalkaabelduses ja kohtades kus on vaja teha pikemad lingid kui vasekeerupaari tehnoloogia võimaldab.
- Painderaadius peab olema vähemalt 15x kaabli läbimõõt, kui tootja pole sätestanud teisiti.
- Erinevate optiliste kaablitüüpide kooskasutamine on väga ebasoovitav.
- Kaablid on optimeeritud kindlale valguse lainepikkusele ja testitud vastamaks kindlale standardile.
- Optilise kaabli otsad ja optilised pesad on vastuvõtlikud tolmule ja määrdumisele, seepärast pesad kasutamata ühendused ja kaablid olema otstest korgistatud.
- Optiliste kaablite otste valmistamine on keerukas, täpsust ja aega nõudev protsess, seetõttu eelistatakse valmis kaabliotsi (Pigtail) mis sulatatakse (Splicing) optilise kaabli otsa.
- Optilise kaabeltehnoloogia juures on kõige kulukamad aktiivseadmed, kaabel ise on odavam kui vasekeerupaarikaabel.

## Demo: Optilise kiu ühendamine Splicing tehnoloogi abil

![Optilise kiu keevitusseade](src/fusion-splicer.svg)

![Pigtail kaabliotsad](src/pigtails.svg)

## Demo: FO Splice Box ühendamine

![Optiline seinakarp](src/fiber-wall-box.svg)

![Optiline jätkukarp](src/fiber-splice-box.svg)

## Ühenduskaablite värvikoodid

Kokkuleppelised optiliste ühendus kaablite värvikoodid:

![SMF ja MMF kaablite värvid](src/smf-and-mmf-colors.svg)

| Värv | Kaabli tüüp |
|---|---|
| Kollane | OS1,OS2 |
| Oranž | OM1,OM2 |
| Akvamariin sinine | OM3,OM4 |
| Laimiroheline | OM5 |

Kiudude ühendused paigutatakse spetsiaalsetele alustele (Splice tray), alused omakorda karpidesse või sahtlitesse. Kaabli ülejääk  (Slack) keritakse korralikult kokku.

Kui optiline kaabli pistiku otsa käib kaitsekork (Dust cap) kui kaabel pole kasutuses, samuti käivad kaitsekorgid optika konnektorite pesadesse, määrdumine mõjub valgussignaali ülekandele negatiivselt.

![Optilised ühenduskaablid](src/patch-cable-dust-caps.svg)

![LC adapter kaitsekorkidega](src/adapter-dust-caps.svg)

## Ühenduste poleeritus aste

![PC, UPC ja APC poleeritus](src/polish-types.svg)

Opiliste kaablite pistikutes ja pesades on fiibrikiu kontaktid lihvitud erinevate astmetega:

- **Flat:** sirge lõige pole otste poleeritust, kõige suurem valguskadu peegeldumise tõttu
- **PC (Physical Connector):** ots kergelt silindriliseks poleeritud
- **Ultra Physical Connector:** ots tugevalt silindriliseks poleeritud
- **Angled Physical Connector:** otsad poleeridud 8kraadise nurga all, kõige väiksem valguskadu peegeldumise tõttu

![Peegelduskadu poleerituse järgi](src/polish-reflectance.svg)

**APC tüüpi ühendused pole ühilduvad Flat/PC/UPC ühendustega, APC ühenduspessa võib ühendada ainult APC otsaga optilise kaabli pistiku.**

## TIA/EIA 598-C skeemi kiudude järjekord

Kui kiude on rohkem kui 12 siis on isolatsiooni värvil must triip, kui rohkem kui 24 siis 2 triipu jne.

![Kiudude värvide järjekord](src/fiber-color-order.svg)

## WDM: Wavelength Division Multiplexing

Tehnoloogia millega on võimalik üle ühe fiibrikiu kaudu saata samal ajal mitme  eri lainepikkusega signaali. Kasutusel enamasti ISP võrkudes.

![WDM tööpõhimõte](src/wdm.svg)

## Bidi

Bi-Directonal transiivrid on ühe fiibrikiu jaoks ja ühe pordilised, saatmiseks ja vastuvõtmiseks on erinevad lainepikkused, Transiivrid moodustavad paari mille Tx ja Rx on vastupidistel lainepikkustel.

Näiteks: Bidi sfp1 Tx1310nM, Rx 1550nM; Bidi sfp2 Tx1550nM, Rx 1330nM

![SFP ja Bidi SFP](src/sfp-and-bidi-sfp.svg)

## More material

- [Cable testing](../book-notes/cable-testing.md): loss budget, power meter and OTDR
- [Slides](fiber-optic-cable-slides.pdf)
- [Pictures](pictures/readme.md): fiber types, color codes, connectors and splicing
