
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

use("music_store");

/*
--1. Să se afișeze clienții care au o medie a ratingurilor acordate mai mare decât media tuturor ratingurilor.
*/

use("music_store");
db.recenzii.aggregate([
    {
        $setWindowFields: {
            output: {
                rating_global: { $avg: "$Rating" }
            }
        }
    },
    {
        $group: {
            _id: "$ID_Client",
            rating_mediu: { $avg: "$Rating" },
            rating_global: { $first: "$rating_global" }
        }
    },
    {
        $match: {
            $expr: { $gt: ["$rating_mediu", "$rating_global"] }
        }
    },
    {
        $lookup: {
            from: "clienti",
            localField: "_id",
            foreignField: "ID_Client",
            as: "detalii_client"
        }
    },
    { $unwind: "$detalii_client" },
    {
        $project: {
            _id: 0,
            id_client: "$_id",
            nume: "$detalii_client.Nume",
            prenume: "$detalii_client.Prenume",
            rating_mediu: { $round: ["$rating_mediu", 2] }
        }
    },
    { $sort: { rating_mediu: -1 } }
]);


/*
--2. Pentru fiecare client să se afișeze numărul comenzilor plasate în anii 2024, 2025 și 2026.
*/

use("music_store");
db.clienti.aggregate([
    {
        $lookup: {
            from: "comenzi",
            localField: "ID_Client",
            foreignField: "ID_Client",
            as: "comenzi_client"
        }
    },
    {
        $project: {
            _id: 0,
            id_client: "$ID_Client",
            nume: "$Nume",
            prenume: "$Prenume",
            nr_comenzi: {
                $size: {
                    $filter: {
                        input: "$comenzi_client",
                        as: "com",
                        cond: { $eq: [{ $year: "$$com.Data_Comanda" }, 2026] }
                    }
                }
            },
            nr_com_2024: {
                $size: {
                    $filter: {
                        input: "$comenzi_client",
                        as: "com",
                        cond: { $eq: [{ $year: "$$com.Data_Comanda" }, 2024] }
                    }
                }
            },
            nr_com_2025: {
                $size: {
                    $filter: {
                        input: "$comenzi_client",
                        as: "com",
                        cond: { $eq: [{ $year: "$$com.Data_Comanda" }, 2025] }
                    }
                }
            },
            nr_com_2026: {
                $size: {
                    $filter: {
                        input: "$comenzi_client",
                        as: "com",
                        cond: { $eq: [{ $year: "$$com.Data_Comanda" }, 2026] }
                    }
                }
            }
        }
    },
    {
        $match: {
            nr_comenzi: { $gt: 0 }
        }
    }
]);

/*
--3. 3. Sa se afiseze clientul care face cea mai scumpa comanda.
*/

use("music_store");

db.comenzi.aggregate([
    {
        $addFields: {
            suma: {
                $sum: {
                    $map: {
                        input: "$detalii_comanda",
                        as: "item",
                        in: { $multiply: ["$$item.Cantitate", "$$item.Pret_Unitar"] }
                    }
                }
            }
        }
    },
    {
        $setWindowFields: {
            output: {
                suma_maxima: { $max: "$suma" }
            }
        }
    },
    {
        $match: {
            $expr: { $eq: ["$suma", "$suma_maxima"] }
        }
    },
    {
        $lookup: {
            from: "clienti",
            localField: "ID_Client",
            foreignField: "ID_Client",
            as: "client"
        }
    },
    { $unwind: "$client" },
    {
        $project: {
            _id: 0,
            nume: "$client.Nume",
            id_client: "$ID_Client",
            id_comanda: "$ID_Comanda",
            suma: 1
        }
    }
]);

/*
--4. Sa se afiseze primele 3 produse, in ordinea descrescatoare a prețului, din fiecare categorie.
*/

use("music_store");

db.produse.aggregate([
    {
        $lookup: {
            from: "categorii",
            localField: "ID_Categorie",
            foreignField: "ID_Categorie",
            as: "categorie"
        }
    },
    { $unwind: "$categorie" },
    {
        $setWindowFields: {
            partitionBy: "$ID_Categorie",
            sortBy: { Pret: -1 },
            output: {
                pozitie: { $documentNumber: {} }
            }
        }
    },
    {
        $match: {
            pozitie: { $lte: 3 }
        }
    },
    {
        $sort: {
            ID_Categorie: 1,
            pozitie: 1
        }
    },
    {
        $project: {
            _id: 0,
            id_categorie: "$ID_Categorie",
            nume_categorie: "$categorie.Nume_Categorie",
            nume_produs: "$Nume_Produs",
            pret: "$Pret",
            pozitie: 1
        }
    }
]);
