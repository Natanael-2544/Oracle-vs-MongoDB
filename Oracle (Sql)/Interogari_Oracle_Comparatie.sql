SET TIMING ON;
SET AUTOTRACE ON EXPLAIN STATISTICS;

--------------------
--0. Interogare simpla (pentru compararea latentei)
--------------------
SELECT id_produs, nume_produs, pret, stoc
FROM produse
WHERE id_categorie = 1
ORDER BY pret DESC;
-- latenta: 39 ms

----------------
--1. Să se afișeze clienții care au o medie a ratingurilor acordate mai mare decât media tuturor ratingurilor.
----------------
SELECT cl.id_client, cl.nume, cl.prenume,
       AVG(r.rating) AS rating_mediu
FROM clienti cl
    JOIN recenzii r ON r.id_client = cl.id_client
GROUP BY cl.id_client, cl.nume, cl.prenume
HAVING AVG(r.rating) > (
    SELECT AVG(rating)
    FROM recenzii
);
-- latenta: 50 ms

-------------------------
--2. Pentru fiecare client să se afișeze numărul comenzilor plasate în anii 2024, 2025 și 2026.
-------------------------
select cl.id_client, cl.nume, cl.prenume, count(co.id_comanda) nr_comenzi
from clienti cl
    left join comenzi co on cl.id_client=co.id_client
where extract(year from co.data_comanda)=2026
group by cl.id_client, cl.nume, cl.prenume;

SELECT cl.id_client,
       cl.nume,
       cl.prenume,

       COUNT(DISTINCT CASE
            WHEN EXTRACT(YEAR FROM co.data_comanda) = 2024
            THEN co.id_comanda
       END) AS nr_com_2024,

       COUNT(DISTINCT CASE
            WHEN EXTRACT(YEAR FROM co.data_comanda) = 2025
            THEN co.id_comanda
       END) AS nr_com_2025,

       COUNT(DISTINCT CASE
            WHEN EXTRACT(YEAR FROM co.data_comanda) = 2026
            THEN co.id_comanda
       END) AS nr_com_2026

FROM clienti cl
LEFT JOIN comenzi co
       ON co.id_client = cl.id_client
GROUP BY cl.id_client, cl.nume, cl.prenume;
-- latenta: 68 ms

--------------------
--3. Sa se afiseze clientul care face cea mai scumpa comanda.
--------------------
with total_comenzi as (
    select co.id_comanda, co.id_client, sum(dc1.cantitate*dc1.pret_unitar) as suma
from comenzi co
    join detalii_comanda dc1 on dc1.id_comanda=co.id_comanda 
group by co.id_comanda, co.id_client
)
select cl.nume, cl.id_client, tc.id_comanda, tc.suma
from clienti cl
    join total_comenzi tc on tc.id_client=cl.id_client
where tc.suma=(select max(suma)
                from total_comenzi);
-- latenta: 53 ms

--------------------
--4. Sa se afiseze primele 3 produse, in ordinea descrescatoare a prețului, din fiecare categorie.
--------------------
SELECT id_categorie, nume_categorie, nume_produs, pret, pozitie
FROM (
    SELECT c.id_categorie, c.nume_categorie, p.nume_produs, p.pret,
           ROW_NUMBER() OVER (
               PARTITION BY c.id_categorie
               ORDER BY p.pret DESC
           ) AS pozitie
    FROM categorii c
    JOIN produse p
        ON p.id_categorie = c.id_categorie
)
WHERE pozitie <= 3
ORDER BY id_categorie, pozitie;
-- latenta: 36 ms


SET SERVEROUTPUT ON;

