SELECT
    CONCAT(inimesed.`eesnimi`,' ',inimesed.`perenimi`) AS nimi,
    inimesed.`sugu`,
    inimesed.`vanus`,
    inimesed.`synniaasta`,
    inimesed.`synnilinn`,
    CONCAT(lapsed.`eesnimi`,' ',lapsed.perenimi) AS 'lapse_nimi',
    Linnad.`linn`
FROM `inimesed`
LEFT JOIN lapsed ON inimesed.lapse_id = lapsed.id
LEFT JOIN Linnad ON inimesed.elukoht = Linnad.linna_ID;
