

--Cerinta 10
create sequence seq_clienti start with 11 increment by 1;


commit;

select * from produse;
select * from recenzii;

select * from angajati;
select * from promotii;

select * from locatii
where id_locatie=1;

select * from detalii_comanda;

update livrari set data_livrare = TO_DATE('2026-05-10','YYYY-MM-DD') where id_comanda = 101;
update livrari set data_livrare = TO_DATE('2026-05-20','YYYY-MM-DD') where id_comanda = 102;
update livrari set data_livrare = TO_DATE('2026-05-05','YYYY-MM-DD') where id_comanda = 104;

--Cerinta 12

/*
Ex1: Să se afișeze produsele a căror medie a ratingurilor este mai mare sau egală cu
 media ratingurilor tuturor produselor din aceeași categorie.
Pentru fiecare produs se vor afișa numele produsului, categoria, media ratingurilor și numărul de recenzii.

Obs: (subcerere sincronizată, minimum 3 tabele, group by, funcții agregat)
*/

select p.nume_produs, c.nume_categorie, avg(r.rating) as rating_mediu, count(r.id_recenzie) as nr_recenzii
from produse p
    join categorii c on p.id_categorie=c.id_categorie
    join recenzii r on r.id_produs=p.id_produs
group by p.nume_produs, c.nume_categorie, p.id_produs, p.id_categorie
having avg(r.rating)>=(
                select avg(r1.rating)
                from produse p1
                left join recenzii r1 ON p1.id_produs = r1.id_produs
                where p1.id_categorie=p.id_categorie
                );

/*Ex2:Să se afișeze clienții și valoarea totală a comenzilor lor, doar pentru clienții care au cheltuit
 peste media tuturor comenzilor.
 
 Obs: subcerere nesincronizată în FROM, GROUP BY, HAVING, funcții agregat
*/

select cl.nume, sum(dc.cantitate * dc.pret_unitar) as total_cheltuieli
from clienti cl 
    join comenzi co on co.id_client=cl.id_client
    join detalii_comanda dc on dc.id_comanda=co.id_comanda
group by cl.nume
having sum(dc.cantitate * dc.pret_unitar)>(
                        select avg(total_client)
                        from ( select sum(dc1.cantitate * dc1.pret_unitar) as total_client
                                from clienti cl1
                                join comenzi co1 on co1.id_client = cl1.id_client
                                join detalii_comanda dc1 on dc1.id_comanda = co1.id_comanda
                                group by cl1.id_client
                            )
                        );

/*Ex3: Să se afișeze informații despre livrări, incluzând numele complet al clientului, 
statusul livrării interpretat textual, orașul livrării, perioada în zile și în luni dintre data comenzii și data livrării,
precum și informații suplimentare despre datele asociate comenzii și livrării, 
cum ar fi data livrării trunchiată și o dată estimativă obținută prin adăugarea unui interval de timp la data comenzii. 
Rezultatele vor fi ordonate descrescător după numărul de zile dintre comandă și livrare.

Obs: NVL, DECODE, CONCAT, MONTHS_BETWEEN, ADD_MONTHS, TRUNC, ORDER BY.
*/

select co.id_comanda, concat(cl.nume, concat(' ', cl.prenume)) as client,
        nvl(li.status, 'Necunoscut') as status_livrare,
        loc.oras, 
        decode  (nvl(li.status,'Necunoscut'),
              'Livrat', 'Finalizata',
              'In curs', 'In proces',
              'Returnat', 'Returnata',
              'Anulat', 'Anulata',
              'Necunoscut') AS Interpretare_Status,
        (li.data_livrare - co.data_comanda) as zile_livrare,
         round(months_between(li.data_livrare, co.data_comanda)) as luni_diferenta,
       add_months(co.data_comanda, 1) as comanda_plus_o_luna,
       trunc(li.data_livrare) as data_livrare_truncata
from comenzi co
    join clienti cl on cl.id_client=co.id_client
    join livrari li on li.id_comanda=co.id_comanda
    join locatii loc on li.id_locatie=loc.id_locatie
order by zile_livrare desc;

