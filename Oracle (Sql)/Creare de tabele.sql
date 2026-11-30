


--Cerinta 11

--Locatii
CREATE TABLE Locatii (
    ID_Locatie INT PRIMARY KEY,
    Nume_Locatie VARCHAR(100),
    Adresa VARCHAR(255),
    Oras VARCHAR(50)
);

ALTER TABLE Locatii 
MODIFY (
    Nume_Locatie VARCHAR2(100) NOT NULL,
    Oras VARCHAR2(50) NOT NULL
);
ALTER TABLE Locatii 
ADD (Tara VARCHAR2(50) NOT NULL);

--Categorii
CREATE TABLE Categorii (
    ID_Categorie INT PRIMARY KEY,
    Nume_Categorie VARCHAR(50) NOT NULL
);

--Clienti
CREATE TABLE Clienti (
    ID_Client INT PRIMARY KEY,
    Nume VARCHAR2(100) NOT NULL,
    Prenume VARCHAR2(100) NOT NULL,
    Email VARCHAR2(100) UNIQUE, 
    Telefon VARCHAR2(20)
);

--Promotii
CREATE TABLE Promotii (
    ID_Promotie INT PRIMARY KEY,
    Nume_Promotie VARCHAR2(100) NOT NULL,
    Discount_Procent NUMBER(5,2) NOT NULL,
    Data_Inceput DATE NOT NULL,
    Data_Sfarsit DATE NOT NULL,
    CONSTRAINT CHK_Promotie_Perioada CHECK (Data_Sfarsit >= Data_Inceput),
    CONSTRAINT CHK_Promotie_Discount CHECK (Discount_Procent BETWEEN 0 AND 100)
);

--Furnizori
CREATE TABLE Furnizori (
    ID_Furnizor INT PRIMARY KEY,
    Nume_Furnizor VARCHAR(100) not null,
    Contact VARCHAR(100) not null,
    ID_Locatie INT,
    CONSTRAINT FK_Furnizori_Locatie FOREIGN KEY (ID_Locatie) REFERENCES Locatii(ID_Locatie)
);

--Produse
CREATE TABLE Produse (
    ID_Produs INT PRIMARY KEY,
    Nume_Produs VARCHAR(150) NOT NULL,
    Pret DECIMAL(10,2) not null,
    Stoc INT not null,
    ID_Categorie INT not null,
    ID_Furnizor INT not null,
    CONSTRAINT CHK_Pret_Pozitiv CHECK (Pret > 0),
    CONSTRAINT CHK_Stoc_Minim CHECK (Stoc >= 0),
    CONSTRAINT FK_Produse_Categorie FOREIGN KEY (ID_Categorie) REFERENCES Categorii(ID_Categorie),
    CONSTRAINT FK_Produse_Furnizor FOREIGN KEY (ID_Furnizor) REFERENCES Furnizori(ID_Furnizor)
);

--Produse Promotii
CREATE TABLE Produse_Promotii (
    ID_Produs    INT NOT NULL,
    ID_Promotie  INT NOT NULL,
    CONSTRAINT PK_Produse_Promotii PRIMARY KEY (ID_Produs, ID_Promotie),
    CONSTRAINT FK_PP_Produs FOREIGN KEY (ID_Produs) REFERENCES Produse(ID_Produs),
    CONSTRAINT FK_PP_Promotie FOREIGN KEY (ID_Promotie) REFERENCES Promotii(ID_Promotie)
);


--Recenzii
CREATE TABLE Recenzii (
    ID_Recenzie  INT,
    ID_Client INT NOT NULL,
    ID_Produs INT NOT NULL,
    Rating INT NOT NULL,
    Comentariu VARCHAR2(4000),
    Data_Recenzie DATE DEFAULT SYSDATE, 
    CONSTRAINT PK_Recenzii PRIMARY KEY (ID_Recenzie),
    CONSTRAINT CHK_Rating_Gama CHECK (Rating BETWEEN 1 AND 5),
    CONSTRAINT FK_Recenzii_Client FOREIGN KEY (ID_Client) REFERENCES Clienti(ID_Client),
    CONSTRAINT FK_Recenzii_Produs FOREIGN KEY (ID_Produs) REFERENCES Produse(ID_Produs)
);

--Favorite
CREATE TABLE Favorite (
    ID_Client INT,
    ID_Produs INT,
    Data_Adaugare DATE DEFAULT SYSDATE,
    PRIMARY KEY (ID_Client, ID_Produs),
    CONSTRAINT FK_Fav_Client FOREIGN KEY (ID_Client) REFERENCES Clienti(ID_Client),
    CONSTRAINT FK_Fav_Produs FOREIGN KEY (ID_Produs) REFERENCES Produse(ID_Produs)
);

