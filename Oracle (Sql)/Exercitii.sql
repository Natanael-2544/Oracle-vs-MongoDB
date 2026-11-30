-----------------------
--1. Pt fiecare client, sa se afiseze  nr de comenzi. Pt cei care nu au facut comenzi sa se afiseze textul 'fara comenzi'.
-----------------------
select distinct cl.id_client, cl.nume, decode(count(co.id_comanda),
                                                0,'fara comenzi',
                                                count(co.id_comanda)) as nr_comenzi
from clienti cl
left join comenzi co on cl.id_client=co.ID_CLIENT
group by cl.nume, cl.id_client;

select * from clienti;

--sau
SELECT cl.id_client, cl.nume,
       CASE 
            WHEN COUNT(co.id_comanda) = 0 THEN 'fara comenzi'
            ELSE to_char(COUNT(co.id_comanda))
       END AS nr_comenzi
FROM clienti cl
LEFT JOIN comenzi co ON cl.id_client = co.id_client
GROUP BY cl.id_client, cl.nume;

-------------------------
--2. sa se adauge coloana pret ca atribut al relatiei many-to-many detalii_comanda 
--------------------------

select * from detalii_comanda;

alter table detalii_comanda
add (Pret int --sau number(8,2) 
    CONSTRAINT Chk_pret check (Pret>=0));

-------------------------
--3. Actualizați, utilizând o subcerere sincronizată, prețul unitar din Detalii_Comanda astfel încât 
--să coincidă cu prețul înregistrat oficial pentru produsul respectiv în tabela Produse.
--------------------------

update detalii_comanda dc
set dc.pret_unitar=(select p.pret
                from produse p
                where id_produs=dc.id_produs);

--daca voiam o subcerere nesincronizata
UPDATE detalii_comanda dc
SET dc.pret_unitar = 50
WHERE dc.id_produs IN (
    SELECT p.id_produs 
    FROM produse p 
    JOIN categorii c ON p.id_categorie = c.id_categorie
    WHERE c.nume_categorie = 'Piane' -- Subcerere nesincronizată (rulează o singură dată, independent)
);

---------------------
--4. Pentru fiecare client sa se afiseze numarul  de comenzi  si numarul de recenzii date
---------------------
select cl.id_client, cl.nume, decode(count(distinct co.id_comanda),0,'fara comenzi',count(distinct co.id_comanda)) as nr_comenzi,
                count(distinct r.id_recenzie) as nr_recenzii
from clienti cl
left join comenzi co on cl.id_client=co.ID_CLIENT
left join recenzii r on r.id_client=cl.id_client
group by cl.id_client, cl.nume;

---------------------
--5. Adaugati in angajati o coloana salariu. Actualizati aceasta coloana cu o subcerere sincronizata.
--Salariul va fi stabilit in functie de tip_angajat din angajati

alter table angajati
add (Salariu number(8,2)
    constraint chk_salariu check (Salariu>0));
    
update angajati a
set a.salariu=(select CASE
                     when subtip.TIP_ANGAJAT='Consultant' then 4000
                     when subtip.TIP_ANGAJAT='Sofer' then 4200
                     when subtip.TIP_ANGAJAT='Tehnician' then 4500 --sau else 4500
                    end as salarii
                from angajati subtip
                where a.id_angajat=subtip.id_angajat);

--------------------------
--6. Sa se afiseze produsele cu cel mai mare numar de achizitii.
--------------------------

select p.nume_produs, count(dc.id_produs)
from produse p
left join detalii_comanda dc on p.id_produs=dc.ID_PRODUS
group by p.nume_produs
having count(dc.id_produs)=(select max(count(*))
                            from detalii_comanda
                            group by id_produs);

--produsul cu cele mai multe recenzii
select p.nume_produs, count(r.id_produs)
from produse p
left join recenzii r on p.id_produs=r.ID_PRODUS
group by p.nume_produs
having count(r.id_produs)=(select max(count(*))
                            from recenzii
                            group by id_produs);

