# Kaabelvõrgu levinud seadmed, lühi ülevaade

- **Võrgukaart/võrgumoodul**, NIC (Network Interface Card) moodul võrguliidese kaudu suhtlemiseks, esineb emaplaatidele integreerituna ja mitmesuguste kaartmoodulitena.
- **SFP** (Small Form-factor Pluggable) e.  mini-GBIC (Gigabit interface converter ) miniatuurne võrgu transiiver mooduli formaat, kuumvahetatav. SFP+ moodul on 10Gb/s võimekusega.
- **Võrgulüliti, kommutaator** (Switch, Layer 2 Switch) Ethernet võrgu seade mis võimaldab Ethernet kaadreid sihtkohani edastada vastavalt kaadri päises olevale riistvara aadressile, LAN võrkudes peamine ühendav komponent. LAN võrgulülitid kasutavad täht-topoloogiat (Star topology), võrgulüliti eelkäija jaotur (Hub) lülitab Ethernet kaadreid ilma kaadripäiseid lugemata.
- **Ruuter, marsruuter** (Router) seade mis võimaldab võrguliiklust ühest loogilisest või füüsilisest võrgust teise võrku. Serva ruuter (Edge Router): klientide teenindamiseks, kliendid on ühenduses ruuteriga mis võimaldab omakorda ühenduda järgmise võrguga (tavaliselt WAN võrguga). Tuumik ruuter (Core router), ruuter mis marsruudib teistest ruuteritest tulevaid ühendusi.
- **Meedia muundur, konverter** (Media Converter) seade mis võimaldab üht tüüpi signaali muundada teiseks signaalitüübiks (Tavaliselt arvutivõrkudes elektrisignaal valgussignaaliks ja vastupidi)
- **POE seadmed** (Power Over Ethernet) seda tehnoloogiat toetavaid seadmeid on võimalik elektritoitega varustada üle vasekeerupaari kaabli, säilitades andmevahetus võimekuse. POE injector- suunab andmekaablisse elektrivoolu. POE splitter- POE toitega andmekaablist eraldatakse andmesignaalid ja elektrivool, saab elektrivoolu jagada ka POE tehnoloogiat mitte omavatele seadmetele. POE Extender/repeater võimaldab pinget vahepeal võimendada.
- **PLC seadmed** (Power Line Communication) seadmed andmeside teostamiseks üle kohaliku elektrivõrgu, vajab vähemalt PLC seadmete paari mis tulevad omavahel sünkroniseerida.
- **IP telefon**, telefoni heli ja video ülekandeks kasutatakse Ethernet kaablit ja tehnoloogiat ja TCP/IP protokolli, vajab PBX serverit.
- **IP PBX server** (Private Branch Exchange) lokaale IP telefonide serversüsteem millega IP telefonid ühenduvad.
- **IP kaamerad** ja salvestussüsteemid, valvesüsteemid mis kasutavad Ethernet tehnoloogiaid
- **Võrguketta süsteem** NAS (Network Attached Storage) võrgu salvestussüsteem mis võimaldab kausta tasandil (Folder Share) ressursi jagamist.
- **Salvestusvõrk SAN** (Storage Area Network) võimaldab üle võrgu jagada ketta ressurssi, ketta tasandil.
- **DSL seadmed** (Digital Subscriber Line) tehnoloogiad andmeside teostamiseks üle telefoniside kaablite.
- **Kaabelmodem seadmed** (Cable Modem) koaksiaal (Coaxial) antennikaablit kasutav tehnoloogia, andmeside teostamiseks üle TV-kaabli
- **Pasiiv Optikavõrgu seadmed** PON (Passive Optical Network) ISP-de poolt kasutatav optikavõrgu lahendus fiibriühenduse klientideni viimiseks.

## More material

- [Slides](wired-network-devices-slides.pdf)
- [Pictures](pictures/readme.md): network cards, switches, routers, modems, PoE, IP phones and storage
