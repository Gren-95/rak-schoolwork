
# 1. Näita kõik lahtrid tabelis 'inimesed' 
```sql
SELECT `eesnimi`, `perenimi`, `synniaasta`, `synnilinn`, `sugu`, `vanus`, `pikkus` FROM `inimesed` WHERE 1
```

## 2. Näita kõik lahtrid tabelist inimesed, mille synnilinn on 'Tallinn'
```sql
SELECT * FROM `inimesed` WHERE synnilinn = 'Tallinn';
```

## 3. Näita kõik lahtrid tabelis inimesed, mille synniaasta on 2001 ja 2012 ja sugu on 'N'
```sql
SELECT * FROM `inimesed` WHERE synniaasta IN (2001, 2012) AND sugu = 'N';

```

## 4. Näita kõik lahtrid tabelis inimesed, mille sugu on 'N' ja järhestatud perenime järgi
```sql
SELECT * FROM `inimesed` WHERE SUGU = 'n'
ORDER BY perenimi asc
```

## 5. Näita kõik lahtrid tabelis inimesed, mille on 'N' ja lisa lahter inimese vanus 
```sql
SELECT eesnimi, perenimi, synnilinn, vanus, YEAR(CURRENT_DATE()) - synniaasta AS 'Inimese vanus'
FROM `inimesed` 
WHERE sugu = 'n'
ORDER BY perenimi ASC;

```

## 6. Näita kõik lahtrid tabelis inimesed, mille sugu on 'N' ja synnilinn on 'Tallinnn' järjesta perenime järgi tagurpidi
```sql
SELECT * FROM `inimesed` WHERE sugu = 'N' and synnilinn = 'Tallinn'
ORDER BY perenimi DESC
```

## 7. Näita kõik lahtrid tabelis inimesed, mille pikkus on lühem kui 175
```sql
SELECT * FROM `inimesed` WHERE pikkus < 175;
```

## 8. 
```sql
SELECT
    `eesnimi`,
    `perenimi`,
    `synniaasta`,
    `synnilinn`,
    `sugu`
FROM
    `inimesed`
WHERE
    synnilinn in ('Tallinn', 'Tartu') AND sugu = 'N'
```

```sql
SELECT
    `eesnimi`,
    `perenimi`,
    `pikkus`
FROM
    `inimesed`
WHERE
    `pikkus` > 160 
```

```sql
SELECT
    `eesnimi`,
    `perenimi`,
    YEAR(CURRENT_DATE()) - synniaasta AS 'Inimese vanus'
FROM
    `inimesed`
WHERE
    YEAR(CURRENT_DATE()) - synniaasta BETWEEN 11 AND 24;
```

```sql
SELECT
    `eesnimi`,
    `perenimi`,
    `synniaasta`,
    YEAR(CURRENT_DATE()) - synniaasta AS 'Inimese vanus'
FROM
    `inimesed`
WHERE
    NOT synniaasta=1999
    ORDER BY synniaasta;
```

```sql
SELECT
    eesnimi,
    perenimi,
    synniaasta,
    YEAR(CURRENT_DATE()) - synniaasta AS 'Inimese vanus'
FROM
    inimesed
WHERE
    synniaasta != 1999
ORDER BY eesnimi
LIMIT 4;

```

```sql
SELECT AVG(YEAR(CURDATE()) - synniaasta) AS 'Tallinnas sündinud naiste keskmine vanus'
FROM inimesed
WHERE sugu = 'N' AND synnilinn = 'Tallinn';

```

```sql
SELECT AVG(YEAR(CURRENT_DATE()) - synniaasta) AS average_age
FROM inimesed
WHERE sugu = 'N';

```