---------------------------
--7. Creați o vizualizare (VIEW) cu informații complete despre produse și categoriile lor. 
--Este această vizualizare în FN2 (Forma Normală 2) sau FN3 (Forma Normală 3)? Justificați.
---------------------------

create or replace view produse_categorii AS
select p.id_produs, p.nume_produs, p.id_categorie, c.nume_categorie, p.pret, p.stoc, p.id_furnizor
from produse p
    join categorii c on p.id_categorie=c.id_categorie

/*FN1 – DA: Este în FN1 pentru că toate celulele conțin valori atomice 
(nu ai liste de prețuri sau vectori de nume în aceeași căsuță).
FN2 – DA: Este în FN2 pentru că toate atributele non-cheie (pret, stoc, nume_produs etc.) depind de cheia id_produs.
FN3 - NU: Vizualizarea pică testul FN3 din cauza dependenței tranzitive id_produs -> id_categorie -> nume_categorie 
         Deși nume_categorie depinde indirect de id_produs, el depinde direct de id_categorie. 
Pentru că un atribut non-cheie (id_categorie) determină un alt atribut non-cheie (nume_categorie), structura vizualizării încalcă FN3.
*/

----------------------------
--8. Să se creeze o vizualizare (VIEW) care să conțină informații despre soluționarea recenziilor trimise de clienți. 
--Este această vizualizare o relație în FN2? Justificați.
----------------------------

create or replace view recenzii_clienti AS
select cl.id_client, cl.nume||' '|| cl.prenume as nume, p.id_produs, p.nume_produs,
        r.id_recenzie, r.rating, r.comentariu, r.data_recenzie
from clienti CL
    join recenzii r on r.id_client=cl.id_client
    join produse p on p.id_produs=r.id_produs;
                           
/*
Cheia primară (implicită) a vizualizării este o cheie simplă: id_recenzie 
(deoarece ID-ul recenziei este unic și nu se repetă în acest tabel virtual).
Validare FN2 (DA): Deoarece cheia este simplă (formată dintr-o singură coloană), este imposibil să existe dependențe parțiale. 
Toate atributele din VIEW depind în mod complet de id_recenzie. Prin urmare, relația rămâne în FN2, 
indiferent de câte coloane noi se mai adauga.

Vizualizarea pică testul FN3 deoarece conține dependențe tranzitive (atribute non-cheie care determină alte atribute non-cheie):
Pe partea de client: id_recenzie ->id_client si id_client->nume_client (tranzitivitate) 
Pe partea de produs: id_recenzie ->id_produs si id_produs->nume_produs (tranzitivitate)

Obs: Daca luam cheia (id_recenzie, id_client), atunci nu eram in FN2 pentru ca unele tribute depindeau doar de o pate a cheii.
*/

-------------------------
--9. Creati o vizualizare cu detalii_comanda in care pretul sa fie calculat in functie de pretul din detalii produs, 
--insumand pretul tuturor produselor comandate.
------------------------- 
alter table detalii_comanda
add (Pret_total number(8,2) 
    constraint chk_pre_total check (Pret_total>0));

create or replace view pret_detalii_comanda as
select id_comanda, sum(cantitate*pret_unitar) as pret_total
from detalii_comanda
group by id_comanda
--Obs: SI varianta de mai sus calculeaza pretul total corect, doar ca cea de jos arata si detaliile comenzii mai explicit
SELECT dc.id_comanda,
       dc.id_produs,
       dc.cantitate,
       p.pret AS pret_produs,
       -- Aici calculăm prețul total agregat la nivel de comandă
       SUM(dc.cantitate * p.pret) OVER (PARTITION BY dc.id_comanda) AS pret_total_comanda
FROM detalii_comanda dc
JOIN produse p ON dc.id_produs = p.id_produs;


