
--Cerinta 10
create sequence seq_clienti start with 11 increment by 1;


--Inserturi
--Locatii
INSERT INTO Locatii VALUES (1, 'Magazin Muzica', 'Str. Victoriei 10', 'Bucuresti', 'Romania');
INSERT INTO Locatii VALUES (2, 'Depozit Nord', 'Str. Fabricii 5', 'Cluj', 'Romania');
INSERT INTO Locatii VALUES (3, 'Showroom Vest', 'Str. Libertatii 20', 'Oradea', 'Romania');
INSERT INTO Locatii VALUES (4, 'Magazin Est', 'Str. Unirii 15', 'Iasi', 'Romania');
INSERT INTO Locatii VALUES (5, 'Magazin Muzica', 'Str. Independentei 10', 'Braila', 'Romania');
INSERT INTO Locatii VALUES (6, 'Vienna Instrument Hub', 'Karntner Strasse 75', 'Viena', 'Austria');
INSERT INTO Locatii VALUES (7, 'Music Store Frankfurt', 'Zeil 50', 'Frankfurt', 'Germania');
INSERT INTO Locatii VALUES (8, 'Vienna Music Shop', 'Mariahilfer Strasse 120', 'Viena', 'Austria');
INSERT INTO Locatii VALUES (9, 'Tokyo Sound Center', 'Shibuya 2-21', 'Tokyo', 'Japonia');
INSERT INTO Locatii VALUES (10, 'Paris Music Boutique', 'Rue de Rivoli 45', 'Paris', 'Franta');
INSERT INTO Locatii VALUES (11, 'Osaka Music Center', 'Namba 3-10', 'Osaka', 'Japonia');
INSERT INTO Locatii VALUES (12, 'Apartament Popescu', 'Str. Dorobanti 45', 'Bucuresti', 'Romania');
INSERT INTO Locatii VALUES (13, 'Casa Ionescu', 'Str. Eroilor 12', 'Cluj-Napoca', 'Romania');
INSERT INTO Locatii VALUES (14, 'Apartament Stan', 'Str. Mihai Viteazu 8', 'Timisoara', 'Romania');
INSERT INTO Locatii VALUES (15, 'Kovacs Residence', 'Bajcsy-Zsilinszky út 22', 'Budapest', 'Ungaria');
INSERT INTO Locatii VALUES (16, 'Nowak Apartment', 'ul. Marszałkowska 30', 'Warszawa', 'Polonia');

--Categorii
INSERT INTO Categorii VALUES (1, 'Piane');
INSERT INTO Categorii VALUES (2, 'Tobe');
INSERT INTO Categorii VALUES (3, 'Chitare acustice');
INSERT INTO Categorii VALUES (4, 'Saxofoane');
INSERT INTO Categorii VALUES (5, 'Viori');
INSERT INTO Categorii VALUES (6, 'Chitare bass');
INSERT INTO Categorii VALUES (7, 'Violoncele');
INSERT INTO Categorii VALUES (8, 'Flaute');

--Clienti
INSERT INTO Clienti VALUES (1, 'Ionescu', 'Andrei', 'andrei.ionescu@gmail.com', '0711111111');
INSERT INTO Clienti VALUES (2, 'Ionescu', 'Maria', 'maria.ionescu@yahoo.com', '0722222222');
INSERT INTO Clienti VALUES (3, 'Georgescu', 'Vlad', 'vlad.georgescu@gmail.com', '0733333333');
INSERT INTO Clienti VALUES (4, 'Muller', 'Christian', 'christian.muller@gmail.com', '0744444444');
INSERT INTO Clienti VALUES (5, 'Stan', 'Alex', 'alex.stan@yahoo.com', '0755555555');
INSERT INTO Clienti VALUES (6, 'Selby', 'Mark', 'mark.selby@gmail.com', '0766666666');
INSERT INTO Clienti VALUES (7, 'Matei', 'Cristian', 'cristian.matei@yahoo.com', '0777777777');
INSERT INTO Clienti VALUES (8, 'Gheorghe', 'Andrei', 'andrei.gheorghe@gmail.com', '0788888888');
INSERT INTO Clienti VALUES (9, 'Davis', 'Steve', 'steve.davis@yahoo.com', '0799999999');
INSERT INTO Clienti VALUES (10, 'Allen', 'Mark', 'mark.allen@gmail.com', '0700000000');
insert into clienti values (seq_clienti.nextval, 'Popescu', 'Ion', 'ion.popescu@gmail.com', '0712345678');
insert into clienti values (seq_clienti.nextval, 'Dumitrescu', 'Florin', 'florin.dumitrescu@gmail.com', '0723456789');
insert into clienti values (seq_clienti.nextval, 'Jilihovschi', 'Andrei', 'andrei.jilihovschi@gmail.com', '0734567890');

