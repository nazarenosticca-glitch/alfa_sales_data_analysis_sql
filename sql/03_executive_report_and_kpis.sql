-- 1. MONTHLY EXECUTIVE REPORT (e.g. export to data/processed/report_cda.csv)

DROP VIEW IF EXISTS v_report_cda;

CREATE VIEW v_report_cda AS
SELECT
    strftime('%m-%Y', data) AS mese,
    regione,
    categoria,
    canale,
    COUNT(ordine) AS numero_ordini,
    SUM(quantita) AS pezzi_venduti,
    ROUND(SUM(importo_netto), 2) AS fatturato_netto,
    ROUND(SUM(costo_totale), 2) AS costo_totale,
    ROUND(SUM(margine_lordo), 2) AS margine_lordo,
    CONCAT(ROUND(COALESCE(SUM(margine_lordo) * 100.0 / NULLIF(SUM(importo_netto), 0), 0), 2), '%') AS margine_pct
FROM v_vendite_arricchite
WHERE stato <> 'Annullato'
GROUP BY strftime('%Y-%m', data), regione, categoria, canale;

SELECT * FROM v_report_cda ORDER BY mese, regione, fatturato_netto DESC;


-- 2. AGENT PERFORMANCE (e.g. export to data/processed/performance_agenti.csv)

DROP VIEW IF EXISTS v_performance_agenti;

CREATE VIEW v_performance_agenti AS
SELECT
    a.agente,
    a.regione,
    ROUND(COALESCE(a.obiettivo, 0), 2) AS obiettivo,
    COUNT(v.ordine) AS ordini_validi,
    ROUND(COALESCE(SUM(v.importo_netto), 0), 2) AS fatturato_maturato,
    ROUND(COALESCE(SUM(v.margine_lordo), 0), 2) AS margine_maturato,
    CONCAT(ROUND(SUM(v.importo_netto) * 100.0 / NULLIF(a.obiettivo, 0), 2), '%') AS pct_raggiungimento_obiettivo,
    ROUND(COALESCE(SUM(v.importo_netto), 0) * COALESCE(a.tariffa, 0), 2) AS provvigioni_stimate
FROM raw_agenti a
LEFT JOIN v_vendite_arricchite v
    ON TRIM(a.agente) = v.agente
    AND v.stato <> 'Annullato'
GROUP BY a.agente, a.regione, a.obiettivo, a.tariffa;

SELECT * FROM v_performance_agenti ORDER BY fatturato_maturato DESC;


-- 3. PRODUCT PROFITABILITY (e.g. export to data/processed/top_prodotti.csv)

DROP VIEW IF EXISTS v_analisi_prodotti;

CREATE VIEW v_analisi_prodotti AS
SELECT
    prodotto,
    categoria,
    COUNT(ordine) AS numero_ordini,
    SUM(quantita) AS unita_vendute,
    ROUND(AVG(sconto_pct) * 100.0, 2) AS sconto_medio_pct,
    ROUND(SUM(importo_netto), 2) AS fatturato_netto,
    ROUND(SUM(margine_lordo), 2) AS margine_lordo,
    ROUND(COALESCE(SUM(margine_lordo) * 100.0 / NULLIF(SUM(importo_netto), 0), 0), 2) AS margine_pct
FROM v_vendite_arricchite
WHERE stato <> 'Annullato'
GROUP BY prodotto, categoria;

SELECT * FROM v_analisi_prodotti ORDER BY margine_lordo DESC;