/*
   Dacă luăm ca exemplu comanda 101:Pe prima linie: s-a cumpărat produsul 1 în cantitate de 1, 
iar prețul acelui produs înmulțit cu cantitatea a dat 45000.
   Pe a doua linie: la aceeași comandă 101, s-a cumpărat produsul 4 în cantitate de 2, rezultând un cost de 800.
Coloana de la final (46600) este pret_total_comanda. Ea a adunat automat $45000 + 800 = 46600$ 
și a pus acest total pe fiecare linie care aparține de comanda 101.
La fel se întâmplă și la comanda 102: adună $2800 + 1200$ și afișează totalul de 5200 pe ambele rânduri.
*/

-- Ordinea  clauzelor
-- select ...
-- from ...
-- where ...
-- group by ...
-- having ...
-- order by ...

-----------------
--Functii
------------------
/*
TO_CHAR(-7) = '-7' TO_CHAR(SYSDATE,'DD/MM/YYYY') = ' 18/04/2007'

TO_DATE('18-APR-2007','dd-mon-yyyy')

TO_NUMBER ('-25789','S99,999') = -25,789

Element      Semnificaţie
D            Numărul zilei din săptămâna (duminica=1; luni=2; …sâmbătă=6)
DD           Numărul zilei din lună.
DDD          Numărul zilei din an.
DY           Numele zilei din săptămână, printr-o abreviere de 3 litere (MON, THU etc.)
DAY          Numele zilei din săptămână, scris în întregime.
MM           Numărul lunii din an.
MON          Numele lunii din an, printr-o abreviere de 3 litere (JAN, FEB etc.)
MONTH        Numele lunii din an, scris în întregime.
Y            Ultima cifră din an
YY, YYY, YYYY  Ultimele 2, 3, respectiv 4 cifre din an.
YEAR         Anul, scris în litere (ex: two thousand four).
HH12, HH24   Orele din zi, între 0-12, respectiv 0-24.
MI           Minutele din oră.
SS           Secundele din minut.
SSSSS        Secundele trecute de la miezul nopţii.

LENGTH(‘Informatica’)=11

SUBSTR(‘Informatica’, 1, 4) = ‘Info’

LOWER ('InFo') = 'info',  UPPER ('iNfO') = 'INFO', INITCAP ('iNfO') = 'Info'
CONCAT ('In', 'fo') = 'Info'

ADD_MONTHS(’02-APR- 2007’, 3) = ’02-JUL-2007’.

NEXT_DAY(‘18-APR-2007’, ‘Monday’) = ’23-APR-2007’

LAST_DAY(’02-DEC-2007’) = ’31-DEC-2007’

MONTHS_BETWEEN(’02- DEC-2005’, ’10-OCT-2002’) = 37.7419355

DECODE(value, 
    if1, then1, 
    if2, then2, … , 
    ifN, thenN, else)

NVL(expr_1, expr_2)
dacă expr_1 este NULL, întoarce expr_2; altfel, întoarce expr_1. 
Tipurile celor două expresii trebuie să fie compatibile sau expr_2 să poată fi convertit implicit la expr_1

CASE
WHEN cond_1 THEN
valoare_1 [WHEN cond_2 THEN
valoare_2
...
WHEN cond_n THEN
valoare_n ] [ELSE

Operatorul UNION returnează toate liniile selectate de două cereri, eliminând duplicatele. Acest operator nu ignoră valorile null şi are precedenţă mai mică decât operatorul IN.
◻ Operatorul UNION ALL returnează toate liniile selectate de două cereri, fără a elimina duplicatele. 
    Precizările făcute asupra operatorului UNION sunt valabile şi în cazul operatorului UNION ALL. În cererile asupra cărora se aplică UNION ALL nu poate fi utilizat cuvântul cheie DISTINCT.
◻ Operatorul INTERSECT returnează toate liniile comune cererilor asupra cărora se aplică. Acest operator nu ignoră valorile null.
◻ Operatorul MINUS determină liniile returnate de prima cerere care nu apar în rezultatul celei de-a doua cereri.


WHERE filtrează rândurile înainte de agregare.

HAVING filtrează grupurile după agregare.
Functii analitice:
    Functii de agregare: sum(), avg(), min(), max(), count()
    Funcții de Clasament (Topuri / Ranking) Sunt folosite pentru a da numere de ordine sau pentru a realiza clasamente.
        ROW_NUMBER(): Alocă un număr unic și consecutiv fiecărui rând dintr-o fereastră (1, 2, 3, 4...).
        RANK(): Alocă un rang. Dacă există valori egale, le dă același rang, dar sare peste următoarele poziții (ex: 1, 2, 2, 4).
        DENSE_RANK(): La fel ca RANK, dar nu sare peste nicio poziție (ex: 1, 2, 2, 3).

*/
---------------
--10. Să se afișeze pentru toți angajații tipul postului ocupat, numele angajatului și specializarea/expertiza asociată, folosind UNION și UNION ALL.
---------------
select id_angajat, Specializare
from TEHNICIAN
UNION
select id_angajat, nr_permis
from sofer
union 
select id_angajat, Expertiza_Instrumente
from consultant;

