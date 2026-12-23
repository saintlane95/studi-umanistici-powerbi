import csv
import sqlite3
from pathlib import Path

# Cartella in cui si trova questo script: i percorsi partono da qui
CARTELLA = Path(__file__).parent
FILE_CSV = CARTELLA / "STUDI_UMANISTICI.csv"
FILE_DB = CARTELLA / "studi_umanistici.db"
CARTELLA_RISULTATI = CARTELLA / "risultati"

# Ogni query ha un nome, che diventa il nome del file CSV esportato
QUERY = {
    # 1. Quanti studenti per tipo di corso, e che percentuale sul totale
    "1_tipo_corso": """
        SELECT tipo_corso_cod,
               tipo_corso_des,
               SUM(totale) AS studenti,
               ROUND(100.0 * SUM(totale) / (SELECT SUM(totale) FROM iscritti), 2) AS percentuale
        FROM iscritti
        GROUP BY tipo_corso_cod, tipo_corso_des
        ORDER BY studenti DESC
    """,
    # 2. I 10 corsi con piu' studenti, sommando i diversi codici dello stesso corso
    "2_top10_corsi": """
        SELECT descrizione_cds AS corso,
               COUNT(DISTINCT codice_cds) AS numero_codici,
               SUM(totale) AS studenti
        FROM iscritti
        GROUP BY descrizione_cds
        ORDER BY studenti DESC
        LIMIT 10
    """,
    # 3. Studenti per area: il corso viene classificato in base al nome
    "3_aree": """
        SELECT CASE
                   WHEN descrizione_cds LIKE '%COMUNICAZIONE' THEN 'Comunicazione'
                   WHEN descrizione_cds LIKE '%ASIA%' THEN 'Lingue Asia e Africa'
                   WHEN descrizione_cds LIKE '%SPETTACOLO%'
                     OR descrizione_cds LIKE 'D.A.M.S.%'
                     OR descrizione_cds LIKE '%CINEMA%'
                     OR descrizione_cds LIKE '%AUDIOV%'
                     OR descrizione_cds LIKE '%MUSICALI%' THEN 'DAMS, cinema e spettacolo'
                   WHEN descrizione_cds LIKE 'MODA%' THEN 'Moda'
                   ELSE 'Lettere, culture e linguistica'
               END AS area,
               COUNT(DISTINCT codice_cds) AS numero_codici,
               SUM(totale) AS studenti
        FROM iscritti
        GROUP BY area
        ORDER BY studenti DESC
    """,
    # 4. Codici che iniziano con 27 (i piu' recenti) contro tutti gli altri
    "4_codici_nuovi_vecchi": """
        SELECT CASE WHEN codice_cds LIKE '27%' THEN 'Codici 27...'
                    ELSE 'Altri codici' END AS gruppo,
               COUNT(DISTINCT codice_cds) AS numero_codici,
               SUM(totale) AS studenti,
               ROUND(1.0 * SUM(totale) / COUNT(DISTINCT codice_cds), 1) AS media_per_codice
        FROM iscritti
        GROUP BY gruppo
        ORDER BY studenti DESC
    """,
    # 5. Codici di corso rimasti con 10 studenti o meno
    "5_corsi_piccoli": """
        SELECT codice_cds,
               descrizione_cds AS corso,
               tipo_corso_cod,
               SUM(totale) AS studenti
        FROM iscritti
        GROUP BY codice_cds, descrizione_cds, tipo_corso_cod
        HAVING SUM(totale) <= 10
        ORDER BY studenti DESC, codice_cds
    """,
}


def importa_dati(connessione):
    """Crea la tabella e ci inserisce le righe del CSV, senza duplicati."""
    connessione.execute("DROP TABLE IF EXISTS iscritti")
    connessione.execute("""
        CREATE TABLE iscritti (
            anno            TEXT,
            codice_dip      TEXT,
            dipartimento    TEXT,
            codice_cds      TEXT,
            descrizione_cds TEXT,
            codice_pds      TEXT,
            descrizione_pds TEXT,
            tipo_corso_cod  TEXT,
            tipo_corso_des  TEXT,
            totale          INTEGER
        )
    """)

    righe_viste = set()
    righe_lette = 0
    with open(FILE_CSV, encoding="utf-8", newline="") as file:
        lettore = csv.reader(file)
        next(lettore)  # salta l'intestazione
        for riga in lettore:
            righe_lette += 1
            if tuple(riga) in righe_viste:
                print("Riga duplicata scartata:", riga[3], riga[4], riga[9])
                continue
            righe_viste.add(tuple(riga))
            connessione.execute(
                "INSERT INTO iscritti VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", riga
            )
    connessione.commit()
    print(f"Righe lette: {righe_lette}, righe inserite: {len(righe_viste)}")


def esporta_query(connessione, nome, sql):
    """Esegue una query e salva il risultato in un file CSV."""
    cursore = connessione.execute(sql)
    intestazione = [colonna[0] for colonna in cursore.description]
    righe = cursore.fetchall()
    with open(CARTELLA_RISULTATI / f"{nome}.csv", "w", encoding="utf-8", newline="") as file:
        scrittore = csv.writer(file)
        scrittore.writerow(intestazione)
        scrittore.writerows(righe)
    print(f"{nome}.csv: {len(righe)} righe")


def main():
    CARTELLA_RISULTATI.mkdir(exist_ok=True)
    connessione = sqlite3.connect(FILE_DB)
    importa_dati(connessione)
    for nome, sql in QUERY.items():
        esporta_query(connessione, nome, sql)
    connessione.close()


if __name__ == "__main__":
    main()
