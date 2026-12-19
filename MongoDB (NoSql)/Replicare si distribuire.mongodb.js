use("music_store");

// DEMO: PREGATIRE DISTRIBUIRE (SHARDING) & REPLICARE


// 1. Inspectare colectii si statistici (dimensiune / numar documente)
print("Colectii in music_store: " + JSON.stringify(db.getCollectionNames()));
const statsComenzi = db.comenzi.stats();
print("Comenzi -> count: " + statsComenzi.count + ", size (bytes): " + statsComenzi.size);

// 2. Plan de executie pe o cheie candidata de shard (ex. ID_Client)
const planClient = db.comenzi.find({ ID_Client: 1 }).explain("executionStats");
print("Plan filtrare dupa ID_Client -> nReturned: " + planClient.executionStats.nReturned +
      ", executionTimeMillis: " + planClient.executionStats.executionTimeMillis);

// Verificarea tipului de implementare MongoDB
const hello = db.adminCommand({ hello: 1 });

if (hello.setName) {
    print("Configuratie: Replica Set - " + hello.setName);
} else {
    print("Configuratie: Standalone");
}

// 3. Verificare impact writeConcern in context de replicare (Replica Set)
// Scriere critica cu asteptare majoritate + jurnal
db.comenzi.insertOne(
    {
        ID_Comanda: 998,
        Data_Comanda: new Date(),
        ID_Client: 1,
        ID_Angajat: 1,
        ID_Locatie: 1,
        detalii_comanda: [
            { ID_Produs: 1, Cantitate: 1, Pret_Unitar: 45000 }
        ]
    },
    { writeConcern: { w: "majority", j: true } }
);
print("Test writeConcern { w: 'majority', j: true } reusit pe ID_Comanda: 998.");

// Curatare document de test
db.comenzi.deleteOne({ ID_Comanda: 998 });