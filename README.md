# Oracle SQL vs MongoDB NoSQL – Music Store

## 1. Descrierea proiectului

Proiectul urmărește proiectarea, implementarea și compararea a două soluții de gestiune a bazelor de date pentru o aplicație de tip magazin de instrumente muzicale (*Music Store*): o bază de date relațională, realizată în Oracle SQL, și o bază de date documentară, realizată în MongoDB.

Scopul este evidențierea diferențelor dintre modelul relațional și cel NoSQL din perspectiva structurii datelor, operațiilor de interogare, tranzacțiilor, performanței și posibilităților de scalare.

> [!NOTE]
> Documentația detaliată a proiectului, incluzând etapele de proiectare și implementare, explicațiile tehnice, experimentele realizate și analiza rezultatelor, poate fi consultată în [documentul PDF al proiectului](Proiect%20BDNV_Ghiura_Natanael_311.pdf).

## 2. Tehnologii utilizate

- **Oracle Database 21c Express Edition** – implementarea bazei de date relaționale.
- **MongoDB** – implementarea bazei de date documentare.
- **Docker și Docker Compose** – rularea bazelor de date în containere.
- **MongoDB Compass** – administrarea și inspectarea colecțiilor.
- **MongoDB for VS Code** – executarea scripturilor MongoDB Playground.
- **SQL / PL/SQL** – definirea structurii relaționale și interogarea datelor.
- **JavaScript pentru MongoDB** – inserarea, actualizarea, interogarea și agregarea documentelor.
- **Python** – utilizat pentru experimentele și analizele asociate proiectului.
- **Git / GitHub** – versionarea și gestionarea codului sursă.

## 3. Structura proiectului

```text
Proiect_BD_Magazin_de_instrumente/
│
├── Demonstratii video/
│
├── Diagrame/
│   ├── Mongo/
│   └── Sql/
│
├── Embeddings/
│
├── MongoDB (NoSql)/
│   ├── mongo/
│   │   ├── data/
│   │   └── docker-compose.yml
│   │
│   ├── CAP_ACID.mongodb.js
│   ├── Insert_data_mongo.mongodb.js
│   ├── Interogari_Mongo_Comparative.mongodb.js
│   ├── playground-1.mongodb.js
│   ├── README.md
│   ├── Replicare si distribuire.mongodb.js
│   └── Schema_Mongo.mongodb.js
│
├── Oracle (Sql)/
│   ├── CAP_ACID.sql
│   ├── Creare de tabele.sql
│   ├── Inserturi.sql
│   ├── Interogari_Oracle_Comparative.sql
│   ├── Isolation Levels - T1.sql
│   ├── Isolation Levels - T2.sql
│   └── Replicare si distribuire.sql
│
├── Results/
│
├── .gitignore
└── documentatia proiectului
```

## 4. Implementare

### 4.1. Oracle SQL

Implementarea relațională utilizează tabele distincte, relații între entități și constrângeri de integritate. Au fost definite chei primare și externe, constrângeri `CHECK`, `NOT NULL` și `UNIQUE`, precum și relații de tip unu-la-mai-mulți și mulți-la-mulți.

Scripturile SQL acoperă:
- Crearea tabelelor și definirea relațiilor.
- Inserarea datelor de test.
- Interogări simple și complexe.
- Analiza proprietăților ACID.
- Testarea nivelurilor de izolare.
- Analiza replicării, distribuirii și a planurilor de execuție.

### 4.2. MongoDB NoSQL

Implementarea documentară utilizează colecții și documente BSON, prin încorporarea (*embedding*) și referințierea datelor, în funcție de relațiile dintre entități și necesitățile aplicației.

Baza de date utilizată este `music_store`, care conține colecții precum `locatii`, `categorii`, `clienti`, `furnizori`, `produse`, `angajati`, `recenzii`, `comenzi` și `servicii_reparatii`.

Scripturile MongoDB acoperă:
- Definirea structurii colecțiilor.
- Inserarea documentelor.
- Interogări și operații de agregare.
- Analiza proprietăților ACID.
- Testarea consistenței și a nivelurilor de izolare.
- Analiza mecanismelor de replicare și distribuire.

## 5. Utilizarea MongoDB

### 5.1. Utilizarea Docker

Mediul MongoDB este containerizat prin intermediul Docker Compose. Fișierul `docker-compose.yml` definește configurația instanței MongoDB, accesibilă local prin portul `27017`.

Containerul utilizat în proiect este `some-mongo`, iar baza de date este `music_store`.

**Pornirea mediului:**

```bash
docker compose -f "MongoDB (NoSql)/mongo/docker-compose.yml" up -d
```

Pentru oprirea containerului:

```bash
docker stop some-mongo
```

