# Ethernet andmelülitus

**Eetrivõrk** (Ethernet) on LAN võrkudes kasutatav tehnoloogia, mis kasutab CSMA/CD protokolli võimaldades ülekandemeediat jagada ja teostada meediakanali kontrolli.

## Kaader

**IEEE 802.3 Ethernet** võrkudes toimub andmelülitus kaadritena, kaader on kokkulepitud digitaalne konteineriformaat andmete saatmiseks. Kaader algab biti jadaga mis tähistab kaadri algust (preambula) , seejärel on kaadri päis, mis sisaldab informatsioonisaatmise ja vastuvõtmise võimaldamiseks, sellele järgneb andmelaadung-andmed mida tegelikult saadetakse, sellele järgneb sabaosa mis sisaldab kontrollsummat andmelaadungi vigade tuvastamiseks ja kõige lõpus on bitijada mis tähistab vahepausi järgmise kaadrini . Kaadrid on varieeruva pikkusega, andmelaadung võib olla kuni 42-1500B, jumbo frame kuni 9000B. Kaader luuakse ja võetakse vastu võrgukaardi/mooduli pool.

![Tavaline ja 802.1Q kaader](src/ethernet-and-802.1q-frame.svg)

![IEEE 802.3 kaadri formaat](src/ieee-802.3-frame.svg)

```text
Preambula 10101010 10101010 10101010 10101010 10101010 10101010 10101010
SFD 10101011
```

## MAC aadress

**MAC aadress:** võrgukaardi füüsiline aadress, 48 bitine, 16 süsteemis kirjeldatav unikaalne riistvara aadress, mis on iga võrgukaardi riistvara sisse kirjutatud, selle aadressi järgi on võimalik võrgus füüsilisi võrgukaarte eristada.

Esinemisvormid 48-2C-6A-1E-59-3D, 48:2C:6A:1E59:3D, 482C6A1E593D

## Hub ja Switch

Kõige levinum kaadrilüliti on Switch (võrgulüliti, kommutaator) mis opereerib OSI mudeli 2 kihis (andmelülikiht). Hub (jaotur) seadmed on tänapäevaks haruldased, odavad võrgulülitid võivad suurtel koormustel võtta üle hub-i toimimispõhimõtte.

### Hub (jaotur)

**Hub (jaotur)** kaadrit kopeeriv seade, ei loe kaadripäist, kopeerib kõikidesse portidesse välja arvatud porti mille kaudu kaader tuli (n-1).

### L2 Switch (kommutaator)

- Lülitus toimub kaadri päises oleva MAC aadressi järgi
- L2 kommutaator loob tabeli suhtlevate võrgukaartide MAC aadresside ja Switchi portide vastavusega.
- MAC tabelid on limiteeritud suurustega ressurss, iga tabelikirje omab loendurit, mis kirje kustutab kui vastava MAC aadressiga kaadreid pole mingi aeg liikunud

## Lülituse tüübid

- Store and Forward: iga kaader puhverdatakse kommutaatori riistvaras ja kontrollitakse enne edastamist.
- Cut Through: edastamiseks loetakse vaid kaadri alguses olevat MAC aadressi, veatuvastust ei kasutata. Kui sihtport on hetkel hõivatud kasutakse Store and Forwardit
- Fragment Free: kontrollitakse esimest 64B kaadrist, kuna kollisioon on tuvastatav esimese 64B, seega saab vältida kollisoonis pakettide saatmist, tagatakse alati kaadri jõudmine sihtkohta. Täielik veakontroll jäetakse lõppseadmele. Runtless (Runt on kaader väiksem kui 64B)
- Adaptive switching: valitakse automaatselt ülaltoodud kolme seast.

LAN võrgulülitite levinuimaks lülitustüübiks on Store and Forward.

## Tööfaasid

- **Flooding**, kui lüliti ei tea (pole MAC tabelis kirjas) millise pordi küljes on siht MAC aadress siis tehakse üldlevi (broadcast) üle kogu võrgu.
- **Learning**, lüliti loeb kaadri päisest saatja MAC aadressi ja kirjutab selle omale MAC tabelisse vastava füüsilise pordi numbri juurde.
- **Forwarding**, lüliti leiab siht MAC aadressi oma MAC tabelist, vastavalt sellele tehakse kaadri lülitus pordist-porti.
- **Segmenting**, lüliti võime aru saada, et võrgus on jaotur mis kopeerib kaadreid igasse aktiivsesse segmenti ja piirab sellise liikluse levimist mittesoovitud kohtadesse.
- **Ageing**, lüliti MAC tabeli loendur mis hakkab lugema 0 suunas, iga kord kui seostatud pordist liigub kaader välja lähtestatakse loendur.

