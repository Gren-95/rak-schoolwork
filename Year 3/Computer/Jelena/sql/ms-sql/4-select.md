```sql
USE [IT21]
GO

SELECT [maakonna_ID]
      ,[maakond]
  FROM [dbo].[maakonnad]

GO
```

```sql

select maakond as 'Maakond'
from maakond
```

```sql
select *

from inimesed
order by synniaasta asc, pikkus desc
```

```sql
SELECT eesnimi, perenimi, synnilinn, vanus, YEAR(GETDATE()) - synniaasta AS 'Inimese vanus'
FROM inimesed
WHERE SUGU = 'n'
ORDER BY perenimi ASC;


```

```sql
SELECT
    `eesnimi`,
    `perenimi`,
    `vanus`
FROM
    `inimesed`
ORDER BY
    `vanus` ASC
LIMIT 3;

```

```sql
```


```sql
```


```sql
```


```sql
```


```sql
```


```sql
```


```sql
```


```sql
```
