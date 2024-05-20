Ü: loo üks tabel nimega autod

```sql
CREATE TABLE autod(
    auto_ID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    mark VARCHAR(50),
    registrinumber VARCHAR(6),
    tootmisaasta INT
)
```

Ü: Lisa andmed tabelisse

```sql
INSERT INTO `autod` (
    `mark`,
    `registrinumber`,
    `tootmisaasta`
)
VALUES
    ('Chevrolet','4F8DGH',2017),
    ('Volkswagen','2E5WYR',2019),
    ('BMW','6T3HZL',2022),
    ('Mercedes-Benz','8N7JKM',2016);
```

1.  Väljasta autode mark, registrinumber, tootmisaasta. Järjesta tootmisaasta järgi kahanevasse järjekorda

```sql
SELECT `mark`, `registrinumber`, `tootmisaasta` FROM `autod` ORDER BY `tootmisaasta` DESC;
```

2.  Väljasta kõik erinevad margid, ilma korduseta

```sql
SELECT DISTINCT `mark`
FROM `autod`
```

3.  Väljasta enne 2018. aastat toodetud autode registrinumbrid

```sql
SELECT `registrinumber`
FROM `autod`
WHERE `tootmisaasta` < 2018;
```

4.  Väljasta enne 2019. aastat toodetud autode registrinumbrid tähestikulises järjekorras

```sql
SELECT `registrinumber`
FROM `autod`
WHERE `tootmisaasta` < 2019
ORDER BY `registrinumber` ASC;
```

5.  Väljasta kõige vanema auto tootmisaasta ja registrinumber

```sql
SELECT 
    MIN(`tootmisaasta`) AS vanim_tootmisaasta,
    `registrinumber` AS vanim_tootmisaasta_number
FROM `autod`;

```

6.  Mitu autot on tabelis (päringu tulemuseks on arv)

```sql
SELECT COUNT(auto_ID)
FROM `autod`
WHERE 1
```

7.  Mis on autode keskmine vanus (päringu tulemuseks on arv)

```sql
SELECT AVG(YEAR(CURRENT_DATE()) - `tootmisaasta`)
FROM `autod`
WHERE 1;
```

8.  Mitu erinevat marki on tabelis (päringu tulemuseks on arv)

```sql
SELECT COUNT(DISTINCT `mark`)
FROM `autod`;
```

9.  Väljasta mark ja tootmisaasta kõige uuemal ja kõige vanemal autol

```sql
SELECT
`mark`,`tootmisaasta`
FROM
    `autod` newest_car
where 
`tootmisaasta` in ((SELECT MAX(`tootmisaasta`)FROM `autod`),
(SELECT MIN(`tootmisaasta`)FROM `autod`))
```

10. Mõtle ise 5 (viis) päringu ülesannet, pane kirja nii ülesande tekst kui ka päring ise

10.1 Ü: Lisa auto ostja keskmise vanuse tulp

```sql
ALTER TABLE autod add ostja_keskmine_vanus int null
```

10.2 Ü: Lisa sinna andmed

```sql
UPDATE `autod`
SET `ostja_keskmine_vanus` = 35
WHERE auto_ID in (2,5)
```

10.3 Ü: Väljasta keskmine ostja vanus 2019 aasta autodele

```sql
SELECT AVG(ostja_keskmine_vanus)
FROM `autod`
WHERE `tootmisaasta`=2019;
```

10.4 Ü: Väljasta keskmine auto ostja vanus

```sql
SELECT AVG(ostja_keskmine_vanus)
FROM `autod`
```

10.5 Ü: Väljasta kõige sagedasem auto mark

```sql
SELECT `mark`, COUNT(*) 
FROM `autod`
GROUP BY `mark`
ORDER BY COUNT(*) DESC
LIMIT 1;

```