/*Ex4: Să se afișeze produsele împreună cu furnizorul și categoria din care fac parte, 
utilizând funcții pentru formatarea și prelucrarea șirurilor de caractere. 
Produsele vor fi clasificate în funcție de preț folosind o expresie CASE, 
iar rezultatul va include și informații despre lungimea numelui produsului și data curentă formatată.

Obs: UPPER, INITCAP, LOWER, LENGTH, TO_CHAR, CASE, JOIN.
*/
select upper(p.nume_produs), initcap(c.nume_categorie), lower(f.nume_furnizor),
        case 
            when p.pret<2000 then 'Economic'
            when p.pret between 2000 and 10000 then 'Mediu'
            else 'Premium'
        end as categorie_pret,
        length(p.nume_produs) as lungime_nume,
        to_char(sysdate, 'DD-MM-YYYY') AS data_Curenta
from produse p
  join categorii c on c.id_categorie=p.id_categorie
  join furnizori f on f.id_furnizor=p.id_furnizor;


/*Ex5:Să se afiseze consultantii care au gestionat cele mai multe comenzi și valoarea totală a comenzilor la care contribuie. 
În prima etapă se vor calcula pentru fiecare consultant numărul de comenzi și valoarea totală a comenzilor, 
iar în a doua etapă se vor selecta consultantii care au numărul maxim de comenzi.

Obs: clauza WITH, GROUP BY, subcerere nesincronizată, funcții agregat
*/

with totaluri_consultanti as (
    select a.id_angajat,
           a.nume,
           a.prenume,
           count( distinct co.id_comanda) as numar_comenzi,
           sum(dc.cantitate * dc.pret_unitar) as valoare_totala
    from angajati a
    join comenzi co on a.id_angajat = co.id_angajat
    join detalii_comanda dc on co.id_comanda = dc.id_comanda
    where a.tip_angajat = 'Consultant'
    group by a.id_angajat, a.nume, a.prenume
),
max_comenzi as (
    select max(numar_comenzi) as max_nr
    from totaluri_consultanti
)
select t.id_angajat,
       t.nume,
       t.prenume,
       t.numar_comenzi,
       t.valoare_totala
from totaluri_consultanti t
join max_comenzi m on t.numar_comenzi = m.max_nr;

--Cerinta 13
--Actualizari

/* 1. Să se mărească cu 5% prețul produselor din categoria „Clape” care sunt furnizate de 
furnizori aflați în locații din Romania și care au stoc mai mic de 3 bucăți.
*/

update produse
set pret=pret*1.05
where id_produs in (
                     select p.id_produs
                     from produse p
                        join categorii c on c.id_categorie=p.id_categorie
                        join furnizori f on f.id_furnizor=p.id_furnizor
                        join locatii l on l.id_locatie=f.id_locatie
                    where upper(l.tara)='ROMANIA' and p.stoc<=3 and upper(c.nume_categorie)='PIANE'
);


/* 2. Să se aplice un discount de fidelizare de 10% la lucrările de reparații finalizate, 
pentru produsele care au primit recenzii cu rating ≥ 4, prin actualizarea câmpului Cost_Reparatie.
*/

update servicii_reparatii
set cost_reparatie=0.9*cost_reparatie
where id_reparatie in (select sr.id_reparatie
                        from servicii_reparatii sr
                            join produse p on p.id_produs=sr.id_produs
                            join recenzii r on r.id_produs=p.id_produs
                        where r.rating>=4 and upper(sr.status_reparatie)='FINALIZAT'
                        );

select * from produse;
select * from servicii_reparatii;

/* 3. să se actualizeze prețul și stocul produselor care se află în promoții active, prin majorarea prețului cu 5% 
și creșterea stocului cu 2 unități, pentru a reflecta ajustările comerciale aplicate produselor din campaniile promoționale.
*/

update produse p
set p.pret = p.pret * 1.05,
    p.stoc = p.stoc + 2
where p.id_produs in (
    select pp.id_produs
    from produse_promotii pp
    join promotii pr on pr.id_promotie = pp.id_promotie
    where date '2026-11-25' between pr.data_inceput and pr.data_sfarsit
);

--Suprimari
--1. Șterge din tabelul Favorite toți clienții care nu au plasat nicio comandă în sistem.
delete from favorite f
where f.id_client not in (
    select c.id_client
    from clienti c
    join comenzi co on co.id_client = c.id_client
);
rollback;