## Vormitüübid

- **Desktop**, kodu ja väiksemate võrkude kasutuseks, tüüpiliselt ilma haldusvõimalusteta, ei oma ventilaatoreid, enamasti vähevõimekas riistvara, suhteliselt odav.
- **Rack**, Ühilduv 19" rack süsteemidega, nii väikeste kui suuremate võrkude jaoks, odavamad ilma haldusfunktsioonideta, enamasti jahutitega, hind oleneb funktsioonidest.
- **Chassis**, suurte võrkude jaoks, moodulite võimalus, tõrketaluvusega, suure jõudlusega, rikkalike haldus ja seadistusvõimalustega.
- **Din rail**, tööstuslik seadmetüüp, talub suuri temperatuurikõikumisi, vibratsiooni, tolmu jms. mida tööstuslikus keskkonnas ohtralt leidub, Din relsikinnitus

## Seadistatavus

### Unmanaged

- Konfigureerimisvõimalused puuduvad, as-is.
- Ühenda ja kasuta põhimõte
- Desktop või Rack
- Tüüpiliselt kõige odavamad

### Smart/intelligent/Websmart

- Limiteeritud haldusega, enamasti ainult web liides
- Tavaliselt kallim kui unmanaged odavam kui managed
- VLAN tugi

### Managed

- CLI, web, konsoolikaabli või tarkvaraliidese kaudu seadistatavad (telnet, ssh ...) ja hallatavad.
- Mitmesugused lisavõimalused ja funktsioonid näiteks: pordi läbilaske võime seadistus, VLAN (Virtual LAN), STP (Spanning Tree Protocol), Port Mirror, IPsec , SNMP (Simple Network Management Protocol) protokolli tugi, syslog tugi.

### Enterprise Managed

- Kõige rohkem haldusvõimalusi, rikkalikud võimalused kogu võrgu haldamiseks.
- Tootjaspetsiifilise haldustarkvaraga hallatav.

## VLAN, Virtual Local Area Network, 802.1q

Ethernet tehnoloogia, võimaldab luua loogilisi võrgusegmente kaadri (L2) tasandil e. virtuaalvõrke. Kaadrite filtreerimine toimub reeglite alusel. Erinevatesse VLAN võrkudesse paigutatud seadmeid saab omavahel suhtlema panna ainult L3 seadme ruuteri abil.

![VLAN Tagging, IEEE 802.1q](src/vlan-tagging.svg)

### Peamised eelised

- Turvalisus (läbi segmenteerimise)
- Võrgu jõudlus (broadcast domain väiksem)

### VLAN tüübid ja mõisted

- Port based: VLAN seadistatakse füüsilise pordi külge (Port membership) Staatiline.
- MAC based: VLAN seadistatakse MAC aadressi külge (MAC membership) Dünaamiline.
- Tagged=Trunk, VLAN tag peab kaadril olema juba enne kommutaatorisse saabumist.
- Untagged=Access, VLAN tag pannakse kommutaatoris
- Default VLAN, VLAN kus pordid on vaikimisi
- Native VLAN, VLAN milles saavad suhelda ka seadmed mis pole VLAN teadlikud
- Management VLAN, võrk mille kaudu lubatakse kommutaatori seadistamine
- Data VLAN, tavaline VLAN üldiseks andmesideks
- Voice VLAN, IP telefonisideks, kõrgema prioriteediga sest kosteaeg suurem kui 150ms halvendab oluliselt side kvaliteeti.
- Double tag, kaadrile olemasoleva tag-i ette veel ühe tag-i paigutamine, kasutavad enamasti ISP-d.
- 802.1q Encapsulating, kaadrile uue päise ja saba genereerimine, uue kaadri päisesse läheb VLAN tag.

## More material

- [CSMA/CA](csma-ca/readme.md): collision avoidance in Wi-Fi
- [CSMA/CD](csma-cd/readme.md): collision detection in wired Ethernet
- [Slides](ethernet-slides.pdf)
- [Pictures](pictures/readme.md): frames, MAC addresses, VLAN tags, CSMA/CD and CSMA/CA