--Furnizori
INSERT INTO Furnizori VALUES (1, 'Yamaha', 'contact@yamaha.com', 1);
INSERT INTO Furnizori VALUES (2, 'Fender', 'contact@fender.com', 1);
INSERT INTO Furnizori VALUES (3, 'Gibson', 'contact@gibson.com', 3);
INSERT INTO Furnizori VALUES (4, 'Roland', 'contact@roland.com', 3);
INSERT INTO Furnizori VALUES (5, 'Kawai', 'contact@kawai-global.com', 4);
INSERT INTO Furnizori VALUES (6, 'Korg', 'contact@korg.com', 5);
INSERT INTO Furnizori VALUES (7, 'Steinway Sons', 'contact@steinway.com', 6);
INSERT INTO Furnizori VALUES (8, 'Sennheiser', 'contact@sennheiser.com', 7);
INSERT INTO Furnizori VALUES (9, 'Casio', 'contact@casio.com', 9);
INSERT INTO Furnizori VALUES (10, 'Buffet Crampon', 'contact@buffetcrampon.com', 10);

--Produse

INSERT INTO Produse VALUES (1, 'Pian cu coada Yamaha C3', 45000, 3, 1, 1);
INSERT INTO Produse VALUES (2, 'Pian digital Kawai ES120', 2800, 6, 1, 5);
INSERT INTO Produse VALUES (3, 'Set tobe electronice Roland TD-17', 7000, 4, 2, 4);
INSERT INTO Produse VALUES (4, 'Chitara acustica Yamaha F310', 800, 15, 3, 1);
INSERT INTO Produse VALUES (5, 'Chitara acustica Gibson J-45', 4500, 6, 3, 3);
INSERT INTO Produse VALUES (6, 'Saxofon Buffet Crampon E11', 4000, 7, 4, 10);
INSERT INTO Produse VALUES (7, 'Vioara tip Stradivarius Pro', 12000, 2, 5, 7);
INSERT INTO Produse VALUES (8, 'Vioara pentru studenti model V10', 900, 10, 5, 7);
INSERT INTO Produse VALUES (9, 'Chitara bass Fender Precision', 4200, 6, 6, 2);
INSERT INTO Produse VALUES (10, 'Chitara bass Gibson Thunderbird', 4800, 5, 6, 3);
INSERT INTO Produse VALUES (11, 'Violoncelo Yamaha VC5', 3500, 4, 7, 1);
INSERT INTO Produse VALUES (12, 'Flaut Yamaha YFL-222', 1200, 10, 8, 1);
INSERT INTO Produse VALUES (13, 'Pian Yamaha Upright U1', 18000, 5, 1, 1);
INSERT INTO Produse VALUES (14, 'Pian Steinway Grand Model B', 95000, 2, 1, 7);


--Promotii
INSERT INTO Promotii VALUES (1, 'Reducere de primavara', 10, DATE '2026-03-01', DATE '2026-03-31');
INSERT INTO Promotii VALUES (2, 'Reducere de vara', 15, DATE '2026-06-01', DATE '2026-06-30');
INSERT INTO Promotii VALUES (3, 'Inapoi la scoala de muzica', 12, DATE '2026-09-01', DATE '2026-09-20');
INSERT INTO Promotii VALUES (4, 'Black Friday Instrumente', 35, DATE '2026-11-20', DATE '2026-11-30');
INSERT INTO Promotii VALUES (5, 'Craciun Muzical', 20, DATE '2026-12-01', DATE '2026-12-25');
INSERT INTO Promotii VALUES (6, 'Anul Nou Sound Fest', 18, DATE '2026-12-26', DATE '2027-01-05');

