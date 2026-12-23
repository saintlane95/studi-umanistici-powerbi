# Distribuzione degli studenti nei corsi di Studi Umanistici

**Anno accademico 2026/2027**

Progetto didattico di analisi dati, realizzato con **Python, SQL (SQLite e MySQL) e Power BI**.

## In sintesi

Il dipartimento conta **7.312 studenti** in **45 codici di corso**, distribuiti in modo molto diseguale:

- **Due corsi raccolgono quasi metà degli studenti.** Scienze della Comunicazione (2.125) e Lettere (1.202) arrivano insieme al 45,5%.
- **Tre aree hanno dimensioni simili.** Lettere, culture e linguistica (2.273), Comunicazione (2.125) e DAMS, cinema e spettacolo (2.090) coprono l'88,7% del totale.
- **Più di un terzo dei codici è quasi vuoto.** 17 codici su 45 hanno 10 studenti o meno: 59 studenti in tutto, lo 0,8%.

![Report Power BI con i corsi più grandi, il totale, le aree e i corsi piccoli](report.png)

## Risultati nel dettaglio

### Studenti per area

| Area | Studenti | Quota |
|---|---:|---:|
| Lettere, culture e linguistica | 2.273 | 31,1% |
| Comunicazione | 2.125 | 29,1% |
| DAMS, cinema e spettacolo | 2.090 | 28,6% |
| Lingue Asia e Africa | 641 | 8,8% |
| Moda | 183 | 2,5% |

### Studenti per tipo di corso

| Tipo di corso | Studenti | Quota |
|---|---:|---:|
| Corso di Laurea (L2) | 5.939 | 81,2% |
| Corso di Laurea Magistrale (LM) | 1.307 | 17,9% |
| Corso di Laurea (L1) | 57 | 0,8% |
| Corso di Laurea Specialistica (LS) | 9 | 0,1% |

## Affidabilità dei dati

I calcoli sono stati eseguiti in SQLite e ripetuti in MySQL, con gli stessi risultati. Per leggere correttamente i numeri occorre tenere presente che:

- **Numero di studenti:** la fonte non descrive la colonna `TOTALE`, interpretata qui come numero di iscritti. È opportuno confermarlo con chi ha fornito i dati.
- **Riga ripetuta:** una riga compariva due volte, identica in ogni campo (codice `2704M21`, 43 studenti), ed è stata contata una sola volta. Se fossero due gruppi distinti, il totale sarebbe 7.355.
- **Aree:** non sono presenti nella fonte. Sono state assegnate in base al nome del corso.

## Contenuto della consegna

| File | Descrizione |
|---|---|
| `ultimoday_analisi.pbix` | Report interattivo Power BI |
| `risultati/` | Tabelle dei risultati in formato CSV |
| `STUDI_UMANISTICI.csv` | Dati analizzati, senza la riga ripetuta |
| `STUDI_UMANISTICI_originale.csv` | Dati di partenza, non modificati |
| `analisi.py` | Procedura di analisi (Python e SQL) |
| `studi_umanistici.db` | Database SQLite |
| `check_mysql.sql` | Verifica dei calcoli in MySQL |

## Come consultare e aggiornare

- **Consultare il report:** aprire `ultimoday_analisi.pbix` con Power BI Desktop. I dati sono già inclusi.
- **Rieseguire l'analisi:** `python analisi.py`. Richiede Python 3, senza librerie aggiuntive.
- **Ripetere la verifica:** eseguire `check_mysql.sql` in MySQL 8.
- **Aggiornare il report:** se i file vengono spostati, indicare prima la nuova posizione dei CSV in Power BI, da *Trasforma dati > Impostazioni origine dati*.