---------------
--11. Afișați angajații (tehnicienii) care au lucrat la toate reparațiile la care a lucrat un anumit tehnician. (id=1)
---------------

SELECT DISTINCT t.id_angajat, a.nume, a.prenume
FROM tehnician t
JOIN angajati a ON a.id_angajat = t.id_angajat
WHERE t.id_angajat!=6 and NOT EXISTS (
    SELECT sr.id_reparatie
    FROM servicii_reparatii sr
    WHERE sr.id_angajat = 6   
    AND NOT EXISTS (
        SELECT 1
        FROM servicii_reparatii sr2
        WHERE sr2.id_angajat = t.id_angajat
          AND sr2.id_reparatie = sr.id_reparatie
    )
);

select cl.nume 
from clienti cl
where cl.id_client!=10 
  and not exists ( select p.id_produs
                from produse p 
                    join categorii c on p.id_categorie=c.id_categorie
                    join detalii_comanda dc on p.id_produs=dc.id_produs
                    join comenzi co on dc.id_comanda=co.id_comanda
                where co.id_client=10
                  and not exists(
                    select 1
                    from detalii_comanda dc1
                    join comenzi co1 on dc1.id_comanda=co1.id_comanda
                    where co1.id_client=cl.id_client and dc1.id_produs=p.id_produs
                  )
);

-------------------------------------------------
--a) subcereri sincronizate în care intervin cel puțin 3 tabele

--b) subcereri nesincronizate în clauza FROM

--c) grupări de date, funcții grup, filtrare la nivel de grupuri cu subcereri nesincronizate (în clauza de HAVING)

--d) ordonări și utilizarea funcțiilor NVL și DECODE (în cadrul aceleiași cereri)

--e) utilizarea a cel puțin 2 funcții pe șiruri de caractere, 2 funcții pe date calendaristice, a cel puțin unei expresii CASE

--f) utilizarea a cel puțin 1 bloc de cerere (clauza WITH)


--1.
--b), c)

-- Sa se afiseze obiectivele care au media ratingurilor
-- mai mare decat media tuturor ratingurilor.
-- Pentru fiecare obiectiv se va afisa si numarul de
-- turisti pentru care obiectivul este favorit
-- si media ratingurilor.

SELECT r.id_obiectiv        AS id_obiectiv,
       COUNT(*)             AS nr_ratinguri,
       AVG(rating)          AS medie_rating,
       f.nr_fav             AS nr_favorite
FROM rating r JOIN (SELECT id_obiectiv, COUNT(*) nr_fav
                 FROM favorite
                 GROUP BY id_obiectiv) f