--2.Șterge toate recenziile asociate produselor care au stocul mai mic decât 5 bucati.
delete from recenzii r
where r.id_produs in (
    select p.id_produs
    from produse p
    where p.stoc < 5
);
rollback;

--3.Șterge toate înregistrările din Servicii_Reparații pentru produsele existente în baza de date, 
--dar doar acele reparații care au un cost mai mare de 300.
delete from Servicii_Reparatii
where ID_Produs in (select ID_Produs from Produse)
  and Cost_Reparatie > 300;
rollback;

select * from tehnician;
select * from angajati;

DELETE FROM Recenzii
WHERE id_recenzie IN (11,12,13,14);


--Cerinta 14
/*Creați o vizualizare complexă care să afișeze informații despre comenzile clienților, incluzând date din tabelele 
Comenzi, Clienti, Locatii, Detalii_Comanda și Produse. Vizualizarea trebuie să conțină identificatorul comenzii, 
numele complet al clientului, locația comenzii, denumirea produsului, cantitatea și prețul unitar, precum și valoarea 
fiecărui produs din comandă (calculată ca produs între cantitate și preț unitar). 
De asemenea, vizualizarea trebuie să calculeze valoarea totală a fiecărei comenzi utilizând o funcție analitică
 de tip SUM OVER PARTITION BY id_comanda.
*/
create or replace view v_comenzi_complete as
select co.id_comanda, cl.nume ||' '|| cl.prenume as client,
        l.nume_locatie as locatie, p.nume_produs as nume_produs,
        dc.cantitate as cantitate, dc.pret_unitar as pret_unitar,
        (dc.pret_unitar*dc.cantitate) as valoare_produse_tip,
        sum(dc.pret_unitar*dc.cantitate) over (partition by co.id_comanda) as total_comanda
from comenzi co
    join detalii_comanda dc on dc.id_comanda=co.id_comanda
    join clienti cl on cl.id_client=co.id_client
    join locatii l on l.id_locatie=co.id_locatie
    join produse p on dc.id_produs=p.id_produs;

--Operatie LMD permisa
select client, locatie,
    count(distinct id_comanda) as nr_comenzi,
    sum(total_comanda) AS valoare_totala
from v_comenzi_complete
where total_comanda > 1000
group by client, locatie
order by valoare_totala DESC;

--Operatie LMD nepermisa
--Un insert direct in aceasta vizualizare nu este permis
INSERT INTO V_Comenzi_Complete (
    id_comanda,
    client,
    locatie,
    nume_produs,
    cantitate,
    pret_unitar,
    valoare_produse_tip,
    total_comanda
) 
VALUES (120, 'Anthony Burger', 'Magazin Central','Vioara Stradivarius', 2, 5000, 10000, 10000); 

--Materialized view
CREATE MATERIALIZED VIEW mv_recenzii_produse
refresh COMPLETE
on DEMAND
as
select p.id_produs, p.nume_produs, c.nume_categorie,
    count(r.id_recenzie) as numar_recenzii,
    avg(r.rating) as rating_mediu,
    max(r.data_recenzie) as ultima_recenzie
from produse p
join categorii c on p.id_categorie = c.id_categorie
left join recenzii r on p.id_produs = r.id_produs
group by p.id_produs, p.nume_produs, c.nume_categorie;



--Cerinta 15
/*Outer Join - 6 tabele: Clienti, Comenzi, Detalii_Comanda, Produse, Recenzii, Categorii
Se cere afișarea pentru fiecare client din baza de date a următoarelor informații: numele și prenumele clientului,
 numărul comenzii (dacă există), numele produselor comandate (dacă există), numele categoriei produselor 
 ratingul acordat produselor si data.
- Rezultatul trebuie să includă toți clienții care au plasat comenzi dar care nu au dat neaparat si recenzii.
- Se vor afișa doar comenzile plasate după data de 20 mai 2026.
*/

select cl.nume ||' '|| cl.prenume nume, co.id_comanda, p.nume_produs, c.nume_categorie, r.rating, co.data_comanda
from clienti cl
    join comenzi co on co.id_client=cl.id_client and co.data_comanda > date '2026-05-20'
    left join detalii_comanda dc on dc.id_comanda=co.id_comanda 
    left join produse p on p.id_produs=dc.id_produs
    left join categorii c on c.id_categorie=p.id_categorie
    left join recenzii r on r.id_produs=p.id_produs and r.id_client = cl.id_client
