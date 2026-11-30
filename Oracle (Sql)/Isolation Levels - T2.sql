-- =====================================================
-- DEMO ISOLATION LEVELS - PRODUSE
-- Non-Repeatable Read
-- =====================================================

-- =========================
-- DEMO 1 - READ COMMITTED
-- T2 (sesiunea 2)
-- =========================

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

UPDATE Produse
SET stoc = stoc - 1
WHERE id_produs = 1;

COMMIT;

-- =====================================================
-- DEMO 2 - SERIALIZABLE
-- =====================================================

-- =========================
-- T2 (sesiunea 2)
-- =========================

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

UPDATE Produse
SET stoc = stoc - 1
WHERE id_produs = 2;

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