ON r.id_obiectiv = f.id_obiectiv
GROUP BY r.id_obiectiv, nr_fav
HAVING AVG(rating) > (SELECT AVG(rating)
                      FROM rating);

--2.
--a), f)

-- Se se afiseze pentru fiecare utilizator
-- obiectivul care are ratingul maxim
-- dat de utilizatorii pe care ii urmareste
-- si pe care nu l-a adaugat inca in lista sa de favorite.

WITH rating_friends AS (
    SELECT u.id_utilizator,
           u.nume_user,
           o.id_obiectiv,
           f.id_followed,
           r.rating
    FROM utilizator u, obiectiv_turistic o,
         urmareste f,
         rating r
    WHERE u.id_utilizator = f.id_utilizator
    AND r.id_utilizator = f.id_followed
    AND r.id_obiectiv = o.id_obiectiv
    AND o.id_obiectiv NOT IN (SELECT fv.id_obiectiv
                              FROM favorite fv
                              WHERE fv.id_utilizator = u.id_utilizator)
)
SELECT id_utilizator        AS id_utilizator,
       nume_user           AS nume_user,
       id_obiectiv         AS id_obiectiv,
       rating              AS rating_maxim
FROM rating_friends r
WHERE rating = (SELECT MAX(rating)
                FROM rating_friends
                WHERE id_utilizator = r.id_utilizator);

--3.
--d), e)

SELECT NVL(comentariu, 'N/A')  AS comentariu,
  CASE
    WHEN data_rating > TO_DATE('01-01-2024', 'DD-MM-YYYY')
    THEN 'recent'
    WHEN data_rating < TO_DATE('20-02-2023', 'DD-MM-YYYY')
    THEN 'neactualizat'
    ELSE 'actual'
   END                          AS relevanta,
   s.status_user               AS status_user
FROM rating r JOIN
    (SELECT id_utilizator,
     DECODE(COUNT(DISTINCT id_obiectiv), nrmax, 'activ',
              nrmax - 1, 'activ',
              'N/A') status_user
    FROM rating, (SELECT MAX(COUNT(DISTINCT id_obiectiv)) nrmax
                    FROM rating
                    GROUP BY id_utilizator)
    GROUP BY id_utilizator, nrmax) s
ON r.id_utilizator = s.id_utilizator;

--4.
--e)

-- Sa se afiseze pentru fiecare obiectiv turistic vizitabil numele cu prima litera
-- majuscula si restul minuscule, primele 10 caractere din adresa,
-- numarul de ratinguri si media ratingurilor formatata cu 2 zecimale.

SELECT INITCAP(o.nume)                      AS nume,
       SUBSTR(o.adresa, 1, 10)              AS adresa_scurta,
       COUNT(r.rating)                      AS nr_ratinguri,
       TO_CHAR(AVG(r.rating), 'FM9990.00')  AS medie_formatata
FROM obiectiv_turistic o
JOIN rating r ON o.id_obiectiv = r.id_obiectiv
WHERE nvl(o.vizitabil,0) = 1
GROUP BY o.id_obiectiv, o.nume, o.adresa;

----------------------
--------------------
-- Sa se actualizeze media ratingurilor pentru toate obiectivele turistice
-- de tip parc astfel incat sa reprezinte media ratingurilor
-- din ultimele 15 luni.

UPDATE obiectiv_turistic o
SET medie_rating = (SELECT AVG(rating)
                    FROM rating
                    WHERE id_obiectiv = o.id_obiectiv
                    AND MONTHS_BETWEEN(SYSDATE, data_rating) <= 15)
WHERE tip_obiectiv = 'Parc';

-- Sa se stearga din tabela fotografii
-- fotografiile obiectivelor care nu se regasesc in lista de favorite
-- ale utilizatorilor care au inregistrat cele mai multe ratinguri.

