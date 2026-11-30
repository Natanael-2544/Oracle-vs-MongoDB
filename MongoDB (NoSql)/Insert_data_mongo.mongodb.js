// Selectarea bazei de date
const dbMusic = db.getSiblingDB("music_store");

// Ștergerea colecțiilor existente pentru a reface curat datele
dbMusic.locatii.drop();
dbMusic.categorii.drop();
dbMusic.clienti.drop();
dbMusic.furnizori.drop();
dbMusic.produse.drop();
dbMusic.promotii.drop();
dbMusic.produse_promotii.drop();
dbMusic.recenzii.drop();
dbMusic.angajati.drop();
dbMusic.servicii_reparatii.drop();
dbMusic.comenzi.drop();

// ==========================================
// 1. LOCATII
// ==========================================
dbMusic.locatii.insertMany([
    { ID_Locatie: 1, Nume_Locatie: 'Magazin Muzica', Adresa: 'Str. Victoriei 10', Oras: 'Bucuresti', Tara: 'Romania' },
    { ID_Locatie: 2, Nume_Locatie: 'Depozit Nord', Adresa: 'Str. Fabricii 5', Oras: 'Cluj', Tara: 'Romania' },
    { ID_Locatie: 3, Nume_Locatie: 'Showroom Vest', Adresa: 'Str. Libertatii 20', Oras: 'Oradea', Tara: 'Romania' },
    { ID_Locatie: 4, Nume_Locatie: 'Magazin Est', Adresa: 'Str. Unirii 15', Oras: 'Iasi', Tara: 'Romania' },
    { ID_Locatie: 5, Nume_Locatie: 'Magazin Muzica', Adresa: 'Str. Independentei 10', Oras: 'Braila', Tara: 'Romania' },
    { ID_Locatie: 6, Nume_Locatie: 'Vienna Instrument Hub', Adresa: 'Karntner Strasse 75', Oras: 'Viena', Tara: 'Austria' },
    { ID_Locatie: 7, Nume_Locatie: 'Music Store Frankfurt', Adresa: 'Zeil 50', Oras: 'Frankfurt', Tara: 'Germania' },
    { ID_Locatie: 8, Nume_Locatie: 'Vienna Music Shop', Adresa: 'Mariahilfer Strasse 120', Oras: 'Viena', Tara: 'Austria' },
    { ID_Locatie: 9, Nume_Locatie: 'Tokyo Sound Center', Adresa: 'Shibuya 2-21', Oras: 'Tokyo', Tara: 'Japonia' },
    { ID_Locatie: 10, Nume_Locatie: 'Paris Music Boutique', Adresa: 'Rue de Rivoli 45', Oras: 'Paris', Tara: 'Franta' },
    { ID_Locatie: 11, Nume_Locatie: 'Osaka Music Center', Adresa: 'Namba 3-10', Oras: 'Osaka', Tara: 'Japonia' },
    { ID_Locatie: 12, Nume_Locatie: 'Apartament Popescu', Adresa: 'Str. Dorobanti 45', Oras: 'Bucuresti', Tara: 'Romania' },
    { ID_Locatie: 13, Nume_Locatie: 'Casa Ionescu', Adresa: 'Str. Eroilor 12', Oras: 'Cluj-Napoca', Tara: 'Romania' },
    { ID_Locatie: 14, Nume_Locatie: 'Apartament Stan', Adresa: 'Str. Mihai Viteazu 8', Oras: 'Timisoara', Tara: 'Romania' },
    { ID_Locatie: 15, Nume_Locatie: 'Kovacs Residence', Adresa: 'Bajcsy-Zsilinszky út 22', Oras: 'Budapest', Tara: 'Ungaria' },
    { ID_Locatie: 16, Nume_Locatie: 'Nowak Apartment', Adresa: 'ul. Marszałkowska 30', Oras: 'Warszawa', Tara: 'Polonia' }
]);