--Produse la promotii
INSERT INTO Produse_Promotii VALUES (1, 5); 
INSERT INTO Produse_Promotii VALUES (2, 2); 
INSERT INTO Produse_Promotii VALUES (3, 4); 
INSERT INTO Produse_Promotii VALUES (4, 1);
INSERT INTO Produse_Promotii VALUES (5, 2); 
INSERT INTO Produse_Promotii VALUES (6, 4);
INSERT INTO Produse_Promotii VALUES (7, 5);
INSERT INTO Produse_Promotii VALUES (9, 4); 
INSERT INTO Produse_Promotii VALUES (10, 4);
INSERT INTO Produse_Promotii VALUES (12, 1);
INSERT INTO Produse_Promotii VALUES (11, 3); 
--afisarea pretului final dupa discount
--Recenzii
-- Client 1 (2 recenzii)
INSERT INTO Recenzii VALUES (1, 1, 1, 5, 'Sunet exceptional, pian de top.', DATE '2026-05-05');
INSERT INTO Recenzii VALUES (2, 1, 4, 4, 'Chitara foarte buna pentru incepatori.', DATE '2026-05-10');
-- Client 2 (0 recenzii)
-- Client 3 (1 recenzie)
INSERT INTO Recenzii VALUES (3, 3, 6, 5, 'Saxofon profesional excelent.', DATE '2026-05-15');
-- Client 4 (0 recenzii)
-- Client 5 (1 recenzie)
INSERT INTO Recenzii VALUES (4, 5, 9, 5, 'Bass foarte solid si bine echilibrat.', DATE '2026-05-20');
-- Client 6 (1 recenzie)
INSERT INTO Recenzii VALUES (5, 6, 3, 4, 'Tobe foarte bune pentru scena.', DATE '2026-05-25');
-- Client 7 (1 recenzie)
INSERT INTO Recenzii VALUES (6, 7, 7, 5, 'Vioara cu sunet foarte cald si expresiv.', DATE '2026-06-01');
-- Client 8 (0 recenzii)
-- Client 9 (1 recenzie)
INSERT INTO Recenzii VALUES (7, 9, 12, 5, 'Flaut foarte curat si usor de cantat.', DATE '2026-06-03');
-- Client 10 (1 recenzie)
INSERT INTO Recenzii VALUES (8, 10, 5, 4, 'Chitara buna pentru live si studio.', DATE '2026-06-05');
-- PRODUS CU 2 RECENZII (Produs 1)
INSERT INTO Recenzii VALUES (9, 2, 1, 5, 'Pian incredibil, recomand!', DATE '2026-06-07');
INSERT INTO recenzii values (10, 11, 1, 5, 'Foarte bun, sunet impecabil.', date '2026-06-10');
insert into recenzii values (30, 1, 7, 3, 'slab', sysdate);
insert into recenzii values (20, 1, 12, 2, 'slab', sysdate);
INSERT INTO Recenzii VALUES (11, 4, 2, 3, 'Pian digital foarte usor de folosit, dar cu un sunet mediu.', DATE '2026-06-12');
INSERT INTO Recenzii VALUES (12, 8, 13, 4, 'Pian upright excelent, ton foarte bun si echilibrat.', DATE '2026-06-14');
INSERT INTO Recenzii VALUES (13, 3, 14, 5, 'Sunet spectaculos, un pian de concert extraordinar.', DATE '2026-06-16');
INSERT INTO Recenzii VALUES (14, 5, 8, 4, 'Vioara buna pentru studiu, raport calitate-pret foarte bun.', DATE '2026-06-18');
--Favorite
INSERT INTO FAVORITE VALUES (11, 1, SYSDATE);
INSERT INTO FAVORITE VALUES (11, 4, SYSDATE);
INSERT INTO FAVORITE VALUES (12, 2, SYSDATE);
INSERT INTO FAVORITE VALUES (12, 7, SYSDATE);
INSERT INTO FAVORITE VALUES (13, 3, SYSDATE);
INSERT INTO FAVORITE VALUES (13, 6, SYSDATE);
INSERT INTO FAVORITE VALUES (1, 5, SYSDATE);
INSERT INTO FAVORITE VALUES (2, 8, SYSDATE);
INSERT INTO FAVORITE VALUES (3, 9, SYSDATE);
INSERT INTO FAVORITE VALUES (4, 10, SYSDATE);
INSERT INTO FAVORITE VALUES (5, 11, SYSDATE);
INSERT INTO FAVORITE VALUES (6, 12, SYSDATE);