order by cl.id_client, co.id_comanda, p.id_produs;

/* Division: Se cere afișarea clienților care au cumpărat toate produsele din aceeași categorie 
cu cel puțin un alt client ales ca referință (de exemplu clientul cu ID = 10).
*/
select distinct cl.id_client, cl.nume, cl.prenume
from clienti cl
where cl.id_client!=10 and not exists (
    select p.id_produs
    from produse p
        join categorii c on c.id_categorie = p.id_categorie
        join detalii_comanda dc on dc.id_produs = p.id_produs
        join comenzi co on co.id_comanda = dc.id_comanda
    where co.id_client = 10 --produsele cumparate de clientul cu id=10
    and not exists (
        select 1   --se putea da si select *
        from detalii_comanda dc2
            join comenzi co2 on co2.id_comanda = dc2.id_comanda
        where co2.id_client = cl.id_client
          and dc2.id_produs = p.id_produs
    )
);
--Interpretare: NOT EXISTS (produse din client 10 care NU sunt cumpărate de clientul curent)
--NU există niciun produs cumpărat de clientul 10 care să lipsească la clientul curent

/* Top-n: Sa se afiseze pentru fiecare categorie denumirile primelor 3 produse 
in ordinea descrescatoarea a mediei ratingurilor primite
*/

select nume_categorie, Nume_Produs, medie_rating
from (
    select c.nume_categorie, p.Nume_Produs, avg(nvl(r.rating,0)) as medie_rating,
        row_number() over (
            partition by c.nume_categorie
            order by avg(nvl(r.rating,0)) desc 
        ) rn
        from categorii c
            join produse p on c.id_categorie=p.id_categorie
            left join recenzii r on r.id_produs=p.id_produs
        group by c.nume_categorie, p.nume_produs
)
where rn<=3
order by nume_categorie, medie_rating desc;

--Cerinta 16
select c.id_comanda,
       cl.nume,
       cl.prenume,
       p.nume_produs,
       p.pret,
       dc.cantitate
from comenzi c
join clienti cl on c.id_client = cl.id_client
join detalii_comanda dc on c.id_comanda = dc.id_comanda
join produse p on dc.id_produs = p.id_produs
where p.pret between 100 and 50000;

explain plan for
select c.id_comanda,
       cl.nume,
       cl.prenume,
       p.nume_produs,
       p.pret,
       dc.cantitate
from comenzi c
join clienti cl on c.id_client = cl.id_client
join detalii_comanda dc on c.id_comanda = dc.id_comanda
join produse p on dc.id_produs = p.id_produs
where p.pret between 100 and 50000;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

create index idx_pret_produs on produse(pret);

EXPLAIN PLAN FOR
SELECT c.id_comanda, cl.nume, cl.prenume, p.nume_produs, p.pret, dc.cantitate
FROM comenzi c
JOIN clienti cl ON c.id_client = cl.id_client
JOIN detalii_comanda dc ON c.id_comanda = dc.id_comanda
JOIN produse p ON dc.id_produs = p.id_produs
WHERE p.pret BETWEEN 100 AND 50000;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
-- drop index idx_pret_produs;


--1.B
CREATE TABLE Client (
    Id_Client int PRIMARY KEY
);

CREATE TABLE CUPON_PROMOTIONAL(
    Id_Cupon_Promotional INT PRIMARY KEY,
    Id_Client INT,
    CONSTRAINT FK_Client FOREIGN KEY (Id_Client) REFERENCES Client(Id_Client)
);

select * from categorii;
--2.
update PROMOTII
set discount_procent=1.05*discount_procent
where id_promotie in (select pr.id_promotie
                        from promotii pr
                            join produse_promotii pp on pr.id_promotie=pp.ID_PROMOTIE
                            join produse p on p.id_produs=pp.id_produs
                            join categorii c on c.id_categorie=p.id_categorie
                        where c.nume_categorie='Piane');

select * from promotii;


SELECT DATABASE_ROLE, PROTECTION_MODE, OPEN_MODE FROM V$DATABASE;