// ==========================================
// 2. CATEGORII
// ==========================================
dbMusic.categorii.insertMany([
    { ID_Categorie: 1, Nume_Categorie: "Piane" },
    { ID_Categorie: 2, Nume_Categorie: "Tobe" },
    { ID_Categorie: 3, Nume_Categorie: "Chitare acustice" },
    { ID_Categorie: 4, Nume_Categorie: "Saxofoane" },
    { ID_Categorie: 5, Nume_Categorie: "Viori" },
    { ID_Categorie: 6, Nume_Categorie: "Chitare bass" },
    { ID_Categorie: 7, Nume_Categorie: "Violoncele" },
    { ID_Categorie: 8, Nume_Categorie: "Flaute" }
]);

// ==========================================
// 3. CLIENTI (Cu favorite embedded)
// ==========================================
dbMusic.clienti.insertMany([
    { ID_Client: 1, Nume: 'Ionescu', Prenume: 'Andrei', Email: 'andrei.ionescu@gmail.com', Telefon: '0711111111', favorite: [{ ID_Produs: 5, Data_Adaugare: new Date() }] },
    { ID_Client: 2, Nume: 'Ionescu', Prenume: 'Maria', Email: 'maria.ionescu@yahoo.com', Telefon: '0722222222', favorite: [{ ID_Produs: 8, Data_Adaugare: new Date() }] },
    { ID_Client: 3, Nume: 'Georgescu', Prenume: 'Vlad', Email: 'vlad.georgescu@gmail.com', Telefon: '0733333333', favorite: [{ ID_Produs: 9, Data_Adaugare: new Date() }] },
    { ID_Client: 4, Nume: 'Muller', Prenume: 'Christian', Email: 'christian.muller@gmail.com', Telefon: '0744444444', favorite: [{ ID_Produs: 10, Data_Adaugare: new Date() }] },
    { ID_Client: 5, Nume: 'Stan', Prenume: 'Alex', Email: 'alex.stan@yahoo.com', Telefon: '0755555555', favorite: [{ ID_Produs: 11, Data_Adaugare: new Date() }] },
    { ID_Client: 6, Nume: 'Selby', Prenume: 'Mark', Email: 'mark.selby@gmail.com', Telefon: '0766666666', favorite: [{ ID_Produs: 12, Data_Adaugare: new Date() }] },
    { ID_Client: 7, Nume: 'Matei', Prenume: 'Cristian', Email: 'cristian.matei@yahoo.com', Telefon: '0777777777', favorite: [{ ID_Produs: 2, Data_Adaugare: new Date() }, { ID_Produs: 7, Data_Adaugare: new Date() }] },
    { ID_Client: 8, Nume: 'Gheorghe', Prenume: 'Andrei', Email: 'andrei.gheorghe@gmail.com', Telefon: '0788888888', favorite: [{ ID_Produs: 3, Data_Adaugare: new Date() }, { ID_Produs: 8, Data_Adaugare: new Date() }] },
    { ID_Client: 9, Nume: 'Davis', Prenume: 'Steve', Email: 'steve.davis@yahoo.com', Telefon: '0799999999', favorite: [] },
    { ID_Client: 10, Nume: 'Allen', Prenume: 'Mark', Email: 'mark.allen@gmail.com', Telefon: '0700000000', favorite: [] },
    { ID_Client: 11, Nume: 'Popescu', Prenume: 'Ion', Email: 'ion.popescu@gmail.com', Telefon: '0712345678', favorite: [{ ID_Produs: 1, Data_Adaugare: new Date() }, { ID_Produs: 4, Data_Adaugare: new Date() }] },
    { ID_Client: 12, Nume: 'Dumitrescu', Prenume: 'Florin', Email: 'florin.dumitrescu@gmail.com', Telefon: '0723456789', favorite: [{ ID_Produs: 2, Data_Adaugare: new Date() }, { ID_Produs: 7, Data_Adaugare: new Date() }] },
    { ID_Client: 13, Nume: 'Jilihovschi', Prenume: 'Andrei', Email: 'andrei.jilihovschi@gmail.com', Telefon: '0734567890', favorite: [{ ID_Produs: 3, Data_Adaugare: new Date() }, { ID_Produs: 6, Data_Adaugare: new Date() }] }
]);