--Angajati
-- Consultanți (vânzări / magazin)
-- Consultanți (vânzări)
INSERT INTO Angajati VALUES (1, 'Petrescu', 'Adrian', 'Consultant');
INSERT INTO Angajati VALUES (2, 'Luca', 'Elena', 'Consultant');
INSERT INTO Angajati VALUES (3, 'Vasilescu', 'Radu', 'Consultant');
INSERT INTO Angajati VALUES (4, 'Hoffmann', 'Daniel', 'Consultant');
INSERT INTO Angajati VALUES (5, 'Pop', 'Mihai', 'Consultant');

-- Tehnicieni (reparații instrumente)
INSERT INTO Angajati VALUES (6, 'Barbu', 'Mihai', 'Tehnician');
INSERT INTO Angajati VALUES (7, 'Stanescu', 'Ioana', 'Tehnician');
INSERT INTO Angajati VALUES (8, 'Neagu', 'Alexandru', 'Tehnician');
INSERT INTO Angajati VALUES (9, 'Kovacs', 'Peter', 'Tehnician');
INSERT INTO Angajati VALUES (10, 'Dobre', 'Maria', 'Tehnician');

-- Șoferi (livrare)
INSERT INTO Angajati VALUES (11, 'Marinescu', 'Florin', 'Sofer');
INSERT INTO Angajati VALUES (12, 'Iacob', 'George', 'Sofer');
INSERT INTO Angajati VALUES (13, 'Ocos', 'Catalin', 'Sofer');
INSERT INTO Angajati VALUES (14, 'Dragomir', 'Vlad', 'Sofer');
INSERT INTO Angajati VALUES (15, 'Balan', 'Florin', 'Sofer');

--Consulatanti
INSERT INTO Consultant VALUES (1, 'Vanzari magazin');
INSERT INTO Consultant VALUES (2, 'Vanzari magazin');
INSERT INTO Consultant VALUES (3, 'Vanzari magazin');
INSERT INTO Consultant VALUES (4, 'Suport magazin');
INSERT INTO Consultant VALUES (5, 'Suport magazin');

--Tehnicieni
INSERT INTO Tehnician VALUES (6, 'Reparatii clape');
INSERT INTO Tehnician VALUES (7, 'Reparatii coarde');
INSERT INTO Tehnician VALUES (8, 'Reparatii tobe');
INSERT INTO Tehnician VALUES (9, 'Reparatii suflatori');
INSERT INTO Tehnician VALUES (10, 'Reparatii electronice');

--Soferi
INSERT INTO Sofer VALUES (11, 'Livrare');
INSERT INTO Sofer VALUES (12, 'Livrare');
INSERT INTO Sofer VALUES (13, 'Livrare');
INSERT INTO Sofer VALUES (14, 'Livrare');
INSERT INTO Sofer VALUES (15, 'Livrare');

