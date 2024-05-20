# Autod ja omanikud

Need käsud on mõeldud töötama mysql-is

## 1. Väljasta naistele kuuluvate autode andmed ja naiste nimed

```sql
SELECT inimesed.eesnimi, inimesed.perenimi, autod.mark, autod.registrinumber
FROM inimesed
JOIN autod ON inimesed.inimese_ID = autod.inimese_ID
WHERE inimesed.sugu = 'N';
```

## 2. Väljasta kõige vanema inimese ees, perenimi ja auto andmed

```sql
SELECT inimesed.eesnimi, inimesed.perenimi, autod.mark, autod.registrinumber
FROM inimesed
JOIN autod ON inimesed.inimese_ID = autod.inimese_ID
ORDER BY inimesed.vanus DESC
LIMIT 1;
```

## 3. Väljasta meestele kuuluvate autode keskmine vanus

```sql
SELECT AVG(inimesed.vanus) AS keskmine_vanus
FROM inimesed
JOIN autod ON inimesed.inimese_ID = autod.inimese_ID
WHERE inimesed.sugu = 'M';
```

## 4. Loenda autod maakondade lõikes

```sql
SELECT maakonnad.maakonna_nimi, COUNT(autod.auto_ID) AS autode_arv
FROM autod
JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
JOIN maakonnad ON Linnad.maakonna_ID = maakonnad.maakonna_id
GROUP BY maakonnad.maakonna_nimi;
```

## 5. Väljasta regnumber, mark, omaniku elukoha linn ja maakond kõige uuemal autol

```sql
SELECT autod.registrinumber, autod.mark, Linnad.linn, maakonnad.maakonna_nimi
FROM autod
JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
JOIN Linnad ON inimesed.synnilinn = Linnad.linn
JOIN maakonnad ON Linnad.maakonna_ID = maakonnad.maakonna_id
ORDER BY autod.tootmisaasta DESC
LIMIT 1;
```

## 6. Loenda autod linnade lõikes

```sql
SELECT Linnad.linn, COUNT(autod.auto_ID) AS autode_arv
FROM autod
JOIN inimesed ON autod.inimese_ID = inimesed.inimese_ID
JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID
GROUP BY Linnad.linn;
```