DECLARE
    v_rulari PLS_INTEGER := 20;
    v_dummy  NUMBER;

    PROCEDURE ruleaza_test(p_nume IN VARCHAR2, p_sql IN VARCHAR2) IS
        v_ok      PLS_INTEGER := 0;
        v_t_tot   NUMBER;
        v_t0      NUMBER;
        v_dt      NUMBER;
        v_sum     NUMBER := 0;
        v_max     NUMBER := 0;
        v_sec     NUMBER;
        v_mediu   NUMBER;
        v_tp      NUMBER;
        v_disp    NUMBER;
    BEGIN
        v_t_tot := DBMS_UTILITY.GET_TIME;

        FOR i IN 1 .. v_rulari LOOP
            v_t0 := DBMS_UTILITY.GET_TIME;
            BEGIN
                EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM (' || p_sql || ')' INTO v_dummy;
                v_dt := (DBMS_UTILITY.GET_TIME - v_t0) * 10;
                v_sum := v_sum + v_dt;
                IF v_dt > v_max THEN
                    v_max := v_dt;
                END IF;
                v_ok := v_ok + 1;
            EXCEPTION
                WHEN OTHERS THEN
                    NULL;
            END;
        END LOOP;

        v_sec := GREATEST((DBMS_UTILITY.GET_TIME - v_t_tot) / 100, 0.01);
        v_mediu := ROUND(v_sum / GREATEST(v_ok, 1), 2);
        v_tp := ROUND(v_ok / v_sec, 2);
        v_disp := ROUND((v_ok / v_rulari) * 100, 0);

        DBMS_OUTPUT.PUT_LINE(
            p_nume || ' (' || v_rulari || ' rulari) -> mediu: ' || v_mediu ||
            ' ms | max: ' || v_max || ' ms | throughput: ' || v_tp ||
            ' req/s | disp: ' || v_disp || '%'
        );
    END;
BEGIN
    -- Q0. Interogare simpla
    ruleaza_test('Q0 - Simpla', '
        SELECT id_produs, nume_produs, pret, stoc
        FROM produse
        WHERE id_categorie = 1
        ORDER BY pret DESC
    ');

    -- Q1. Clienti cu rating peste medie
    ruleaza_test('Q1 - Clienti cu rating peste medie', '
        SELECT cl.id_client, cl.nume, cl.prenume, AVG(r.rating) AS rating_mediu
        FROM clienti cl
        JOIN recenzii r ON r.id_client = cl.id_client
        GROUP BY cl.id_client, cl.nume, cl.prenume
        HAVING AVG(r.rating) > (SELECT AVG(rating) FROM recenzii)
    ');

    -- Q2. Numar comenzi pe ani (2024-2026)
    ruleaza_test('Q2 - Numar comenzi pe ani (2024-2026)', '
        SELECT cl.id_client, cl.nume, cl.prenume,
               COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM co.data_comanda) = 2024 THEN co.id_comanda END) AS nr_com_2024,
               COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM co.data_comanda) = 2025 THEN co.id_comanda END) AS nr_com_2025,
               COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM co.data_comanda) = 2026 THEN co.id_comanda END) AS nr_com_2026
        FROM clienti cl
        LEFT JOIN comenzi co ON co.id_client = cl.id_client
        GROUP BY cl.id_client, cl.nume, cl.prenume
    ');

    -- Q3. Clientul cu cea mai scumpa comanda
    ruleaza_test('Q3 - Clientul cu cea mai scumpa comanda', '
        WITH total_comenzi AS (
            SELECT co.id_comanda, co.id_client, SUM(dc1.cantitate * dc1.pret_unitar) AS suma
            FROM comenzi co
            JOIN detalii_comanda dc1 ON dc1.id_comanda = co.id_comanda
            GROUP BY co.id_comanda, co.id_client
        )
        SELECT cl.nume, cl.id_client, tc.id_comanda, tc.suma
        FROM clienti cl
        JOIN total_comenzi tc ON tc.id_client = cl.id_client
        WHERE tc.suma = (SELECT MAX(suma) FROM total_comenzi)
    ');

    -- Q4. Top 3 produse pe categorie dupa pret
    ruleaza_test('Q4 - Top 3 produse pe categorie dupa pret', '
        SELECT id_categorie, nume_categorie, nume_produs, pret, pozitie
        FROM (
            SELECT c.id_categorie, c.nume_categorie, p.nume_produs, p.pret,
                   ROW_NUMBER() OVER (PARTITION BY c.id_categorie ORDER BY p.pret DESC) AS pozitie
            FROM categorii c
            JOIN produse p ON p.id_categorie = c.id_categorie
        )
        WHERE pozitie <= 3
    ');
END;
/




SELECT banner FROM v$version;