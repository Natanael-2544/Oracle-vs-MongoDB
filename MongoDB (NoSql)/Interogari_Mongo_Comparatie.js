
// Selectarea bazei de date pentru proiect
const dbMusic = db.getSiblingDB("music_store");

// Crearea colecțiilor
const collections = [
    "locatii",
    "categorii",
    "clienti",
    "promotii",
    "furnizori",
    "produse",
    "produse_promotii",
    "angajati",
    "recenzii",
    "comenzi",
    "servicii_reparatii"
];

collections.forEach(collectionName => {
    if (!dbMusic.getCollectionNames().includes(collectionName)) {
        dbMusic.createCollection(collectionName);
    }
});

print("Colecțiile au fost create/verificate.");

printjson(dbMusic.getCollectionNames());
