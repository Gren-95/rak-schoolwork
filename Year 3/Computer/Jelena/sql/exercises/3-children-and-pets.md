# Käsurealt tabelite lisamine, sidumine, andmete lisamine, parandamine, pärimine mitmest tabelist

## IT21 22 - 23.02.2024

### Loome tabel nimega lapsed, kus on järgmised veerud

* ~~lapse_ID (PK), eesnimi, perenimi, synniaasta, pikkus; (Jälgi, et PK oleks õigesti määratud, ehk automaatne nummerdamine, mitte et sisestad PK käsitsi)~~

* ~~Ühendame tabelid inimesed ja lapsed (et saaks näidata, kes on kelle lapsevanem) – selleks:~~

  * ~~Otsusta kummasse tabelisse tuleb välisvõti. Kui kahtled, kontrolli andmete lisamisega kas või paberi peal.~~

  * ~~Kui on otsustatud, millisesse tabelisse tuleb välisvõtme veerg, paranda see tabel, lisades sinna vajaliku veergu (käsurealt)~~

  * ~~Loo seos inimesed ja lapsed tabelite vahel (käsurealt)~~
  
  * ~~Sisesta tabelisse lapsed laste andmed (vähemalt 10 last) selliselt, et mõnel inimesel on lapsi (isegi 2), mõnel pole üldse.~~

### Lisame tabel lemmikloomad, kus on järgmised veerud

* ~~looma_ID (PK) (automaatne numeratsioon, alustab nr. –ist – 1, samm – 1), loomanimi, loomatõug (saab sisestada nt kass, koer, jänes, jne.), loomakaal, synniaasta; Veergude andmetüüp määra ise.~~

* ~~Ühendame tabelid lemmikloomad ja lapsed (et saaks määrata loomaomaniku) – selleks:~~

  * ~~Otsusta, kummasse tabelisse tuleb välisvõti. Kui kahtled, kontrolli andmete lisamisega kas või paberi peal.~~

  * ~~Kui on otsustatud, millisesse tabelisse tuleb välisvõtme veerg, paranda see tabel, lisades sinna vajaliku veergu~~

  * ~~Loo seos lapsed ja lemmikloomad tabelite vahel~~

  * ~~Lisa tabelisse loomi (vähemalt 6 - 8 looma ja selliselt, et mõnel lapsel on, mõnel ei ole loomi~~)

### Nüüd meil on olemas andmebaas, kus on inimesed, kellel on lapsed ja autod, nende lastel on lemmikloomad ja nad elavad kõik linnades ja linnad asuvad maakondades

### ~~Kontrolli, et kõikides tabelites oleksid andmed~~

### Koosta järgmised päringud

1. Loenda kokku linnade lõikes, mitu lemmiklooma on naiste lastel. (Linnade lõikes, kus elavad naised).

    ```sql
    SELECT
        Linnad.linn AS Linn,
        COUNT(*) AS looma_kogus
    FROM
        Linnad
    JOIN inimesed ON Linnad.linna_ID = inimesed.elukoht
    JOIN lapsed ON inimesed.lapse_id = lapsed.id
    JOIN lemmikloomad ON lapsed.lemmikloom_id = lemmikloomad.id
    WHERE
        inimesed.sugu = 'N'
    GROUP BY
        Linnad.linn;
    ```

2. Väljasta: inimese ees ja perenimi. linn, kus ta elab, tema lapse nimi, temale kuuluva auto mark ja auto tootmisaasta, tema lapsele kuuluva looma nimi ja looma tõug.

    ```sql
    SELECT
        i.eesnimi AS Inimese_Eesnimi,
        i.perenimi AS Inimese_Perenimi,
        linn.linn AS Elukoht,
        laps.eesnimi AS Lapse_Nimi,
        auto.mark AS Auto_Mark,
        auto.tootmisaasta AS Auto_Tootmisaasta,
        lemmikloomad.loomanimi AS Looma_Nimi,
        lemmikloomad.loomatõug AS Looma_Tõug
    FROM
        inimesed AS i
    JOIN Linnad AS linn
    ON
        i.elukoht = linn.linna_ID
    JOIN lapsed AS laps
    ON
        i.inimese_ID = laps.id
    JOIN autod AS auto
    ON
        i.inimese_ID = auto.inimese_ID
    LEFT JOIN lemmikloomad ON laps.lemmikloom_id = lemmikloomad.id;
    ```