--Angajati
CREATE TABLE Angajati (
    ID_Angajat INT PRIMARY KEY,
    Nume VARCHAR2(50) NOT NULL,
    Prenume VARCHAR2(50) NOT NULL,
    Tip_Angajat VARCHAR2(20) NOT NULL,
    CONSTRAINT CHK_Tip CHECK (Tip_Angajat IN ('Consultant', 'Tehnician', 'Sofer'))
);

--Tehnician
CREATE TABLE Tehnician (
    ID_Angajat INT PRIMARY KEY,
    Specializare VARCHAR(50) not null,
    CONSTRAINT FK_Tehnician_Angajat FOREIGN KEY (ID_Angajat) REFERENCES Angajati(ID_Angajat)
);

--Consultant
CREATE TABLE Consultant (
    ID_Angajat INT PRIMARY KEY,
    Expertiza_Instrumente VARCHAR(50),
    CONSTRAINT FK_Consultant_Angajat FOREIGN KEY (ID_Angajat) REFERENCES Angajati(ID_Angajat)
);

--Sofer
CREATE TABLE Sofer (
    ID_Angajat INT PRIMARY KEY,
    Nr_Permis VARCHAR(20),
    CONSTRAINT FK_Sofer_Angajat FOREIGN KEY (ID_Angajat) REFERENCES Angajati(ID_Angajat)
);

--Livrari
CREATE TABLE Livrari (
    ID_Livrare INT PRIMARY KEY,
    ID_Comanda INT UNIQUE, 
    ID_Angajat INT, 
    ID_Locatie INT,
    Data_Livrare DATE,
    Status VARCHAR(20),
    CONSTRAINT FK_Livrari_Sofer FOREIGN KEY (ID_Angajat) REFERENCES Sofer(ID_Angajat),
    CONSTRAINT FK_Livrari_Locatie FOREIGN KEY (ID_Locatie) REFERENCES Locatii(ID_Locatie),
    CONSTRAINT CHK_Status_Livrare CHECK (Status IN ('In curs', 'Livrat', 'Anulat', 'Returnat'))
);
ALTER TABLE Livrari
ADD CONSTRAINT FK_Livrari_Comanda 
FOREIGN KEY (ID_Comanda) REFERENCES Comenzi(ID_Comanda);
--Comenzi
CREATE TABLE Comenzi (
    ID_Comanda INT PRIMARY KEY,
    Data_Comanda DATE,
    ID_Client INT,
    ID_Angajat INT, 
    ID_Locatie INT,
    CONSTRAINT FK_Comenzi_Client FOREIGN KEY (ID_Client) REFERENCES Clienti(ID_Client),
    CONSTRAINT FK_Comenzi_Consultant FOREIGN KEY (ID_Angajat) REFERENCES Consultant(ID_Angajat),
    CONSTRAINT FK_Comenzi_Locatie FOREIGN KEY (ID_Locatie) REFERENCES Locatii(ID_Locatie)
);

--Servicii_Reparatii
CREATE TABLE Servicii_Reparatii (
    ID_Reparatie       INT PRIMARY KEY,
    ID_Angajat         INT NOT NULL, 
    ID_Produs          INT NOT NULL,
    Descriere_Problema VARCHAR2(1000), 
    Cost_Reparatie     NUMBER(10,2) DEFAULT 0,
    Status_Reparatie   VARCHAR2(20) DEFAULT 'In asteptare',
    Data_Inregistrare  DATE DEFAULT SYSDATE,
    CONSTRAINT FK_Rep_Tehnician FOREIGN KEY (ID_Angajat) REFERENCES Tehnician(ID_Angajat),
    CONSTRAINT FK_Rep_Produs FOREIGN KEY (ID_Produs) REFERENCES Produse(ID_Produs),
    CONSTRAINT CHK_Status_Rep CHECK (Status_Reparatie IN ('In asteptare', 'In lucru', 'Finalizat', 'Ireparabil'))
);

--Detalii_Comanda
CREATE TABLE Detalii_Comanda (
    ID_Comanda  INT,
    ID_Produs   INT,
    Cantitate   INT NOT NULL CHECK (Cantitate > 0),
    Pret_Unitar NUMBER(10,2) NOT NULL,
    PRIMARY KEY (ID_Comanda, ID_Produs),
    CONSTRAINT FK_DC_Comanda FOREIGN KEY (ID_Comanda) REFERENCES Comenzi(ID_Comanda),
    CONSTRAINT FK_DC_Produs FOREIGN KEY (ID_Produs) REFERENCES Produse(ID_Produs)
);



commit;


-- create table NG as select * from employees;

-- select * from NG;

-- select max(employee_id) from employees;

-- insert into NG(employee_id, last_name, first_name)
-- values(207, 'Ghiura', 'Natanael');

-- -- constrangere not null pentru email

-- insert into NG(employee_id, last_name, first_name, email, hire_date, job_id)
-- values(207, 'Ghiura', 'Natanael', 'gn@unibuc.ro', to_date('01/01/2026', 'dd/mm/yyyy'), 'IT_PROG1');