### 5.2. Executarea scripturilor MongoDB Playground

Fișierele `.mongodb.js` sunt scripturi MongoDB Playground, executate prin extensia **MongoDB for VS Code**.

Pentru rulare:
1. Instalați extensia MongoDB for VS Code.
2. Configurați o conexiune la instanța locală MongoDB (`mongodb://localhost:27017`).
3. Deschideți scriptul dorit.
4. Selectați conexiunea corespunzătoare și executați scriptul folosind butonul **Run Playground**.

Pentru selectarea bazei de date se utilizează:

```javascript
use("music_store");
```

### 5.3. Organizarea scripturilor MongoDB

| Fișier | Descriere |
|---|---|
| `Schema_Mongo.mongodb.js` | Definirea și organizarea structurii colecțiilor. |
| `Insert_data_mongo.mongodb.js` | Inserarea datelor de test în colecțiile bazei de date. |
| `Interogari_Mongo_Comparative.mongodb.js` | Interogări și agregări utilizate în comparația cu Oracle SQL. |
| `CAP_ACID.mongodb.js` | Experimente privind proprietățile ACID în MongoDB. |
| `playground-1.mongodb.js` | Script de lucru și testare MongoDB Playground. |
| `Replicare si distribuire.mongodb.js` | Verificarea configurației instanței, analiza colecțiilor, a planului de execuție și testarea opțiunilor `writeConcern`. |

### 5.4. Operații CRUD și agregări

Operațiile asupra documentelor MongoDB sunt realizate prin metode specifice:

- **Create:** `insertOne()` și `insertMany()` pentru inserarea documentelor.
- **Read:** `find()` și `aggregate()` pentru interogarea și prelucrarea datelor.
- **Update:** `updateOne()` și `updateMany()` pentru modificarea documentelor.
- **Delete:** `deleteOne()` și `deleteMany()` pentru ștergerea documentelor.

Pipeline-urile de agregare permit realizarea unor operații complexe prin etape precum:
- `$match` – filtrarea documentelor.
- `$lookup` – asocierea datelor din colecții diferite, similară operației `JOIN` din SQL.
- `$unwind` – separarea elementelor unui array.
- `$group` – gruparea și calcularea valorilor agregate.
- `$project` – selectarea și transformarea câmpurilor.
- `$sort` – sortarea rezultatelor.

## 6. Testare și evaluare comparativă

Proiectul include experimente pentru următoarele aspecte:

- **Modelarea datelor:** structură relațională versus structură documentară.
- **Interogări:** operații simple, interogări complexe și agregări.
- **Performanță:** măsurarea timpilor de execuție și compararea rezultatelor.
- **ACID:** analiza atomicității, consistenței, izolării și durabilității.
- **Isolation Levels:** investigarea comportamentului tranzacțiilor concurente.
- **Replicare și distribuire:** analiza mecanismelor disponibile în Oracle și MongoDB și verificarea configurațiilor locale.

Rezultatele experimentelor și reprezentările grafice sunt organizate în directorul `Results/`.

## 7. Mediul de execuție

Bazele de date au fost rulate local, în containere Docker:

| Sistem | Container | Imagine | Port |
|---|---|---|---|
| MongoDB | `some-mongo` | `mongo` | 27017 |
| Oracle | `oracle-db` | `gvenzl/oracle-xe` | 1521 |

Ambele sisteme au fost utilizate în configurații locale de tip *standalone*. Mecanismele avansate de replicare și distribuire au fost analizate separat, ținând cont de limitările ediției Oracle XE și de configurația MongoDB utilizată.

## 8. Documentație și rezultate

- `Diagrame/` – diagramele modelelor de date Oracle și MongoDB.
- `Embeddings/` – materiale și experimente asociate reprezentărilor vectoriale.
- `Results/` – rezultate experimentale, grafice și comparații.
- `Demonstratii video/`

- [Interogări MongoDB, replicare și distribuire](<Demonstratii video/Interogari_Mongo_Replicare_Distribuire.mp4>)
- [Interogări Oracle SQL](<Demonstratii video/Interogari_Sql.mp4>)
- [Replicare, distribuire și Isolation Levels](<Demonstratii video/Replicare_Distirbuire_Isolation_Levels.mp4>)
- [Crearea tabelelor și proprietățile ACID](<Demonstratii video/Tabele & CAP_ACID.mp4>)


## 9. Concluzie

Proiectul evidențiază diferențele dintre bazele de date relaționale și cele documentare, atât la nivelul modelării și interogării datelor, cât și din perspectiva tranzacțiilor, performanței și scalabilității.

Implementările Oracle SQL și MongoDB permit compararea practică a celor două abordări în cadrul aceleiași aplicații, evidențiind avantajele și limitările fiecărui sistem.