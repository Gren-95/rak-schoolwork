```sql
USE [IT21]
GO

INSERT INTO [dbo].[maakonnad]
           ([maakond])
     VALUES
           ('Harjumaa'),
           ('Tartumaa'),
           ('Lääne-Virumaa'),
           ('Saaremaa'),
           ('Pärnumaa')
GO
```

```sql
USE [IT21]
GO

INSERT INTO [dbo].[inimesed]
           ([eesnimi]
           ,[perenimi]
           ,[synniaasta]
           ,[synnilinn]
           ,[sugu])
     VALUES
('Erik','Kask','1998','Tartu','Y'),
('Liisa','Lepp','2001','Pärnu','N'),
('Andres','Karu','1999','Narva','Y'),
('Kadri','Kukk','2002','Tallinn','N'),
('Jaan','Tamm','1997','Viljandi','Y'),
('Kairi','Põder','2003','Tartu','N'),
('Mihkel','Pärn','1995','Tallinn','Y'),
('Laura','Lille','2004','Pärnu','N'),
('Markus','Kuusk','1996','Tartu','Y')
GO
```

```sql
USE [IT21]
GO

UPDATE [dbo].[inimesed]
   SET [pikkus] = 180 
 WHERE inimese_ID in (2,5)
GO



```