DELETE fotografii_obiectiv f
WHERE NOT EXISTS (
    SELECT 'x' FROM favorite fv
    WHERE fv.id_obiectiv = f.id_obiectiv
    AND fv.id_utilizator = (SELECT id_utilizator
                            FROM rating GROUP BY id_utilizator
                            HAVING COUNT(*) =
                                (SELECT MAX(COUNT(*))
                                FROM rating
                                GROUP BY id_utilizator))
);
--------------------------------------

-----------------------------
--12.  Sa se actualizeze media ratingurilor pentru toate produsele de tip viori 
--astfel incat sa reprezinte media ratingurilor din ultimele 15 luni.
-----------------------------

UPDATE recenzii r1
SET rating = (
    SELECT AVG(r2.rating)
    FROM recenzii r2
    JOIN produse p ON p.id_produs = r2.id_produs
    JOIN categorii c ON c.id_categorie = p.id_categorie
    WHERE c.nume_categorie = 'Viori'
      AND MONTHS_BETWEEN(SYSDATE, r2.data_recenzie) <= 15
)
WHERE EXISTS (
    SELECT 1
    FROM produse p
    JOIN categorii c ON c.id_categorie = p.id_categorie
    WHERE p.id_produs = r1.id_produs
      AND c.nume_categorie = 'Viori'
);

---------------------
--13. Sa se stearga din tabela produse produsele care nu se regasesc in lista de favorite
-- ale clientilor
---------------------

DELETE FROM detalii_comanda
WHERE id_produs IN (
    SELECT p.id_produs
    FROM produse p
    WHERE NOT EXISTS (
        SELECT 1 FROM favorite f
        WHERE f.id_produs = p.id_produs
    )
);
rollback;
DELETE FROM produse_promotii
WHERE id_produs IN (
    SELECT p.id_produs
    FROM produse p
    WHERE NOT EXISTS (
        SELECT 1
        FROM favorite f
        WHERE f.id_produs = p.id_produs
    )
);

DELETE FROM recenzii
WHERE id_produs IN (
    SELECT p.id_produs
    FROM produse p
    WHERE NOT EXISTS (
        SELECT 1
        FROM favorite f
        WHERE f.id_produs = p.id_produs
    )
);

DELETE FROM servicii_reparatii
WHERE id_produs IN (
    SELECT p.id_produs
    FROM produse p
    WHERE NOT EXISTS (
        SELECT 1
        FROM favorite f
        WHERE f.id_produs = p.id_produs
    )
);

DELETE FROM produse p
WHERE NOT EXISTS (
    SELECT 1
    FROM favorite f
    WHERE f.id_produs = p.id_produs
);

--LIKE '__A%'  : Are al treilea caracter A | LIKE '%A__' : A treia de la coada

--afișezi angajații care au lucrat un număr întreg de săptămâni până azi.
SELECT *
FROM angajati a
JOIN servicii_reparatii sr ON sr.id_angajat = a.id_angajat
WHERE MOD(TRUNC(SYSDATE - sr.data_inregistrare), 7) = 0;

--mod(3000,1000)=0

----------------------
--14. Trebuie să afișezi toți angajații care fac parte dintr-un (Tip_Angajat) în care există cel puțin un alt angajat al cărui nume conține litera „t”.
-----------------------
SELECT DISTINCT 
    a.id_angajat,
    a.nume,
    a.prenume,
    a.tip_angajat
FROM angajati a
JOIN (
    SELECT DISTINCT a1.tip_angajat
    FROM angajati a1
    JOIN angajati a2 
        ON a1.tip_angajat = a2.tip_angajat
    WHERE LOWER(a2.nume) LIKE '%t%'
      AND a1.id_angajat <> a2.id_angajat
) tp
ON tp.tip_angajat = a.tip_angajat
ORDER BY a.nume ASC;

--daca voiam sa existe minim 2 cu p
SELECT a.id_angajat, a.nume, a.prenume
FROM angajati a
WHERE (
    SELECT COUNT(*)
    FROM angajati a2
    WHERE a2.tip_angajat = a.tip_angajat
      AND LOWER(a2.nume) LIKE '%p%'
) >= 2;