// ==========================================
// 4. FURNIZORI
// ==========================================
dbMusic.furnizori.insertMany([
    { ID_Furnizor: 1, Nume_Furnizor: 'Yamaha', Contact: 'contact@yamaha.com', ID_Locatie: 1 },
    { ID_Furnizor: 2, Nume_Furnizor: 'Fender', Contact: 'contact@fender.com', ID_Locatie: 1 },
    { ID_Furnizor: 3, Nume_Furnizor: 'Gibson', Contact: 'contact@gibson.com', ID_Locatie: 3 },
    { ID_Furnizor: 4, Nume_Furnizor: 'Roland', Contact: 'contact@roland.com', ID_Locatie: 3 },
    { ID_Furnizor: 5, Nume_Furnizor: 'Kawai', Contact: 'contact@kawai-global.com', ID_Locatie: 4 },
    { ID_Furnizor: 6, Nume_Furnizor: 'Korg', Contact: 'contact@korg.com', ID_Locatie: 5 },
    { ID_Furnizor: 7, Nume_Furnizor: 'Steinway Sons', Contact: 'contact@steinway.com', ID_Locatie: 6 },
    { ID_Furnizor: 8, Nume_Furnizor: 'Sennheiser', Contact: 'contact@sennheiser.com', ID_Locatie: 7 },
    { ID_Furnizor: 9, Nume_Furnizor: 'Casio', Contact: 'contact@casio.com', ID_Locatie: 9 },
    { ID_Furnizor: 10, Nume_Furnizor: 'Buffet Crampon', Contact: 'contact@buffetcrampon.com', ID_Locatie: 10 }
]);

