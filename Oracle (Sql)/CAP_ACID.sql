-- =========================================================
-- TRIGGERI pentru garantarea consistentei (ACID / C)
-- =========================================================

-- Validare cantitate la inserare / actualizare linie de comanda
CREATE OR REPLACE TRIGGER trg_validare_cantitate
BEFORE INSERT OR UPDATE ON Detalii_Comanda
FOR EACH ROW
BEGIN
    IF :NEW.Cantitate <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cantitatea trebuie sa fie mai mare decat 0!');
    END IF;

    IF :NEW.Cantitate > 10 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Cantitatea prea mare pentru o comanda!');
    END IF;
END;
/

-- Scadere automata a stocului dupa inserarea unei linii de comanda
CREATE OR REPLACE TRIGGER trg_scad_stoc
AFTER INSERT ON Detalii_Comanda
FOR EACH ROW
BEGIN
    UPDATE Produse
    SET Stoc = Stoc - :NEW.Cantitate
    WHERE ID_Produs = :NEW.ID_Produs;
END;
/

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name IN ('TRG_VALIDARE_CANTITATE', 'TRG_SCAD_STOC');

-- =========================================================
-- Demonstratie practica: consistenta ACID & ROLLBACK
-- =========================================================

SAVEPOINT inainte_comanda;

BEGIN
    -- Incercam inregistrarea unei comenzi cu o cantitate peste limita / stoc
    INSERT INTO Comenzi (ID_Comanda, Data_Comanda, ID_Client, ID_Angajat, ID_Locatie)
    VALUES (999, SYSDATE, 1, 1, 1);

    INSERT INTO Detalii_Comanda (ID_Comanda, ID_Produs, Cantitate, Pret_Unitar)
    VALUES (999, 1, 15, 45000);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Comanda 999 a fost salvata.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO inainte_comanda;
        DBMS_OUTPUT.PUT_LINE('Tranzactie anulata (ROLLBACK) - Consistenta ACID pastrata: ' || SQLERRM);
END;
/

-- Verificare: comanda 999 nu exista si stocul produsului 1 a ramas intact
SELECT COUNT(*) AS nr_comenzi_999 
FROM comenzi 
WHERE ID_Comanda = 999;

SELECT ID_Produs, Nume_Produs, Stoc 
FROM Produse 
WHERE ID_Produs = 1;