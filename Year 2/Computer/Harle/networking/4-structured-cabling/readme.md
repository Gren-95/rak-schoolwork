# Struktuurne kaabeldus

568C standart

Koosneb komponentidest:

- Horisontaal kaabeldus (Horizontal Cabling)
- Vertikaal kaabeldus (Vertical Cabling)
- Töökoht (Work Area)
- Telekommunikatsiooniruum (Telecommunication room)
- Seadmeruum (Equipment room)
- Hoone ühendus (Entrance Facility, building Entrance)

## Horisontaal kaabeldus

Kulgeb võrguseadmete kapist (Main Distribution Frame, MDF) lõpliku töökohani (Work Area) või järgmise väiksema seadmekapini (Intermediate Distribution Frame, IDF)

Kasutatakse ühenduspaneele (Patch Panels) ja ühendus pesi (Jack) luues nende vaheline püsiv link (Permanent link), mille pikkus TP kaabli puhul ei ületa 90m, paneeli ja pesa otste traatidega ühendamist nimetatakse otsamiseks (Terminating), lingi mõlemas otsas kasutatakse ühenduskaableid (Patch Cable), ühe ühenduskaabli pikkus ei või ületada 5m, ühenduskaabel on tavaliselt mitme kiuline TP. Kogu kahe punkti vahel olevat ühendust nimetatakse kaablikanaliks (Cable Channel). Kliendipoolsel osal on lubatud vajadusel konsolideerimis punkti (Consolidation Point) või MUTOA-d (Multi User Telecom Outlet). Püsi lingi kaablid paiknevad redelitel, kanduritele, kaablikarbikutes, kanalites, tunnelites vms kaablite juhtimiseks ettenähtud kohtades, NB varjestamata püsilinki ei soovitata vedada koos toitepinge kaablitega koos, samuti tuleb varjestamata kaabli puhul vältida tugeva EMI ja RFI väljaga alasid.

![Kanal ja püsiv link](src/channel-and-permanent-link.svg)

Horisontaalses struktuuris kasutatakse ka tsoon-kaabeldust, kus poleks mõistlik luua palju pikkasid individuaalseid kanaleid, selle asemel viiakse kiire ühendus jaotussõlme mis asub töökoha lähedal. Kasutatakse tavaliselt andmekeskustes, kuid kasutatav ka avatud planeeringuga kontoris.

![Tsoon-kaabeldus](src/zone-cabling.svg)

## Vertikaalne kaabeldus

**Vertikaalne kaabeldus** Kasutusel vertikaalselt kaablikappide ühendamiseks erinevate korruste vahel, tavaliselt kasutatakse optilist kaablit. Kaabeldus on kappide vaheline, töökohani ühendamine käib horisontaalse kaabelduse kaudu. Vertikaalset kaabeldust nimetatakse ka võrgu selgrooks (Backbone).

![Horisontaalne ja vertikaalne kaabeldus hoones](src/structured-building.svg)

## Töökoht

Töökoht on pesad töökoha vahetus läheduses, tänapäeval on mõistlik, et igal töökohal on vähemalt 2 võrgupistiku pesa, pesad võivad olla seinapealsed, karbiku sisesed, süvistatavad või mööblisse integreeritavad vms. Kasutuseta pesad on soovitatav kaitsta tolmu eest selleks on osad pesad tolmukaitseluugiga või kasutada kummist pesa kaitsekorke. Optiliste kaablite ühenduspesad on kohustuslik kaitsta korgiga kui seal pole ühenduskaablit küljes, samuti peab olema optilisel ühenduskaablil mõlemas otsas kaitsekorgid kui kaabel pole kasutuses.

![Kahe pesaga seinapistik](src/wall-socket.svg)

![Pesa kaitsekork](src/dust-cover.svg)

## Telekommunikatsiooniruum

Telekommunikatsiooniruum, seadmeruum ja hoone ühendus punkt on tavaliselt sama ruum, ruum peab olema turvaline ja tagama piisava jahutuse mis väldiks seadmete ülekuumenemise. Ideaaljuhul on ruum hoones keskel ja hargneb tähe kujuliselt. Ruumi olemasolul on soovitav hoida passivkomponendid nagu ühenduspaneelid ja aktiivseadmed nagu kommutaatorid ning serverid eraldi kappides.

## Varjestatud kaabeldus süsteem

Varjestatud kaabelduse puhul peab varjetehnoloogiat kasutama terve kanali ulatuses, samuti on vaja kasutada seadmekapi elektrilist maandamist.

![Varjestatud süsteemi maandus](src/grounding.svg)

1. Varjestatud pesa
2. Varjestatud ühenduspaneel
3. Ühenduspaneeli maandus raami
4. Raami maandus hoone maanduslatti

## Struktuurse kaabelduse soovitused

- Eelista tehases valmistatud sobiva pikkusega ühenduskaableid
- Kasuta erinevat värvi kaabli isolatsioone kaablite eristamiseks kasutus tuubiti.
- Alati märgista ja sildista: pesad, kaablid ka ühenduskaablid ja ühenduspaneelid
- Alati dokumenteeri kaabeldus, pesade, kaablite, seadmete jms. asukohad ja numbrid, tehnilised parameetrid ja testimis tulemused.
- Jäta 1,5 m kaablivaru püsilingi mõlemasse otsa
- Kasuta kaablijuhikuid ja hoidjaid
- Kaabelda sümmeetriliselt ja süsteemselt
- Ära kasuta liig pikkasid lingi- ja ühenduskaableid
- Esimesel korral kohe struktuurselt ja korralikult kaabeldamine on kokkuvõttes kõige odavam.

## More material

- [Cabling installation](../book-notes/cabling-installation.md), [server rooms and racks](../book-notes/server-rooms-and-racks.md) and [fire ratings](../book-notes/fire-ratings.md): notes from the books
- [Slides](structured-cabling-slides.pdf)
- [Older slides](structured-cabling-slides-older.pdf)
- [Cable installation tips](cable-installation-tips-slides.pdf)
- [Pictures: structured-cabling](pictures/structured-cabling/readme.md): building cabling, grounding, labels and installation rules
- [Pictures: racks](pictures/racks/readme.md): cabinets, patch panels, tidy and messy cabling
- [Pictures: testers](pictures/testers/readme.md): cable, fiber and Wi-Fi test tools
