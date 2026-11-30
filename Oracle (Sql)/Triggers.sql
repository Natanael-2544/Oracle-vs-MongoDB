
select * from detalii_comanda;
--1
CREATE OR REPLACE TRIGGER trg_scad_stoc
AFTER INSERT ON Detalii_Comanda
FOR EACH ROW
BEGIN
    UPDATE Produse
    SET Stoc = Stoc - :NEW.Cantitate
    WHERE ID_Produs = :NEW.ID_Produs;
END;
/

INSERT INTO Comenzi VALUES (200, SYSDATE, 1, 1, 1);
INSERT INTO Detalii_Comanda values (200, 1, 2, 45000);

SELECT * FROM Produse WHERE ID_Produs = 1;

--2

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

INSERT INTO Detalii_Comanda VALUES (101, 2, 5, 45000);

INSERT INTO Detalii_Comanda VALUES (101, 3, 0, 1000);

INSERT INTO Detalii_Comanda VALUES (101, 3, 15, 1000);

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'TRG_VALIDARE_CANTITATE';