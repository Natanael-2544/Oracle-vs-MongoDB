use("music_store");

// =========================================================
// 1. Validare schema ($jsonSchema) - echivalent constrangeri CHECK / trigger
// =========================================================

// Curatam eventualul document de test ramas anterior
db.produse.deleteOne({ ID_Produs: 999 });

db.runCommand({
    collMod: "produse",
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["ID_Produs", "Nume_Produs", "Pret", "Stoc"],
            properties: {
                Pret: { bsonType: ["double", "int", "long", "decimal"], minimum: 0.01 },
                Stoc: { bsonType: ["double", "int", "long", "decimal"], minimum: 0 }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});

// Test inserare invalida (Stoc negativ -> respinsa de validator)
try {
    db.produse.insertOne({
        ID_Produs: 999,
        Nume_Produs: "Produs Test Invalid",
        Pret: 500,
        Stoc: -3
    });
} catch (err) {
    print("Validare MongoDB (Stoc negativ blocat): " + err.message);
}

// =========================================================
// 2. Compromisul CAP: writeConcern (Consistenta vs. Disponibilitate/Latenta)
// =========================================================

// A. Prioritizare Consistenta (CP) - asteapta confirmarea pe majoritatea nodurilor + jurnal
db.comenzi.insertOne(
    {
        ID_Comanda: 999,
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
print("Comanda 999 inserata atomic cu writeConcern: majority (CP).");

// Curatare document de test ca baza sa ramana curata
db.comenzi.deleteOne({ ID_Comanda: 999 });

// B. Prioritizare Disponibilitate si viteza (AP / Eventual Consistency) - confirmare doar pe nodul primar
db.recenzii.insertOne(
    {
        ID_Recenzie: 999,
        ID_Client: 1,
        ID_Produs: 1,
        Rating: 5,
        Comentariu: "Test rapid cu writeConcern w:1",
        Data_Recenzie: new Date()
    },
    { writeConcern: { w: 1 } }
);
print("Recenzie 999 inserata rapid cu writeConcern: 1 (latenta minima / disponibilitate).");

// Curatare document de test
db.recenzii.deleteOne({ ID_Recenzie: 999 });