--Servicii reparatie
INSERT INTO Servicii_Reparatii VALUES 
(1, 6, 13, 'Clape blocate si intretinere mecanism', 500, 'Finalizat', DATE '2026-05-05');
INSERT INTO Servicii_Reparatii VALUES 
(2, 7, 5, 'Schimb corzi si reglaj sunet', 150, 'Finalizat', DATE '2026-05-10');
INSERT INTO Servicii_Reparatii VALUES 
(3, 8, 3, 'Defect pedala bass drum', 300, 'In lucru', DATE '2026-05-12');
INSERT INTO Servicii_Reparatii VALUES 
(4, 9, 6, 'Probleme la sistemul de suflat', 200, 'Finalizat', DATE '2026-05-14');
INSERT INTO Servicii_Reparatii VALUES 
(5, 10, 1, 'Recalibrare sunet si mecanica pian', 800, 'In asteptare', DATE '2026-05-15');
INSERT INTO Servicii_Reparatii VALUES 
(6, 7, 7, 'Schimb cheite si ajustare viori', 250, 'Finalizat', DATE '2026-05-18');
INSERT INTO Servicii_Reparatii VALUES 
(7, 6, 2, 'Probleme afisaj si taste digitale', 400, 'In lucru', DATE '2026-05-20');
INSERT INTO Servicii_Reparatii VALUES 
(8, 8, 11, 'Fisura in corpul violoncelului', 350, 'Finalizat', DATE '2026-05-22');
INSERT INTO Servicii_Reparatii VALUES 
(9, 9, 12, 'Blocaj la mecanism flaut', 180, 'Finalizat', DATE '2026-05-25');
INSERT INTO Servicii_Reparatii VALUES 
(10, 10, 14, 'Reglaj complet pian de concert', 1200, 'In lucru', DATE '2026-06-01');


--Comenzi
INSERT INTO Comenzi VALUES (101, TO_DATE('2026-04-24','YYYY-MM-DD'), 1, 1, 12);
INSERT INTO Comenzi VALUES (102, TO_DATE('2026-04-25','YYYY-MM-DD'), 2, 2, 3);
INSERT INTO Comenzi VALUES (103, TO_DATE('2026-06-23','YYYY-MM-DD'), 3, 3, 13);
INSERT INTO Comenzi VALUES (104, TO_DATE('2026-04-26','YYYY-MM-DD'), 4, 4, 14);
INSERT INTO Comenzi VALUES (105, TO_DATE('2026-05-01','YYYY-MM-DD'), 5, 5, 15);
INSERT INTO Comenzi VALUES (106, TO_DATE('2026-04-27','YYYY-MM-DD'), 6, 1, 15);
INSERT INTO Comenzi VALUES (107, TO_DATE('2026-06-08','YYYY-MM-DD'), 7, 2, 7);
INSERT INTO Comenzi VALUES (108, TO_DATE('2026-04-28','YYYY-MM-DD'), 8, 3, 8);
INSERT INTO Comenzi VALUES (109, TO_DATE('2026-04-28','YYYY-MM-DD'), 9, 4, 9);
INSERT INTO Comenzi VALUES (110, TO_DATE('2026-06-21','YYYY-MM-DD'), 10, 5, 10);
INSERT INTO Comenzi values (111, to_date('2026-06-10','yyyy-mm-dd'), 11, 1, 12);
INSERT INTO Comenzi values (112, to_date('2026-06-12','yyyy-mm-dd'), 13, 2, 3);

