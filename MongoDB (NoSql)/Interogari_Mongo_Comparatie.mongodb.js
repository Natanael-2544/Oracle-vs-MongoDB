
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

function masoaraLatenta(nume, fn, rulari = 5) {
    const timpi = [];
    let rezultat = null;

    for (let i = 0; i < rulari; i++) {
        const t0 = Date.now();
        rezultat = fn();
        timpi.push(Date.now() - t0);
    }

    const medie = (timpi.reduce((a, b) => a + b, 0) / timpi.length).toFixed(2);
    print(`${nume} -> timpi: [${timpi.join(", ")}] ms | medie: ${medie} ms`);
    return rezultat;
}

function testIncarcare(nume, fn, rulari = 20) {
    const timpi = [];
    let ok = 0;
    const tStart = Date.now();

    for (let i = 0; i < rulari; i++) {
        const t0 = Date.now();
        try {
            fn();
            timpi.push(Date.now() - t0);
            ok++;
        } catch (e) {}
    }

    const sec = (Date.now() - tStart) / 1000;
    const medie = timpi.length ? (timpi.reduce((a, b) => a + b, 0) / timpi.length).toFixed(2) : "N/A";
    const max = timpi.length ? Math.max(...timpi) : "N/A";
    const throughput = sec > 0 ? (ok / sec).toFixed(2) : "0.00";
    const disp = ((ok / rulari) * 100).toFixed(0);

    print(`${nume} (${rulari} rulari) -> mediu: ${medie} ms | max: ${max} ms | throughput: ${throughput} req/s | disp: ${disp}%`);
}

const interogari = {
    q0: () => db.produse.find(
        { ID_Categorie: 1 },
        { _id: 0, id_produs: "$ID_Produs", nume_produs: "$Nume_Produs", pret: "$Pret", stoc: "$Stoc" }
    ).sort({ pret: -1 }).toArray(),

    /*
    --1. Să se afișeze clienții care au o medie a ratingurilor acordate mai mare decât media tuturor ratingurilor.
    */
    q1: () => db.recenzii.aggregate([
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
    ]).toArray(),

    /*
    --2. Pentru fiecare client să se afișeze numărul comenzilor plasate în anii 2024, 2025 și 2026.
    */
    q2: () => db.clienti.aggregate([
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
    ]).toArray(),

    /*
    --3. Sa se afiseze clientul care face cea mai scumpa comanda.
    */
    q3: () => db.comenzi.aggregate([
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
    ]).toArray(),

    /*
    --4. Sa se afiseze primele 3 produse, in ordinea descrescatoare a prețului, din fiecare categorie.
    */
    q4: () => db.produse.aggregate([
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
    ]).toArray()
};

// Masurare latenta (5 rulari) + afisare rezultate
masoaraLatenta("Q0 - Interogare simpla", interogari.q0);
masoaraLatenta("Q1 - Clienti cu rating peste medie", interogari.q1);
masoaraLatenta("Q2 - Numar comenzi pe ani (2024-2026)", interogari.q2);
masoaraLatenta("Q3 - Clientul cu cea mai scumpa comanda", interogari.q3);
masoaraLatenta("Q4 - Top 3 produse pe categorie dupa pret", interogari.q4);

// Test incarcare (20 rulari) pe Q0 si Q4
// Test incarcare (20 rulari) pe toate interogarile (Q0 - Q4)
testIncarcare("Q0 - Simpla", interogari.q0, 20);
testIncarcare("Q1 - Clienti cu rating peste medie", interogari.q1, 20);
testIncarcare("Q2 - Numar comenzi pe ani (2024-2026)", interogari.q2, 20);
testIncarcare("Q3 - Clientul cu cea mai scumpa comanda", interogari.q3, 20);
testIncarcare("Q4 - Top 3 produse pe categorie dupa pret", interogari.q4, 20);