-- --constrangere FK
-- --cheia externa trebuie sa contina valoarea inregistrata pt cheia primara a unei linii

-- insert into employees(employee_id, last_name, first_name, email, hire_date, job_id)
-- values(207, 'Ghiura', 'Natanael', 'gn@unibuc.ro', to_date('01/01/2026', 'dd/mm/yyyy'), 'IT_PROG1');

-- --constrangere pk
-- insert into employees(employee_id, last_name, first_name, email, hire_date, job_id)
-- values(206, 'Ghiura', 'Natanael', 'gn@unibuc.ro', to_date('01/01/2026', 'dd/mm/yyyy'), 'IT_PROG1');

-- --putem crea tabelele doar cu lista de coloane si tipul de date
-- --sau: putem adauga constrangeri in momentul in care cream tabele

-- rollback;

-- alter table NG
-- add constraint pk_NG primary key (employee_id);

-- insert into employees(employee_id, last_name, first_name, email, hire_date, job_id)
-- values(205, 'Ghiura', 'Natanael', 'gn@unibuc.ro', to_date('01/01/2026', 'dd/mm/yyyy'), 'IT_PROG1');


-- create table jobs_id as select* from jobs;

-- alter table jobs_id
-- add constraint pk_jobs_ng primary key(job_id);

-- delete NG where job_id not in (select job_id from jobs_id);

-- alter table NG
-- add constraint fk_NG foreign key (job_id) references jobs_id(job_id);


-- alter table NG
-- add constraint u_email_ng unique (email);

-- alter table NG
-- add constraint u_email_ng check (salary>2000);

-- alter table NG
-- modify job_id null;

-- alter table NG
-- modify job_id not null;

-- --cate sageti avem, atate fk-uri trebuie sa existe

-- --adaugati pk in departments si fk in employees

-- alter table departments
-- add constraint pk_departments primary key (department_id);

-- alter table employees
-- add constraint fk_emp_dept
-- foreign key (department_id)
-- references departments(department_id);



-- CREATE TABLE obiectiv_turistic (
--     id_obiectiv NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
--     nume VARCHAR2(255) NOT NULL,
--     descriere VARCHAR2(255),
--     adresa VARCHAR2(255),
--     oras VARCHAR2(100),
--     tip_obiectiv VARCHAR2(100),
--     medie_rating number(5,2),
--     CONSTRAINT u_obiectiv UNIQUE(nume) 
-- );

-- CREATE TABLE parc_ng (
--     id_obiectiv NUMBER PRIMARY KEY,
--     suprafata NUMBER,
--     tip_vegetatie VARCHAR2(255),
--     facilitati VARCHAR2(255),
--     FOREIGN KEY (id_obiectiv) 
--      REFERENCES obiectiv_turistic_ng(id_obiectiv)
-- );

-- select *  from user_constraints
-- where upper(table_name)='PARC_NG';

-- CREATE TABLE fotografii_obiectiv_ng (
--     id_obiectiv NUMBER,
--     id_fotografie NUMBER GENERATED BY DEFAULT AS IDENTITY,
--     url_fotografie VARCHAR2(255) NOT NULL,
--     descriere_fotografie CLOB,
--     data_incarcare DATE,
--     PRIMARY KEY (id_obiectiv, id_fotografie),
--     FOREIGN KEY (id_obiectiv) 
--       REFERENCES obiectiv_turistic(id_obiectiv)
-- );

-- CREATE TABLE UTILIZATOR (
--     id_utilizator NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
--     nume_user VARCHAR2(50) UNIQUE NOT NULL,
--     email VARCHAR2(255) UNIQUE NOT NULL,
--     parola VARCHAR2(255) NOT NULL,
--     data_inregistrare DATE DEFAULT sysdate,
--     CONSTRAINT ck_utilizator1 CHECK (length(parola) >7) 
-- );

-- CREATE TABLE rating (
--     id_utilizator NUMBER,
--     id_obiectiv NUMBER,
--     rating NUMBER,
--     comentariu VARCHAR2(255),   
--     data_rating DATE,
--     PRIMARY KEY (id_utilizator, id_obiectiv),
--     FOREIGN KEY (id_utilizator) 
--      REFERENCES utilizator(id_utilizator),
--     FOREIGN KEY (id_obiectiv) 
--      REFERENCES obiectiv_turistic(id_obiectiv)
-- );

-- CREATE TABLE program_ng (
--     id_program NUMBER default program_seq_ng.nextval,
--     id_obiectiv NUMBER,
--     zi varchar2(20),
--     ora_deschidere varchar2(8),
--     ora_inchidere varchar2(8),
--     tarif NUMBER,
--     PRIMARY KEY ( id_obiectiv, id_program)
-- );