--15. Afișează numele și prenumele tuturor colegilor din același Tip_Angajat cu Andrei, excluzându-l pe Andrei.

SELECT a.nume, a.prenume
FROM angajati a
WHERE a.tip_angajat = (
    SELECT a2.tip_angajat
    FROM angajati a2
    WHERE a2.nume = 'Petrescu'
      AND a2.prenume = 'Adrian'
)
AND NOT (a.nume = 'Petrescu' AND a.prenume = 'Adrian');

-------------
--16. Afișați produsele care au un preț mai mare decât orice produs din categoria „Chitare acustice”, excluzând acea categorie.
-----------
SELECT p.nume_produs, p.pret, c.nume_categorie
FROM produse p
JOIN categorii c ON c.id_categorie = p.id_categorie
WHERE p.pret > (
    SELECT MAX(p1.pret)
    FROM produse p1
    JOIN categorii c1 ON c1.id_categorie = p1.id_categorie
    WHERE c1.nume_categorie LIKE '%Chitare acustice%'
)
AND c.nume_categorie NOT LIKE '%Chitare acustice%'
ORDER BY p.pret DESC;

--------------
--17. Sa se obtina numele primilor 7 produse avand pretul cel mai mare. Rezultatul se va afişa în ordine crescătoare a preturilor.
--------------

select nume_produs, pret
from (select p.nume_produs, p.pret
            from produse p
            order by p.pret desc)
where rownum<=7;

------------------
--18.  Afișați produsele care aparțin aceleiași categorii ca cel puțin un produs aflat în lista de favorite,
-- excluzând produsele aflate în favorite.
-----------------
SELECT p.nume_produs, c.nume_categorie, p.pret
FROM produse p
JOIN categorii c ON c.id_categorie = p.id_categorie
WHERE p.id_categorie IN (
    SELECT p1.id_categorie
    FROM produse p1
    JOIN favorite f ON f.id_produs = p1.id_produs
)
AND p.id_produs NOT IN (
    SELECT id_produs
    FROM favorite
);

--------------------
--19. Sa se afiseze clientul care face cea mai scumpa comanda.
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

-----------------------
--20. Afișați numele categoriei cu media prețurilor maximă.
-----------------------
with medie_preturi as (
    select c1.nume_categorie, c1.id_categorie, avg(p1.pret) as medie
    from produse p1
        join categorii c1 on p1.id_categorie=c1.id_categorie
    group by c1.nume_categorie, c1.id_categorie
)
SELECT nume_categorie, medie
FROM medie_preturi
WHERE medie = (
    SELECT MAX(medie)
    FROM medie_preturi
);

-----------------------
--21. Afișați produsul care are cea mai mare medie a ratingurilor.
------------------------
WITH medii AS (
    SELECT r.id_produs,
           AVG(r.rating) AS medie
    FROM recenzii r
    GROUP BY r.id_produs
)
SELECT p.nume_produs, m.medie
FROM medii m
JOIN produse p ON p.id_produs = m.id_produs
WHERE m.medie = (SELECT MAX(medie) FROM medii);

------------------------
--22. Pentru produsele care au primit mai puțin de 3 recenzii (0, 1 sau 2 recenzii), să se afișeze suma ratingurilor primite.
------------------------
SELECT p.nume_produs,
       p.id_produs,
       NVL(SUM(r.rating), 0) AS suma_ratinguri
FROM produse p
LEFT JOIN recenzii r
       ON r.id_produs = p.id_produs
GROUP BY p.nume_produs, p.id_produs
HAVING COUNT(r.id_recenzie) < 3;

-------------------------
--23. Pentru fiecare client să se afișeze numărul comenzilor plasate în anii 2024, 2025 și 2026.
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