// ==========================================
// 5. PRODUSE (Cu promoții embeduite direct)
// ==========================================
dbMusic.produse.insertMany([
    { 
        ID_Produs: 1, Nume_Produs: 'Pian cu coada Yamaha C3', Pret: 45000, Stoc: 3, ID_Categorie: 1, ID_Furnizor: 1,
        promotii: [
            { ID_Promotie: 4, Nume_Promotie: 'Black Friday Instrumente', Discount_Procent: 35, Data_Inceput: new Date('2026-11-20'), Data_Sfarsit: new Date('2026-11-30') }
        ]
    },
    { 
        ID_Produs: 2, Nume_Produs: 'Pian digital Kawai ES120', Pret: 2800, Stoc: 6, ID_Categorie: 1, ID_Furnizor: 5,
        promotii: [
            { ID_Promotie: 2, Nume_Promotie: 'Reducere de vara', Discount_Procent: 15, Data_Inceput: new Date('2026-06-01'), Data_Sfarsit: new Date('2026-06-30') },
            { ID_Promotie: 5, Nume_Promotie: 'Craciun Muzical', Discount_Procent: 20, Data_Inceput: new Date('2026-12-01'), Data_Sfarsit: new Date('2026-12-25') }
        ]
    },
    { 
        ID_Produs: 3, Nume_Produs: 'Set tobe electronice Roland TD-17', Pret: 7000, Stoc: 4, ID_Categorie: 2, ID_Furnizor: 4,
        promotii: []
    },
    { 
        ID_Produs: 4, Nume_Produs: 'Chitara acustica Yamaha F310', Pret: 800, Stoc: 15, ID_Categorie: 3, ID_Furnizor: 1,
        promotii: [
            { ID_Promotie: 3, Nume_Promotie: 'Inapoi la scoala de muzica', Discount_Procent: 12, Data_Inceput: new Date('2026-09-01'), Data_Sfarsit: new Date('2026-09-20') },
            { ID_Promotie: 6, Nume_Promotie: 'Anul Nou Sound Fest', Discount_Procent: 18, Data_Inceput: new Date('2026-12-26'), Data_Sfarsit: new Date('2027-01-05') }
        ]
    },
    { 
        ID_Produs: 5, Nume_Produs: 'Chitara acustica Gibson J-45', Pret: 4500, Stoc: 6, ID_Categorie: 3, ID_Furnizor: 3,
        promotii: [
            { ID_Promotie: 1, Nume_Promotie: 'Reducere de primavara', Discount_Procent: 10, Data_Inceput: new Date('2026-03-01'), Data_Sfarsit: new Date('2026-03-31') },
            { ID_Promotie: 2, Nume_Promotie: 'Reducere de vara', Discount_Procent: 15, Data_Inceput: new Date('2026-06-01'), Data_Sfarsit: new Date('2026-06-30') }
        ]
    },
    { 
        ID_Produs: 6, Nume_Produs: 'Saxofon Buffet Crampon E11', Pret: 4000, Stoc: 7, ID_Categorie: 4, ID_Furnizor: 10,
        promotii: []
    },
    { 
        ID_Produs: 7, Nume_Produs: 'Vioara tip Stradivarius Pro', Pret: 12000, Stoc: 2, ID_Categorie: 5, ID_Furnizor: 7,
        promotii: []
    },
    { 
        ID_Produs: 8, Nume_Produs: 'Vioara pentru studenti model V10', Pret: 900, Stoc: 10, ID_Categorie: 5, ID_Furnizor: 7,
        promotii: []
    },
    { 
        ID_Produs: 9, Nume_Produs: 'Chitara bass Fender Precision', Pret: 4200, Stoc: 6, ID_Categorie: 6, ID_Furnizor: 2,
        promotii: [
            { ID_Promotie: 4, Nume_Promotie: 'Black Friday Instrumente', Discount_Procent: 35, Data_Inceput: new Date('2026-11-20'), Data_Sfarsit: new Date('2026-11-30') }
        ]
    },
    { 
        ID_Produs: 10, Nume_Produs: 'Chitara bass Gibson Thunderbird', Pret: 4800, Stoc: 5, ID_Categorie: 6, ID_Furnizor: 3,
        promotii: [
            { ID_Promotie: 4, Nume_Promotie: 'Black Friday Instrumente', Discount_Procent: 35, Data_Inceput: new Date('2026-11-20'), Data_Sfarsit: new Date('2026-11-30') }
        ]
    },
    { 
        ID_Produs: 11, Nume_Produs: 'Violoncelo Yamaha VC5', Pret: 3500, Stoc: 4, ID_Categorie: 7, ID_Furnizor: 1,
        promotii: [
            { ID_Promotie: 3, Nume_Promotie: 'Inapoi la scoala de muzica', Discount_Procent: 12, Data_Inceput: new Date('2026-09-01'), Data_Sfarsit: new Date('2026-09-20') }
        ]
    },
    { 
        ID_Produs: 12, Nume_Produs: 'Flaut Yamaha YFL-222', Pret: 1200, Stoc: 10, ID_Categorie: 8, ID_Furnizor: 1,
        promotii: [
            { ID_Promotie: 1, Nume_Promotie: 'Reducere de primavara', Discount_Procent: 10, Data_Inceput: new Date('2026-03-01'), Data_Sfarsit: new Date('2026-03-31') }
        ]
    },
    { 
        ID_Produs: 13, Nume_Produs: 'Pian Yamaha Upright U1', Pret: 18000, Stoc: 5, ID_Categorie: 1, ID_Furnizor: 1,
        promotii: []
    },
    { 
        ID_Produs: 14, Nume_Produs: 'Pian Steinway Grand Model B', Pret: 95000, Stoc: 2, ID_Categorie: 1, ID_Furnizor: 7,
        promotii: []
    }
]);

