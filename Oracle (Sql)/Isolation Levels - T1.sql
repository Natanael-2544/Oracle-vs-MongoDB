-- =====================================================
-- DEMO ISOLATION LEVELS - PRODUSE
-- Non-Repeatable Read
-- =====================================================

-- =========================
-- DEMO 1 - READ COMMITTED
-- T1 (sesiunea 1)
-- =========================

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT stoc
FROM Produse
WHERE id_produs = 1;
-- Rezultat initial: 3

-- Ne oprim aici si rulam T2

SELECT stoc
FROM Produse
WHERE id_produs = 1;
-- Rezultat: 2 (valoare schimbata)

COMMIT;


-- =====================================================
-- DEMO 2 - SERIALIZABLE
-- =====================================================

-- =========================
-- T1 (sesiunea 1)
-- =========================

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT stoc
FROM Produse
WHERE id_produs = 2;
-- Rezultat initial: 6

--Ne oprim si rulam T2

SELECT stoc
FROM Produse
WHERE id_produs = 2;
-- Rezultat: 6 (NU se schimba)

COMMIT;


-- =====================================================
-- REVENIRE LA DATE INITIALE
-- =====================================================

UPDATE Produse
SET stoc = 3
WHERE id_produs = 1;

UPDATE Produse
SET stoc = 6
WHERE id_produs = 2;

COMMIT;