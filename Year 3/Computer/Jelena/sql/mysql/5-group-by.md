```sql
SELECT `synniaasta`, COUNT(*) as 'sellel aastal sündinud'
FROM `inimesed`
GROUP BY synniaasta
ORDER BY synniaasta
```

```sql
SELECT
   `synniaasta`, avg(pikkus) as 'inimeste keskmine pikkus'
FROM
    `inimesed`
GROUP BY synniaasta
ORDER BY synniaasta;
```