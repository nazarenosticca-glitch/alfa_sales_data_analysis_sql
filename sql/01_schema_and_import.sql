-- Raw tables matching the 4 CSV files in data/raw/

DROP TABLE IF EXISTS raw_vendite;
DROP TABLE IF EXISTS raw_clienti;
DROP TABLE IF EXISTS raw_agenti;
DROP TABLE IF EXISTS raw_listino;

CREATE TABLE raw_agenti (
    agente      VARCHAR(100),
    regione     VARCHAR(50),
    obiettivo   DECIMAL(12, 2),
    tariffa     DECIMAL(6, 4) -- e.g. 0.05 = 5%
);

CREATE TABLE raw_clienti (
    cliente     VARCHAR(150),
    settore     VARCHAR(100),
    citta       VARCHAR(100),
    regione     VARCHAR(50),
    email       VARCHAR(150)
);

CREATE TABLE raw_listino (
    prodotto    VARCHAR(150),
    prezzo      DECIMAL(12, 2),
    costo       DECIMAL(12, 2),
    categoria   VARCHAR(100)
);

CREATE TABLE raw_vendite (
    ordine      VARCHAR(50),
    data        DATE,
    cliente     VARCHAR(150),
    agente      VARCHAR(100),
    regione     VARCHAR(50),
    canale      VARCHAR(50),
    prodotto    VARCHAR(150),
    categoria   VARCHAR(100),
    quantita    INTEGER,
    prezzo      DECIMAL(12, 2),
    costo       DECIMAL(12, 2),
    sconto      DECIMAL(6, 4), -- e.g. 0.15 = 15%, 1.00 = 100%
    importo     DECIMAL(12, 2),
    stato       VARCHAR(50)
);

-- Import the 4 CSVs from data/raw/ via DB Browser GUI (e.g. separator ';')
