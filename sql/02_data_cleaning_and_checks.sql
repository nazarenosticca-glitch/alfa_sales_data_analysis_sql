-- 1. DATA QUALITY CHECKS

-- Check duplicate order IDs (e.g. expected 0 rows)
SELECT ordine, COUNT(*) AS cnt
FROM raw_vendite
GROUP BY ordine
HAVING COUNT(*) > 1;

-- Check identical orders on the same day (e.g. 14 cases)
SELECT data, cliente, agente, prodotto, quantita, importo, COUNT(*) AS cnt
FROM raw_vendite
GROUP BY data, cliente, agente, prodotto, quantita, importo
HAVING COUNT(*) > 1
ORDER BY data;

-- Orders breakdown by status (e.g. 'Annullato' vs 'Consegnato' or 'In corso')
SELECT stato, COUNT(*) AS orders, ROUND(SUM(importo), 2) AS total_amount
FROM raw_vendite
GROUP BY stato;

-- Orders with 100% discount (e.g. 18 cases)
SELECT *
FROM raw_vendite
WHERE sconto >= 1.00
ORDER BY data;


-- 2. CLEANED VIEWS

DROP VIEW IF EXISTS v_clienti_puliti;

CREATE VIEW v_clienti_puliti AS
SELECT
    TRIM(cliente) AS cliente,
    TRIM(settore) AS settore,
    TRIM(citta)   AS citta,
    TRIM(regione) AS regione,
    CASE
        WHEN email IS NULL OR TRIM(email) = '' THEN 'Da richiedere'
        ELSE LOWER(TRIM(email))
    END AS email_pulita
FROM raw_clienti;


DROP VIEW IF EXISTS v_vendite_arricchite;

CREATE VIEW v_vendite_arricchite AS
SELECT
    v.ordine,
    v.data,
    TRIM(v.cliente)   AS cliente,
    COALESCE(c.settore, 'Non specificato') AS settore,
    COALESCE(c.citta, 'Non specificato')   AS citta,
    TRIM(v.agente)    AS agente,
    COALESCE(NULLIF(TRIM(v.regione), ''), c.regione, a.regione, 'Non specificato') AS regione,
    COALESCE(NULLIF(TRIM(v.canale), ''), 'Non specificato') AS canale,
    TRIM(v.prodotto)  AS prodotto,
    COALESCE(NULLIF(TRIM(v.categoria), ''), l.categoria, 'Non specificato') AS categoria,
    v.quantita,
    COALESCE(v.prezzo, l.prezzo, 0) AS prezzo_unitario,
    COALESCE(v.costo, l.costo, 0)   AS costo_unitario,
    ROUND(v.quantita * COALESCE(v.costo, l.costo, 0), 2) AS costo_totale,
    CONCAT(CAST(COALESCE(v.sconto, 0) * 100 AS INT), '%') AS sconto_pct,
    ROUND(COALESCE(v.importo, 0), 2) AS importo_netto,
    ROUND(COALESCE(v.importo, 0) - (v.quantita * COALESCE(v.costo, l.costo, 0)), 2) AS margine_lordo,
    v.stato,
    CASE
        WHEN v.stato = 'Annullato' THEN 'Cancellato'
        WHEN COALESCE(v.sconto, 0) >= 1.00 THEN 'Sconto 100%'
        ELSE 'Conforme'
    END AS stato_qualita
FROM raw_vendite v
LEFT JOIN raw_clienti c  ON TRIM(v.cliente)  = TRIM(c.cliente)
LEFT JOIN raw_agenti a   ON TRIM(v.agente)   = TRIM(a.agente)
LEFT JOIN raw_listino l  ON TRIM(v.prodotto) = TRIM(l.prodotto);