--Livrari
INSERT INTO Livrari VALUES (1, 101, 11, 1, TO_DATE('2026-05-01','YYYY-MM-DD'), 'Livrat');
INSERT INTO Livrari VALUES (2, 102, 12, 2, TO_DATE('2026-05-02','YYYY-MM-DD'), 'Livrat');
INSERT INTO Livrari VALUES (3, 103, 13, 3, TO_DATE('2026-06-30','YYYY-MM-DD'), 'In curs');
INSERT INTO Livrari VALUES (4, 104, 14, 4, TO_DATE('2026-05-03','YYYY-MM-DD'), 'Livrat');
INSERT INTO Livrari VALUES (5, 105, 15, 5, TO_DATE('2026-05-08','YYYY-MM-DD'), 'Returnat');
INSERT INTO Livrari VALUES (6, 106, 11, 6, TO_DATE('2026-05-04','YYYY-MM-DD'), 'Livrat');
INSERT INTO Livrari VALUES (7, 107, 12, 7, TO_DATE('2026-06-15','YYYY-MM-DD'), 'In curs');
INSERT INTO Livrari VALUES (8, 108, 13, 8, TO_DATE('2026-05-05','YYYY-MM-DD'), 'Livrat');
INSERT INTO Livrari VALUES (9, 109, 14, 9, TO_DATE('2026-05-05','YYYY-MM-DD'), 'Anulat');
INSERT INTO Livrari VALUES (10, 110, 15, 10, TO_DATE('2026-06-28','YYYY-MM-DD'), 'In curs');
INSERT INTO LIVRARI VALUES (11, 111, 11, 1, TO_DATE('2026-06-09','YYYY-MM-DD'), 'Livrat');
INSERT INTO LIVRARI VALUES (12, 112, 12, 2, TO_DATE('2026-06-14','YYYY-MM-DD'), 'In curs');

SELECT * FROM Furnizori ORDER BY ID_Furnizor;


--Detalii Comanda
INSERT INTO Detalii_Comanda VALUES (101, 1, 1, 45000);
INSERT INTO Detalii_Comanda VALUES (101, 4, 2, 800);
INSERT INTO Detalii_Comanda VALUES (102, 2, 1, 2800);
INSERT INTO Detalii_Comanda VALUES (102, 12, 2, 1200);
INSERT INTO Detalii_Comanda VALUES (103, 3, 1, 7000);
INSERT INTO Detalii_Comanda VALUES (103, 6, 1, 4000);
INSERT INTO Detalii_Comanda VALUES (104, 5, 1, 4500);
INSERT INTO Detalii_Comanda VALUES (104, 9, 1, 4200);
INSERT INTO Detalii_Comanda VALUES (105, 7, 1, 12000);
INSERT INTO Detalii_Comanda VALUES (105, 8, 2, 900);
INSERT INTO Detalii_Comanda VALUES (106, 10, 1, 4800);
INSERT INTO Detalii_Comanda VALUES (106, 11, 1, 3500);
INSERT INTO Detalii_Comanda VALUES (107, 13, 1, 18000);
INSERT INTO Detalii_Comanda VALUES (107, 14, 1, 95000);
INSERT INTO Detalii_Comanda VALUES (108, 4, 3, 800);
INSERT INTO Detalii_Comanda VALUES (108, 2, 1, 2800);
INSERT INTO Detalii_Comanda VALUES (110, 6, 1, 4000);
INSERT INTO DETALII_COMANDA VALUES (111, 1, 1, 45000);
INSERT INTO DETALII_COMANDA VALUES (112, 4, 2, 800);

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


-- Stergere tabele copil -> parinte (pentru a evita erori FK)

-- DROP TABLE Detalii_Comanda;
-- DROP TABLE Livrari;
-- DROP TABLE Comenzi;

-- DROP TABLE Servicii_Reparatii;

-- DROP TABLE Sofer;
-- DROP TABLE Tehnician;
-- DROP TABLE Consultant;
-- DROP TABLE Angajati;

-- DROP TABLE Favorite;
-- DROP TABLE Recenzii;

-- DROP TABLE Produse_Promotii;
-- DROP TABLE Promotii;

-- DROP TABLE Produse;

-- DROP TABLE Furnizori;
-- DROP TABLE Categorii;

-- DROP TABLE Clienti;

-- DROP TABLE Locatii;

-- -- Optional: stergere secventa
-- DROP SEQUENCE seq_clienti;
-- ALTER TABLE locatii ADD (
--     coloana_cu_check INT,            -- virgulă: urmează a doua coloană
--     coloana_simpla   VARCHAR2(50),   -- virgulă: urmează constrângerea
--     CONSTRAINT chk_nume CHECK (coloana_cu_check > 0) -- nu mai punem virgulă fiind ultimul element
-- );



commit;