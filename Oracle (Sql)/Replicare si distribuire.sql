
-- DEMO: LIMITARI REPLICARE / DISTRIBUIRE (XE)


-- 1. Verificare editie (Oracle Database 21c Express Edition) si mod logare
SELECT banner
FROM v$version;

SELECT name, log_mode, open_mode
FROM v$database;

-- 2. Verificare optiuni de cluster / replicare / partitionare in instanta curenta
SELECT parameter, value
FROM v$option
WHERE parameter IN (
    'Partitioning',
    'Real Application Clusters',
    'Active Data Guard',
    'Oracle Database Vault'
);

-- 3. Plan de executie pe o interogare din music_store (ex. Q0 / JOIN-uri)
EXPLAIN PLAN FOR
SELECT p.ID_Produs, p.Nume_Produs, p.Pret
FROM Produse p
WHERE p.ID_Categorie = 1
ORDER BY p.Pret;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);