// ==========================================
// 6. RECENZII
// ==========================================

dbMusic.recenzii.insertMany([
    { ID_Recenzie: 1, ID_Client: 1, ID_Produs: 1, Rating: 5, Comentariu: 'Sunet exceptional, pian de top.', Data_Recenzie: new Date('2026-05-05') },
    { ID_Recenzie: 2, ID_Client: 1, ID_Produs: 4, Rating: 4, Comentariu: 'Chitara foarte buna pentru incepatori.', Data_Recenzie: new Date('2026-05-10') },
    { ID_Recenzie: 3, ID_Client: 3, ID_Produs: 6, Rating: 5, Comentariu: 'Saxofon profesional excelent.', Data_Recenzie: new Date('2026-05-15') },
    { ID_Recenzie: 4, ID_Client: 5, ID_Produs: 9, Rating: 5, Comentariu: 'Bass foarte solid si bine echilibrat.', Data_Recenzie: new Date('2026-05-20') },
    { ID_Recenzie: 5, ID_Client: 6, ID_Produs: 3, Rating: 4, Comentariu: 'Tobe foarte bune pentru scena.', Data_Recenzie: new Date('2026-05-25') },
    { ID_Recenzie: 6, ID_Client: 7, ID_Produs: 7, Rating: 5, Comentariu: 'Vioara cu sunet foarte cald si expresiv.', Data_Recenzie: new Date('2026-06-01') },
    { ID_Recenzie: 7, ID_Client: 9, ID_Produs: 12, Rating: 5, Comentariu: 'Flaut foarte curat si usor de cantat.', Data_Recenzie: new Date('2026-06-03') },
    { ID_Recenzie: 8, ID_Client: 10, ID_Produs: 5, Rating: 4, Comentariu: 'Chitara buna pentru live si studio.', Data_Recenzie: new Date('2026-06-05') },
    { ID_Recenzie: 9, ID_Client: 2, ID_Produs: 1, Rating: 5, Comentariu: 'Pian incredibil, recomand!', Data_Recenzie: new Date('2026-06-07') },
    { ID_Recenzie: 10, ID_Client: 11, ID_Produs: 1, Rating: 5, Comentariu: 'Foarte bun, sunet impecabil.', Data_Recenzie: new Date('2026-06-10') },
    { ID_Recenzie: 11, ID_Client: 4, ID_Produs: 2, Rating: 3, Comentariu: 'Pian digital foarte usor de folosit, dar cu un sunet mediu.', Data_Recenzie: new Date('2026-06-12') },
    { ID_Recenzie: 12, ID_Client: 8, ID_Produs: 13, Rating: 4, Comentariu: 'Pian upright excelent, ton foarte bun si echilibrat.', Data_Recenzie: new Date('2026-06-14') },
    { ID_Recenzie: 13, ID_Client: 3, ID_Produs: 14, Rating: 5, Comentariu: 'Sunet spectaculos, un pian de concert extraordinar.', Data_Recenzie: new Date('2026-06-16') },
    { ID_Recenzie: 14, ID_Client: 5, ID_Produs: 8, Rating: 4, Comentariu: 'Vioara buna pentru studiu, raport calitate-pret foarte bun.', Data_Recenzie: new Date('2026-06-18') },
    { ID_Recenzie: 20, ID_Client: 1, ID_Produs: 12, Rating: 2, Comentariu: 'slab', Data_Recenzie: new Date() },
    { ID_Recenzie: 30, ID_Client: 1, ID_Produs: 7, Rating: 3, Comentariu: 'slab', Data_Recenzie: new Date() }
]);