-------------
--24. Pentru promoțiile care conțin în denumire cuvântul „reducere”, să se afișeze denumirea promoției 
--și numărul de zile pe durata cărora s-a desfășurat promoția.
-------------
SELECT pr.nume_promotie,
       ceil(pr.data_sfarsit - pr.data_inceput) AS nr_zile
FROM promotii pr
WHERE LOWER(pr.nume_promotie) LIKE '%reducere%';


select * from promotii;

select * from produse_promotii;

---------------
--25. Să se afișeze clienții care au cumpărat toate produsele din categoria „Piane”.
---------------
SELECT cl.id_client, cl.nume, cl.prenume,
       COUNT(DISTINCT p.id_produs) AS nr_produse
FROM clienti cl
    JOIN comenzi co ON co.id_client = cl.id_client
    JOIN detalii_comanda dc ON dc.id_comanda = co.id_comanda
    JOIN produse p ON p.id_produs = dc.id_produs
    JOIN categorii c ON c.id_categorie = p.id_categorie
WHERE c.nume_categorie = 'Piane'
GROUP BY cl.id_client, cl.nume, cl.prenume
HAVING COUNT(DISTINCT p.id_produs) = (
        SELECT COUNT(*)
        FROM produse p1
            JOIN categorii c1 ON c1.id_categorie = p1.id_categorie
        WHERE c1.nume_categorie = 'Piane'
);

----------------
--26. Să se afișeze clienții care au o medie a ratingurilor acordate mai mare decât media tuturor ratingurilor.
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

--------------
--27. Să se afișeze pentru fiecare produs clienții care au acordat ratingul maxim (5).
---------------
SELECT cl.nume, cl.prenume, cl.id_client, p.id_produs, p.nume_produs, r.rating
FROM clienti cl
    JOIN recenzii r ON r.id_client = cl.id_client
    JOIN produse p ON p.id_produs = r.id_produs
WHERE r.rating = 5;

-----------------
--28. Pentru produsele la care ratingul maxim a fost acordat de mai mulți clienți, 
--să se afișeze numele produsului și categoria din care face parte.
------------------
SELECT p.nume_produs, c.nume_categorie
FROM produse p
    JOIN categorii c ON c.id_categorie = p.id_categorie
    JOIN recenzii r ON r.id_produs = p.id_produs
WHERE r.rating = (
    SELECT MAX(r2.rating)
    FROM recenzii r2
    WHERE r2.id_produs = p.id_produs
)
GROUP BY p.nume_produs, c.nume_categorie
HAVING COUNT(*) > 1;


-- calculearea preturilor dupa discount
SELECT p.nume_produs,
       p.pret,
       pr.discount_procent,
       ROUND(p.pret * (1 - pr.discount_procent / 100), 2) AS pret_dupa_discount
FROM produse p
    JOIN produse_promotii pp ON pp.id_produs = p.id_produs
    JOIN promotii pr ON pr.id_promotie = pp.id_promotie;


--Să se afișeze categoria (sau categoriile) de produse care are cea mai mare medie a prețurilor
SELECT ID_Categorie, AVG(Pret) AS Medie_Pret
FROM Produse
GROUP BY ID_Categorie
HAVING AVG(Pret) >= ALL (
    SELECT AVG(Pret) 
    FROM Produse 
    GROUP BY ID_Categorie
);

select cl.nume, count(co.id_comanda)
from clienti cl
    join comenzi co on co.id_client=cl.id_client
group by cl.id_client, cl.nume;

--Pentru fiecare categorie, afișați numărul total de recenzii ale produselor din acea categorie.

SELECT c.nume_categorie,
       COUNT(r.id_recenzie) nr_recenzii
FROM categorii c
JOIN produse p
    ON p.id_categorie = c.id_categorie
LEFT JOIN recenzii r
    ON r.id_produs = p.id_produs
GROUP BY c.id_categorie, c.nume_categorie;