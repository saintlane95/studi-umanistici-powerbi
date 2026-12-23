# Studi Umanistici: analisi degli studenti 2026/2027

Quanti studenti ci sono nei corsi del dipartimento di Studi Umanistici, e come sono distribuiti?

**Risposta:** su 7.312 studenti, quasi la metà (45,5%) è in due soli corsi, Scienze della Comunicazione e Lettere. Invece 17 codici di corso su 45 hanno 10 studenti o meno.

## Come funziona

CSV → Python e SQL → 5 file di risultati → Power BI

1. `analisi.py` legge il CSV e lo carica in un database SQLite.
2. Cinque query SQL sommano e raggruppano gli studenti.
3. Ogni risultato viene salvato in un CSV e importato in Power BI.
4. `check_mysql.sql` ripete i calcoli in MySQL e li confronta con i valori attesi.

## File

| File | Contenuto |
|---|---|
| `STUDI_UMANISTICI.csv` | Dati usati, senza la riga duplicata |
| `STUDI_UMANISTICI_originale.csv` | File di partenza, non modificato |
| `analisi.py` | Script Python con le query |
| `studi_umanistici.db` | Database SQLite |
| `risultati/` | I 5 CSV prodotti dalle query |
| `check_mysql.sql` | Controllo dei calcoli in MySQL |
| `ultimoday_analisi.pbix` | Report Power BI con i grafici |

## Risultati

| Domanda | Risposta |
|---|---|
| Che tipo di laurea? | 81,2% L2, 17,9% LM (magistrale), il resto L1 e LS |
| Corsi più grandi? | Scienze della Comunicazione 2.125, Lettere 1.202 |
| Aree più grandi? | Lettere, culture e linguistica 2.273; Comunicazione 2.125; DAMS, cinema e spettacolo 2.090 |
| Codici che iniziano con 27? | 18 codici su 45, con il 65% degli studenti |
| Corsi piccoli? | 17 codici con 10 studenti o meno, 59 studenti in tutto |

## Come eseguirlo

- **Python 3**, senza librerie aggiuntive: `python analisi.py`
- **MySQL 8**: aprire `check_mysql.sql` in MySQL Workbench ed eseguirlo. Crea il database `ultimoday_studi_umanistici`.
- **Power BI Desktop**: aprire `ultimoday_analisi.pbix`. Il pulsante *Aggiorna* cerca i CSV in `A:\powerbiultimoday\risultati`.

## Note sui dati

- La colonna `TOTALE` non è spiegata nel file: è stata interpretata come numero di studenti iscritti.
- Una riga era ripetuta, identica in ogni colonna (codice `2704M21`, 43 studenti), ed è stata contata una volta sola. Contandola due volte il totale sarebbe 7.355.
- Le aree non sono nel file: sono assegnate in base al nome del corso.
