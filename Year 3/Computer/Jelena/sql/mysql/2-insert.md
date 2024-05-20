```sql
INSERT INTO `inimesed`(`eesnimi`, `perenimi`, `synniaasta`, `synnilinn`, `sugu`, `vanus`, `pikkus`) VALUES ('[value-1]','[value-2]','[value-3]','[value-4]','[value-5]','[value-6]','[value-7]')
```

```sql
-- Create the table
CREATE TABLE maakonnad (
    maakonna_id INT PRIMARY KEY,
    maakonna_nimi VARCHAR(50)
);

-- Insert the data
INSERT INTO maakonnad (maakonna_id, maakonna_nimi)
VALUES 
(1, 'Harjumaa'),
(2, 'Tartumaa'),
(3, 'Lääne-Virumaa'),
(4, 'Saaremaa'),
(5, 'Pärnumaa'),
(6, 'I-Virumaa'),
(7, 'Valgamaa'),
(8, 'Raplamaa'),
(9, 'Jõgevamaa');

```

```sql
INSERT INTO `Linnad`(
    `linn`,
    `rahvaarv`,
    `maakonna_ID`
)
VALUES(
    'Rakvere',
    15000,
    3
)
```