// ==========================================
// 7. ANGAJATI (Unificat: Consultant, Tehnician, Sofer)
// ==========================================
dbMusic.angajati.insertMany([
    { ID_Angajat: 1, Nume: 'Petrescu', Prenume: 'Adrian', Tip_Angajat: 'Consultant', Expertiza_Instrumente: 'Vanzari magazin' },
    { ID_Angajat: 2, Nume: 'Luca', Prenume: 'Elena', Tip_Angajat: 'Consultant', Expertiza_Instrumente: 'Vanzari magazin' },
    { ID_Angajat: 3, Nume: 'Vasilescu', Prenume: 'Radu', Tip_Angajat: 'Consultant', Expertiza_Instrumente: 'Vanzari magazin' },
    { ID_Angajat: 4, Nume: 'Hoffmann', Prenume: 'Daniel', Tip_Angajat: 'Consultant', Expertiza_Instrumente: 'Suport magazin' },
    { ID_Angajat: 5, Nume: 'Pop', Prenume: 'Mihai', Tip_Angajat: 'Consultant', Expertiza_Instrumente: 'Suport magazin' },
    { ID_Angajat: 6, Nume: 'Barbu', Prenume: 'Mihai', Tip_Angajat: 'Tehnician', Specializare: 'Reparatii clape' },
    { ID_Angajat: 7, Nume: 'Stanescu', Prenume: 'Ioana', Tip_Angajat: 'Tehnician', Specializare: 'Reparatii coarde' },
    { ID_Angajat: 8, Nume: 'Neagu', Prenume: 'Alexandru', Tip_Angajat: 'Tehnician', Specializare: 'Reparatii tobe' },
    { ID_Angajat: 9, Nume: 'Kovacs', Prenume: 'Peter', Tip_Angajat: 'Tehnician', Specializare: 'Reparatii suflatori' },
    { ID_Angajat: 10, Nume: 'Dobre', Prenume: 'Maria', Tip_Angajat: 'Tehnician', Specializare: 'Reparatii electronice' },
    { ID_Angajat: 11, Nume: 'Marinescu', Prenume: 'Florin', Tip_Angajat: 'Sofer', Nr_Permis: 'B' },
    { ID_Angajat: 12, Nume: 'Iacob', Prenume: 'George', Tip_Angajat: 'Sofer', Nr_Permis: 'B' },
    { ID_Angajat: 13, Nume: 'Ocos', Prenume: 'Catalin', Tip_Angajat: 'Sofer', Nr_Permis: 'B' },
    { ID_Angajat: 14, Nume: 'Dragomir', Prenume: 'Vlad', Tip_Angajat: 'Sofer', Nr_Permis: 'B' },
    { ID_Angajat: 15, Nume: 'Balan', Prenume: 'Florin', Tip_Angajat: 'Sofer', Nr_Permis: 'B' }
]);

