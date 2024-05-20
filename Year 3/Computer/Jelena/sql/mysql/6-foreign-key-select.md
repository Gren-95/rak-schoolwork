```sql
SELECT
    Linnad.linn, Linnad.rahvaarv, maakonnad.maakonna_nimi
FROM
    Linnad
JOIN
    maakonnad ON Linnad.maakonna_ID = maakonnad.maakonna_id;

```