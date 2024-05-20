# Arvestustöö

* ## Parandame tabel autod, lisades sinna kaks veergu: ostuhind (rahaline väärtus(money)), hetkehind (rahaline väärtus (money))

```sql
ALTER TABLE `autod` 
ADD `purchase_price` 
    DOUBLE(10,2) NOT NULL COMMENT 'ostuhind EEK' 
    AFTER `tootmisaasta`,
ADD `current_price` 
    DOUBLE(10,2) NOT NULL COMMENT 'hetkehind EEK' 
    AFTER `purchase_price`;
```

* ## Lisame autodele ostu ja myygihinnad EEK väärtuses

```sql
UPDATE `autod` 
SET 
    `purchase_price` = 700000.65, 
    `current_price` = 600000.12 
WHERE auto_ID IN (8 ,9);
```

jne

* ## ROUND (arv,täpsus peale koma) - ümardab etteantud täpsuseni peale koma FLOOR (arv,täpsusaste)

```sql
SELECT ROUND (column_name,decimals) FROM table_name
```

### Ümardamine

```sql
SELECT
    round(`purchase_price`) AS 'round_purchase_price',
    round(`current_price`) AS 'round_current_price'
FROM `autod`;
```

### Ümardamine väiksemaks ja suuremaks

```sql
SELECT
    `mark`,
    `tootmisaasta`,
FLOOR(`purchase_price`) AS 'floor_purchase_price',
FLOOR(`current_price`) AS 'floor_current_price',
CEILING(`purchase_price`) AS 'ceiling_purchase_price',
CEILING(`current_price`) AS 'ceiling_current_price'
    
FROM `autod`;
```

### tulp müügihind EURO

```sql
ALTER TABLE `autod` ADD `sell_price` 
    DOUBLE(10,2) NOT NULL COMMENT 'myygihind EURO' 
AFTER `current_price`;

UPDATE `autod` 
SET `sell_price` = (CEILING(`current_price`/ 15.6466)); 
```

## Ajutine tabel

### Tabeli tegemine

```sql
CREATE TABLE `ajutine` (
  `auto_ID` int(11) NOT NULL,
  `mark` varchar(50) DEFAULT NULL,
  `registrinumber` varchar(6) DEFAULT NULL,
  `tootmisaasta` int(11) DEFAULT NULL,
  `purchase_price` double(10,2) NOT NULL COMMENT 'ostuhind EEK',
  `current_price` double(10,2) NOT NULL COMMENT 'hetkehind EEK',
  `sell_price` double(10,2) NOT NULL COMMENT 'myygihind EURO',
  `inimese_ID` int(11) DEFAULT NULL,
  `qty` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
```

### Tabeli andmetega täitmine

```sql
INSERT INTO `ajutine`(
    `auto_ID`,
    `mark`,
    `registrinumber`,
    `tootmisaasta`,
    `purchase_price`,
    `current_price`,
    `sell_price`,
    `inimese_ID`,
    `qty`
)
SELECT
    `auto_ID`,
    `mark`,
    `registrinumber`,
    `tootmisaasta`,
    `purchase_price`,
    `current_price`,
    `sell_price`,
    `inimese_ID`,
    '1' AS `qty`
FROM `autod`;

```

### väljasta auto mark, tootmisaasta, myygihind_EUR, kogus, ja arvutusväli maksumus iga automargi kohta

```sql
SELECT
    `mark`,
    `tootmisaasta`,
    `sell_price`,
    `qty`,
    qty*sell_price as 'car qty value'
FROM `ajutine`
```

### Arvutame, mis on meie autode maksumus kokku (EUR)

```sql
SELECT sum(qty*sell_price) as 'sum' FROM `ajutine`
```

### Arvutame, palju on autode maksumusest kokku KM summaliselt, kui me teame, et myygihind sisaldab käibemaksu

```sql
SELECT (sum(qty*sell_price)*0.22) as sum FROM `ajutine`
```

### Väljasta: maakond ja linn kus elab autoomanik, omaniku perenimi, auto mark, tootmisaasta ja auto myygihind EUR

```sql
SELECT
    l.linn,
    m.maakonna_nimi,
    i.perenimi,
    a.mark,
    a.tootmisaasta,
    a.sell_price
FROM
    `autod` AS a
LEFT JOIN inimesed AS i
    ON a.inimese_ID = i.inimese_ID
LEFT JOIN Linnad AS l 
    ON i.elukoht = l.linna_ID
LEFT JOIN maakonnad AS m
    ON l.maakonna_ID = m.maakonna_id
```

### Väljasta nende autode keskmine maksumus, kelle omanikel pole lapsi

```sql
SELECT AVG(a.`sell_price`) AS 'average price'
FROM `autod` AS a
LEFT JOIN inimesed AS i
ON a.inimese_ID = i.inimese_ID
WHERE i.lapse_id IS NULL;

```

### Arvutame, mis on meie autode maksumus ostuhinnas kokku ja müügihinnas kokku. Arvutame EUR-odes

```sql
SELECT
    (SUM(CEILING(`current_price` / 15.6466))) AS 'pragune hind kokku',
    (SUM(CEILING(`purchase_price` / 15.6466))) AS 'myygi hind kokku'
FROM
    `autod`
```

## Mõtle ise 5 päringu ülesannet ja lahenda need

1. Väljasta autode vanused ja omaniku perenimed.

    ```sql
    SELECT
        (YEAR(NOW()) - `tootmisaasta`) AS age,
        i.perenimi
    FROM `autod` AS a
    LEFT JOIN inimesed AS i
        ON a.inimese_ID = i.inimese_ID
    ```

2. Väljasta auto mark, registrinumber kui tootmisaasta on 2019

    ```sql
    SELECT mark, registrinumber
    FROM autod
    WHERE tootmisaasta = 2019;
    ```

3. Väljastage autode mark ja müügihind juhul, kui müügihind ületab 30000 EURO

    ```sql
    SELECT mark, sell_price
    FROM autod
    WHERE sell_price > 30000.00;
    ```

4. Leidke kõikide autode registreerimisnumbrid, mille omaniku keskmine vanus on suurem kui 30 aastat.

    ```sql
    SELECT registrinumber
    FROM autod
    WHERE ostja_keskmine_vanus > 30;
    ```

5. Leidke kõikide inimeste eesnimed ja perenimed, kes on ostnud autosid ning elavad linnas, mille rahvaarv ületab 10000

    ```sql
    SELECT inimesed.eesnimi, inimesed.perenimi
    FROM inimesed
    INNER JOIN autod ON inimesed.inimese_ID = autod.inimese_ID
    INNER JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
    WHERE Linnad.rahvaarv > 10000;
    ```