// ==========================================
// 8. SERVICII_REPARATII
// ==========================================
dbMusic.servicii_reparatii.insertMany([
    { ID_Reparatie: 1, ID_Angajat: 6, ID_Produs: 13, Descriere_Problema: 'Clape blocate si intretinere mecanism', Cost_Reparatie: 500, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-05') },
    { ID_Reparatie: 2, ID_Angajat: 7, ID_Produs: 5, Descriere_Problema: 'Schimb corzi si reglaj sunet', Cost_Reparatie: 150, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-10') },
    { ID_Reparatie: 3, ID_Angajat: 8, ID_Produs: 3, Descriere_Problema: 'Defect pedala bass drum', Cost_Reparatie: 300, Status_Reparatie: 'In lucru', Data_Inregistrare: new Date('2026-05-12') },
    { ID_Reparatie: 4, ID_Angajat: 9, ID_Produs: 6, Descriere_Problema: 'Probleme la sistemul de suflat', Cost_Reparatie: 200, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-14') },
    { ID_Reparatie: 5, ID_Angajat: 10, ID_Produs: 1, Descriere_Problema: 'Recalibrare sunet si mecanica pian', Cost_Reparatie: 800, Status_Reparatie: 'In asteptare', Data_Inregistrare: new Date('2026-05-15') },
    { ID_Reparatie: 6, ID_Angajat: 7, ID_Produs: 7, Descriere_Problema: 'Schimb cheite si ajustare viori', Cost_Reparatie: 250, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-18') },
    { ID_Reparatie: 7, ID_Angajat: 6, ID_Produs: 2, Descriere_Problema: 'Probleme afisaj si taste digitale', Cost_Reparatie: 400, Status_Reparatie: 'In lucru', Data_Inregistrare: new Date('2026-05-20') },
    { ID_Reparatie: 8, ID_Angajat: 8, ID_Produs: 11, Descriere_Problema: 'Fisura in corpul violoncelului', Cost_Reparatie: 350, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-22') },
    { ID_Reparatie: 9, ID_Angajat: 9, ID_Produs: 12, Descriere_Problema: 'Blocaj la mecanism flaut', Cost_Reparatie: 180, Status_Reparatie: 'Finalizat', Data_Inregistrare: new Date('2026-05-25') },
    { ID_Reparatie: 10, ID_Angajat: 10, ID_Produs: 14, Descriere_Problema: 'Reglaj complet pian de concert', Cost_Reparatie: 1200, Status_Reparatie: 'In lucru', Data_Inregistrare: new Date('2026-06-01') }
]);

// ==========================================
// 9. COMENZI (Model Hibrid: Detalii_Comanda și Livrari incluse ca sub-documente)
// ==========================================
dbMusic.comenzi.insertMany([
    {
        ID_Comanda: 101,
        Data_Comanda: new Date('2026-04-24'),
        ID_Client: 1,
        ID_Angajat: 1, // Consultant
        ID_Locatie: 1,
        detalii_comanda: [
            { ID_Produs: 1, Cantitate: 1, Pret_Unitar: 45000 },
            { ID_Produs: 4, Cantitate: 2, Pret_Unitar: 800 }
        ],
        livrare: { ID_Livrare: 1, ID_Angajat: 11, ID_Locatie: 12, Data_Livrare: new Date('2026-05-01'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 102,
        Data_Comanda: new Date('2026-04-25'),
        ID_Client: 2,
        ID_Angajat: 2,
        ID_Locatie: 2,
        detalii_comanda: [
            { ID_Produs: 2, Cantitate: 1, Pret_Unitar: 2800 },
            { ID_Produs: 12, Cantitate: 2, Pret_Unitar: 1200 }
        ],
        livrare: { ID_Livrare: 2, ID_Angajat: 12, ID_Locatie: 3, Data_Livrare: new Date('2026-05-02'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 103,
        Data_Comanda: new Date('2026-06-23'),
        ID_Client: 3,
        ID_Angajat: 3,
        ID_Locatie: 3,
        detalii_comanda: [
            { ID_Produs: 3, Cantitate: 1, Pret_Unitar: 7000 },
            { ID_Produs: 6, Cantitate: 1, Pret_Unitar: 4000 }
        ],
        livrare: { ID_Livrare: 3, ID_Angajat: 13, ID_Locatie: 13, Data_Livrare: new Date('2026-06-30'), Status: 'In curs' }
    },
    {
        ID_Comanda: 104,
        Data_Comanda: new Date('2026-04-26'),
        ID_Client: 4,
        ID_Angajat: 4,
        ID_Locatie: 4,
        detalii_comanda: [
            { ID_Produs: 5, Cantitate: 1, Pret_Unitar: 4500 },
            { ID_Produs: 9, Cantitate: 1, Pret_Unitar: 4200 }
        ],
        livrare: { ID_Livrare: 4, ID_Angajat: 14, ID_Locatie: 14, Data_Livrare: new Date('2026-05-03'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 105,
        Data_Comanda: new Date('2026-05-01'),
        ID_Client: 5,
        ID_Angajat: 5,
        ID_Locatie: 5,
        detalii_comanda: [
            { ID_Produs: 7, Cantitate: 1, Pret_Unitar: 12000 },
            { ID_Produs: 8, Cantitate: 2, Pret_Unitar: 900 }
        ],
        livrare: { ID_Livrare: 5, ID_Angajat: 15, ID_Locatie: 15, Data_Livrare: new Date('2026-05-08'), Status: 'Returnat' }
    },
    {
        ID_Comanda: 106,
        Data_Comanda: new Date('2026-04-27'),
        ID_Client: 6,
        ID_Angajat: 1,
        ID_Locatie: 1,
        detalii_comanda: [
            { ID_Produs: 10, Cantitate: 1, Pret_Unitar: 4800 },
            { ID_Produs: 11, Cantitate: 1, Pret_Unitar: 3500 }
        ],
        livrare: { ID_Livrare: 6, ID_Angajat: 11, ID_Locatie: 15, Data_Livrare: new Date('2026-05-04'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 107,
        Data_Comanda: new Date('2026-06-08'),
        ID_Client: 7,
        ID_Angajat: 2,
        ID_Locatie: 2,
        detalii_comanda: [
            { ID_Produs: 13, Cantitate: 1, Pret_Unitar: 18000 },
            { ID_Produs: 14, Cantitate: 1, Pret_Unitar: 95000 }
        ],
        livrare: { ID_Livrare: 7, ID_Angajat: 12, ID_Locatie: 7, Data_Livrare: new Date('2026-06-15'), Status: 'In curs' }
    },
    {
        ID_Comanda: 108,
        Data_Comanda: new Date('2026-04-28'),
        ID_Client: 8,
        ID_Angajat: 3,
        ID_Locatie: 3,
        detalii_comanda: [
            { ID_Produs: 4, Cantitate: 3, Pret_Unitar: 800 },
            { ID_Produs: 2, Cantitate: 1, Pret_Unitar: 2800 }
        ],
        livrare: { ID_Livrare: 8, ID_Angajat: 13, ID_Locatie: 8, Data_Livrare: new Date('2026-05-05'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 109,
        Data_Comanda: new Date('2026-04-28'),
        ID_Client: 9,
        ID_Angajat: 4,
        ID_Locatie: 4,
        detalii_comanda: [],
        livrare: { ID_Livrare: 9, ID_Angajat: 14, ID_Locatie: 9, Data_Livrare: new Date('2026-05-05'), Status: 'Anulat' }
    },
    {
        ID_Comanda: 110,
        Data_Comanda: new Date('2026-06-21'),
        ID_Client: 10,
        ID_Angajat: 5,
        ID_Locatie: 5,
        detalii_comanda: [
            { ID_Produs: 6, Cantitate: 1, Pret_Unitar: 4000 }
        ],
        livrare: { ID_Livrare: 10, ID_Angajat: 15, ID_Locatie: 10, Data_Livrare: new Date('2026-06-28'), Status: 'In curs' }
    },
    {
        ID_Comanda: 111,
        Data_Comanda: new Date('2026-06-10'),
        ID_Client: 11,
        ID_Angajat: 1,
        ID_Locatie: 1,
        detalii_comanda: [
            { ID_Produs: 1, Cantitate: 1, Pret_Unitar: 45000 }
        ],
        livrare: { ID_Livrare: 11, ID_Angajat: 11, ID_Locatie: 12, Data_Livrare: new Date('2026-06-09'), Status: 'Livrat' }
    },
    {
        ID_Comanda: 112,
        Data_Comanda: new Date('2026-06-12'),
        ID_Client: 13,
        ID_Angajat: 2,
        ID_Locatie: 2,
        detalii_comanda: [
            { ID_Produs: 4, Cantitate: 2, Pret_Unitar: 800 }
        ],
        livrare: { ID_Livrare: 12, ID_Angajat: 12, ID_Locatie: 3, Data_Livrare: new Date('2026-06-14'), Status: 'In curs' }
    }
]);

print("Toate datele cu denumirile din Oracle au fost inserate cu succes în baza de date MongoDB!");