3. Loenda autod maakondade lõikes.

    ```sql
    SELECT
        maakonnad.maakonna_nimi AS Maakond,
        COUNT(autod.auto_ID) AS auto_kogus
    FROM
        autod
    JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
    JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
    JOIN maakonnad ON Linnad.maakonna_ID = maakonnad.maakonna_id
    GROUP BY
        maakonnad.maakonna_nimi; 
    ```

4. Väljasta ainult nende laste nimed, vanus ja pikkus, kelle vanematel on „Audi“ (kui Sinu AB ei ole ühtegi audit, sisesta päringusse muu automark).

    ```sql
    SELECT
        lapsed.eesnimi AS Lapse_Nimi,
        inimesed.vanus AS Vanus,
        lapsed.pikkus AS Pikkus
    FROM
        autod
    JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
    JOIN lapsed ON inimesed.lapse_id = lapsed.id
    WHERE
        autod.mark = 'Toyota';
    ```

5. Väljasta ainult nende laste nimed, vanus ja pikkus, kelle vanematel olev auto on alla 10 a vana.

    ```sql
    SELECT
        lapsed.eesnimi AS Lapse_Nimi,
        inimesed.vanus AS Vanus,
        lapsed.pikkus AS Pikkus
    FROM
        autod
    JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
    JOIN lapsed ON inimesed.lapse_id = lapsed.id
    WHERE
        autod.tootmisaasta > YEAR(CURRENT_DATE()) - 10;
    ```

6. Väljasta kasside arv maakondade lõikes.

    ```sql
    SELECT
        maakonnad.maakonna_nimi AS Maakond,
        COUNT(lemmikloomad.id) AS Kasside_Arv
    FROM
        lemmikloomad
    JOIN lapsed ON lemmikloomad.id = lapsed.lemmikloom_id
    JOIN inimesed ON lapsed.id = inimesed.lapse_id
    JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
    JOIN maakonnad ON Linnad.maakonna_ID = maakonnad.maakonna_id
    WHERE
        lemmikloomad.loomatõug = 'Kass'
    GROUP BY
        maakonnad.maakonna_nimi;
    ```

7. Väljasta sellise inimese ees ja perenimi, linn kus ta elab ja temale kuuluva auto mark, kellel on kõige noorem laps.

    ```sql
    SELECT inimesed.eesnimi AS Eesnimi,
           inimesed.perenimi AS Perenimi,
           Linnad.linn AS Elukoht,
           autod.mark AS Auto_Mark
    FROM inimesed
    JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
    JOIN autod ON inimesed.inimese_ID = autod.inimese_ID
    WHERE inimesed.inimese_ID = (
        SELECT lapse_id
        FROM lapsed
        ORDER BY synniaasta DESC
        LIMIT 1
    );

    ```

8. Mõtle ise välja 3 ülesannet, pane need kirja ja koosta ise päringud.

    * Näita kõigi maakondade keskmist elanike arvu

        ```sql
            SELECT maakonnad.maakonna_nimi AS Maakond,
                   AVG(Linnad.rahvaarv) AS Keskmise_Elanike_ArV
            FROM maakonnad
            JOIN Linnad ON maakonnad.maakonna_ID = Linnad.maakonna_ID
            GROUP BY maakonnad.maakonna_nimi;
        ```

    * Näita kõige populaarsemate autode keskmist ostja vanust

        ```sql
            SELECT autod.mark AS Auto_Mark,
                   AVG(inimesed.vanus) AS Keskmise_Ostja_Vanus
            FROM autod
            JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
            GROUP BY autod.mark
            ORDER BY AVG(inimesed.vanus) DESC;
        ```

    * Näita igas linnas elavate naiste keskmist pikkust

        ```sql
            SELECT Linnad.linn AS Linn,
                   AVG(inimesed.pikkus) AS Keskmise_Pikkus
            FROM inimesed
            JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
            WHERE inimesed.sugu = 'N'
            GROUP BY Linnad.linn;
        ```
