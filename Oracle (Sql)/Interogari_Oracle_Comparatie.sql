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