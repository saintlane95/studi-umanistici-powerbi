-- CHECK SQL (MySQL 8) - Studi Umanistici 2026/2027
-- Importa STUDI_UMANISTICI.csv e confronta i totali con quelli di Power BI.
-- In MySQL Workbench: File > Open SQL Script, poi il fulmine (Ctrl+Maiusc+Invio).

CREATE DATABASE IF NOT EXISTS ultimoday_studi_umanistici CHARACTER SET utf8mb4;
USE ultimoday_studi_umanistici;
SET NAMES utf8mb4;

-- 1. IMPORTAZIONE: tutte le righe del CSV, cosi' come sono
DROP TABLE IF EXISTS iscritti_originale;
CREATE TABLE iscritti_originale (
    anno            VARCHAR(9),
    codice_dip      VARCHAR(10),
    dipartimento    VARCHAR(100),
    codice_cds      VARCHAR(10),   -- testo: conserva gli zeri iniziali
    descrizione_cds VARCHAR(200),
    codice_pds      VARCHAR(10),
    descrizione_pds VARCHAR(200),
    tipo_corso_cod  VARCHAR(5),
    tipo_corso_des  VARCHAR(100),
    totale          INT
);

INSERT INTO iscritti_originale VALUES
('2026/2027', '010103', 'STUDI UMANISTICI', '005301', 'LETTERE', 'GEN', 'CORSO GENERICO', 'L2', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2706M21', 'LINGUE DELL''ASIA E DELL''AFRICA PER LA COMUNICAZIONE E LA COOPERAZIONE INTERNAZIONALE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 62),
('2026/2027', '010103', 'STUDI UMANISTICI', '2707M21', 'SCIENZE LINGUISTICHE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 122),
('2026/2027', '010103', 'STUDI UMANISTICI', '006302', 'DISCIPLINE DELL''ARTE, DELLA MUSICA E DELLO SPETTACOLO', '003', 'ARTE', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '1025', 'CURRIC.PERSONALE', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '978', 'LINGUISTICO MOD.', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '1046', 'MOD.-PERC.ITALIAN.', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2703L31', 'LETTERE', '103', 'Linguistico', 'L2', 'Corso di Laurea', 26),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '2', 'CURRICULUM PROGETTAZIONE E ORGANIZZAZIONE DELLO SPETTACOLO', 'L2', 'Corso di Laurea', 219),
('2026/2027', '010103', 'STUDI UMANISTICI', '012311', 'LINGUE E CULTURE DELL''ASIA E DELL''AFRICA', 'GEN', 'PERCORSO COMUNE', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2706M22', 'LINGUE DELL''ASIA E DELL''AFRICA PER LA COMUNICAZIONE E LA COOPERAZIONE INTERNAZIONALE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 27),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '3', 'Produzioni digitali', 'L2', 'Corso di Laurea', 148),
('2026/2027', '010103', 'STUDI UMANISTICI', '012507', 'LINGUE E CIVILTA'' DELL''ASIA E DELL''AFRICA', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2702L31', 'CULTURE E LETTERATURE DEL MONDO MODERNO', '1', 'Arti e letterature', 'L2', 'Corso di Laurea', 58),
('2026/2027', '010103', 'STUDI UMANISTICI', '006001', 'MATERIE LETTERARIE', '003', 'STORICO', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005701', 'LETTERE', '101', 'ANTICO E MEDIEVALE', 'L2', 'Corso di Laurea', 85),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L31', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA E DELLO SPETTACOLO)', '112', 'CURRICULUM STORICO-METODOLOGICO', 'L2', 'Corso di Laurea', 134),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701M21', 'CULTURE MODERNE COMPARATE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 109),
('2026/2027', '010103', 'STUDI UMANISTICI', '006508', 'STORIA E CRITICA DELLE CULTURE MUSICALI', 'GEN', 'PERCORSO COMUNE', 'LM', 'Corso di Laurea Magistrale', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '2', 'Organizzazione e comunicazione dello spettacolo', 'L2', 'Corso di Laurea', 208),
('2026/2027', '010103', 'STUDI UMANISTICI', '006303', 'MULTIMEDIALITA'' E DISCIPLINE DELL''ARTE, DELLA MUSICA E DELLO SPETTACOLO', 'GEN', 'CORSO GENERICO', 'L2', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '005014', 'SCIENZE DELLA COMUNICAZIONE', 'GEN', 'PERCORSO COMUNE', 'L1', 'Corso di Laurea', 4),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '1052', 'FILOLOGIA CLASSICA', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '005014', 'SCIENZE DELLA COMUNICAZIONE', '1065', 'PERSONALE', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005705', 'CULTURE E LETTERATURE DEL MONDO MODERNO', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 7),
('2026/2027', '010103', 'STUDI UMANISTICI', '005202', 'SCIENZE LINGUISTICHE', 'GEN', 'PERCORSO COMUNE', 'LS', 'Corso di Laurea Specialistica', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '012702', 'LINGUE E CULTURE DELL''ASIA E DELL''AFRICA', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 304),
('2026/2027', '010103', 'STUDI UMANISTICI', '2706L31', 'MODA E CULTURA D''IMPRESA', 'GEN', 'GENERICO', 'L2', 'Corso di Laurea', 183),
('2026/2027', '010103', 'STUDI UMANISTICI', '006210', 'RAPPRESENTAZIONE AUDIOVISIVA E MULTIMEDIALE: LINGUAGGI, FORME, TEORIE.', '002', 'INDIRIZZO CINEMATOGRAFICO E TELEVISIVO', 'LS', 'Corso di Laurea Specialistica', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M21', 'CINEMA E MEDIA', '002', 'CINEMA E ARTI PERFORMATIVE', 'LM', 'Corso di Laurea Magistrale', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '006702', 'DAMS (DISCIPLINE DELL''ARTE DELLA MUSICA E DELLO SPETTACOLO), TELEVISIONE E NUOVI MEDIA', '002', 'CINEMA', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '012702', 'LINGUE E CULTURE DELL''ASIA E DELL''AFRICA', 'GEN', 'CORSO GENERICO', 'L2', 'Corso di Laurea', 4),
('2026/2027', '010103', 'STUDI UMANISTICI', '005508', 'FILOLOGIA, LETTERATURE E STORIA DELL''ANTICHITÀ', 'UNI', 'PERCORSO UNICO', 'LM', 'Corso di Laurea Magistrale', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '005512', 'CULTURE MODERNE COMPARATE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 65),
('2026/2027', '010103', 'STUDI UMANISTICI', '006302', 'DISCIPLINE DELL''ARTE, DELLA MUSICA E DELLO SPETTACOLO', '002', 'CINEMA', 'L2', 'Corso di Laurea', 5),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '1', 'CURRICULUM STORIA E CULTURE DELLO SPETTACOLO E DEI MEDIA', 'L2', 'Corso di Laurea', 81),
('2026/2027', '010103', 'STUDI UMANISTICI', '005301', 'LETTERE', '002', 'LETTERATURE COMPARATE', 'L2', 'Corso di Laurea', 4),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '979', 'STORICO MOD.', 'L1', 'Corso di Laurea', 6),
('2026/2027', '010103', 'STUDI UMANISTICI', '005301', 'LETTERE', '001', 'ANTICO E MEDIEVALE', 'L2', 'Corso di Laurea', 3),
('2026/2027', '010103', 'STUDI UMANISTICI', '006502', 'DISCIPLINE CINEMATOGRAFICHE. STORIA, TEORIA, PATRIMONIO', 'GEN', 'PERCORSO COMUNE', 'LM', 'Corso di Laurea Magistrale', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005304', 'SCIENZE DELLA COMUNICAZIONE', 'GEN', 'PERCORSO COMUNE', 'L2', 'Corso di Laurea', 10),
('2026/2027', '010103', 'STUDI UMANISTICI', '006001', 'MATERIE LETTERARIE', '1166', 'DELLE DISCIPLINE ARTISTICHE,MUSICALI E', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M22', 'CAM - CINEMA, ARTI DELLA SCENA, MUSICA E MEDIA', '004', 'TEATRO -  MUSICA', 'LM', 'Corso di Laurea Magistrale', 35),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M23', 'CAM - CINEMA, ARTI DELLA SCENA, MUSICA E MEDIA', '004', 'Teatro -  Musica', 'LM', 'Corso di Laurea Magistrale', 69),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '982', 'ARTISTICO', 'L1', 'Corso di Laurea', 6),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', 'GEN', 'PERCORSO COMUNE', 'L1', 'Corso di Laurea', 3),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '3', 'CURRICULUM PRODUZIONI DIGITALI', 'L2', 'Corso di Laurea', 94),
('2026/2027', '010103', 'STUDI UMANISTICI', '005208', 'FILOLOGIA E LETTERATURE DELL''ANTICHITÀ', 'GEN', 'PERCORSO COMUNE', 'LS', 'Corso di Laurea Specialistica', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M23', 'CAM - CINEMA, ARTI DELLA SCENA, MUSICA E MEDIA', '001', 'Cinema e media', 'LM', 'Corso di Laurea Magistrale', 217),
('2026/2027', '010103', 'STUDI UMANISTICI', '006702', 'DAMS (DISCIPLINE DELL''ARTE DELLA MUSICA E DELLO SPETTACOLO), TELEVISIONE E NUOVI MEDIA', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2713M21', 'LANGUAGE TECHNOLOGIES AND DIGITAL HUMANITIES', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 39),
('2026/2027', '010103', 'STUDI UMANISTICI', '006302', 'DISCIPLINE DELL''ARTE, DELLA MUSICA E DELLO SPETTACOLO', '006', 'TEATRO', 'L2', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L31', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA E DELLO SPETTACOLO)', '113', 'CURRICULUM PROGETTUALE-PRODUTTIVO', 'L2', 'Corso di Laurea', 517),
('2026/2027', '010103', 'STUDI UMANISTICI', '2703L31', 'LETTERE', '101', 'Antico e medievale', 'L2', 'Corso di Laurea', 100),
('2026/2027', '010103', 'STUDI UMANISTICI', '005704', 'SCIENZE DELLA COMUNICAZIONE', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 1201),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '1058', 'PERSONALE', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005014', 'SCIENZE DELLA COMUNICAZIONE', '004', 'COMUNICAZ. PUBBLICA E DI IMPRESA', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L32', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA, DELLO SPETTACOLO E DEI MEDIA DIGITALI)', '1', 'Storia e culture dello spettacolo e dei media', 'L2', 'Corso di Laurea', 158),
('2026/2027', '010103', 'STUDI UMANISTICI', '2705L31', 'SCIENZE DELLA COMUNICAZIONE', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 906),
('2026/2027', '010103', 'STUDI UMANISTICI', '005509', 'LETTERATURA, FILOLOGIA E LINGUISTICA ITALIANA', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 65),
('2026/2027', '010103', 'STUDI UMANISTICI', '2702L31', 'CULTURE E LETTERATURE DEL MONDO MODERNO', '3', 'Scrittura creativa', 'L2', 'Corso di Laurea', 49),
('2026/2027', '010103', 'STUDI UMANISTICI', '005508', 'FILOLOGIA, LETTERATURE E STORIA DELL''ANTICHITÀ', '102', 'CURRICULUM STORICO', 'LM', 'Corso di Laurea Magistrale', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '2713M22', 'LANGUAGE TECHNOLOGIES AND DIGITAL HUMANITIES', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 110),
('2026/2027', '010103', 'STUDI UMANISTICI', '005705', 'CULTURE E LETTERATURE DEL MONDO MODERNO', '2', 'LINGUE E LETTERATURE MODERNE EUROAMERICANE', 'L2', 'Corso di Laurea', 39),
('2026/2027', '010103', 'STUDI UMANISTICI', '2703L31', 'LETTERE', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005301', 'LETTERE', '003', 'MODERNO E CONTEMPORANEO', 'L2', 'Corso di Laurea', 9),
('2026/2027', '010103', 'STUDI UMANISTICI', '2704L31', 'LINGUE E CULTURE DELL''ASIA E DELL''AFRICA', 'GEN', 'PERCORSO GENERICO', 'L2', 'Corso di Laurea', 242),
('2026/2027', '010103', 'STUDI UMANISTICI', '006009', 'D.A.M.S.', 'GEN', 'PERCORSO COMUNE', 'L1', 'Corso di Laurea', 9),
('2026/2027', '010103', 'STUDI UMANISTICI', '006009', 'D.A.M.S.', '1241', 'LINGUAGGI MULTIMEDIALI', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '984', 'TECNICHE DELLA COMUNICAZIONE', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005701', 'LETTERE', '103', 'LINGUISTICO', 'L2', 'Corso di Laurea', 33),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M21', 'CINEMA E MEDIA', '001', 'CINEMA E MEDIA', 'LM', 'Corso di Laurea Magistrale', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2702L31', 'CULTURE E LETTERATURE DEL MONDO MODERNO', '2', 'Lingue e letterature moderne euroamericane', 'L2', 'Corso di Laurea', 35),
('2026/2027', '010103', 'STUDI UMANISTICI', '2702M21', 'LETTERATURA, FILOLOGIA E LINGUISTICA ITALIANA', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 158),
('2026/2027', '010103', 'STUDI UMANISTICI', '2701L31', 'DAMS (DISCIPLINE DELLE ARTI, DELLA MUSICA E DELLO SPETTACOLO)', '114', 'CURRICULUM INFORMATICA E PRODUZIONI DIGITALI', 'L2', 'Corso di Laurea', 80),
('2026/2027', '010103', 'STUDI UMANISTICI', '005212', 'CULTURE MODERNE COMPARATE', 'GEN', 'PERCORSO COMUNE', 'LS', 'Corso di Laurea Specialistica', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '006001', 'MATERIE LETTERARIE', '1161', 'LETTERARIO', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '005701', 'LETTERE', '104', 'MODERNO E CONTEMPORANEO', 'L2', 'Corso di Laurea', 489),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '977', 'FILOLOGICO MOD.', 'L1', 'Corso di Laurea', 4),
('2026/2027', '010103', 'STUDI UMANISTICI', '005005', 'LETTERE', '1021', 'CURRIC.DISCIPL.ARTISTICHE', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '006302', 'DISCIPLINE DELL''ARTE, DELLA MUSICA E DELLO SPETTACOLO', '004', 'MUSICA', 'L2', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005705', 'CULTURE E LETTERATURE DEL MONDO MODERNO', '1', 'ARTI E LETTERATURE', 'L2', 'Corso di Laurea', 72),
('2026/2027', '010103', 'STUDI UMANISTICI', '005209', 'LETTERATURA, FILOLOGIA E LINGUISTICA ITALIANA', 'GEN', 'PERCORSO COMUNE', 'LS', 'Corso di Laurea Specialistica', 3),
('2026/2027', '010103', 'STUDI UMANISTICI', '2711M22', 'CAM - CINEMA, ARTI DELLA SCENA, MUSICA E MEDIA', '001', 'CINEMA E MEDIA', 'LM', 'Corso di Laurea Magistrale', 97),
('2026/2027', '010103', 'STUDI UMANISTICI', '005502', 'SCIENZE LINGUISTICHE', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 64),
('2026/2027', '010103', 'STUDI UMANISTICI', '006001', 'MATERIE LETTERARIE', '1162', 'STORICO', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '006001', 'MATERIE LETTERARIE', 'GEN', 'PERCORSO COMUNE', 'L1', 'Corso di Laurea', 3),
('2026/2027', '010103', 'STUDI UMANISTICI', '006009', 'D.A.M.S.', '1238', 'ARTE', 'L1', 'Corso di Laurea', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '005014', 'SCIENZE DELLA COMUNICAZIONE', '1066', 'COMUNICAZIONE PUBBLICA E DI IMPRESA', 'L1', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '2703L31', 'LETTERE', '104', 'Moderno e contemporaneo', 'L2', 'Corso di Laurea', 422),
('2026/2027', '010103', 'STUDI UMANISTICI', '006202', 'GEST.PROM.PATR.CINEMAT.AUDIOV.E MULT.', 'GEN', 'comune', 'LS', 'Corso di Laurea Specialistica', 1),
('2026/2027', '010103', 'STUDI UMANISTICI', '006702', 'DAMS (DISCIPLINE DELL''ARTE DELLA MUSICA E DELLO SPETTACOLO), TELEVISIONE E NUOVI MEDIA', '003', 'ARTE', 'L2', 'Corso di Laurea', 2),
('2026/2027', '010103', 'STUDI UMANISTICI', '005508', 'FILOLOGIA, LETTERATURE E STORIA DELL''ANTICHITÀ', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 16),
('2026/2027', '010103', 'STUDI UMANISTICI', '2704M21', 'FILOLOGIA, LETTERATURE E STORIA DELL''ANTICHITÀ', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 43),
('2026/2027', '010103', 'STUDI UMANISTICI', '2704M21', 'FILOLOGIA, LETTERATURE E STORIA DELL''ANTICHITÀ', 'GEN', 'PERCORSO GENERICO', 'LM', 'Corso di Laurea Magistrale', 43);

-- 2. PULIZIA: DISTINCT elimina la riga duplicata
DROP TABLE IF EXISTS iscritti;
CREATE TABLE iscritti AS SELECT DISTINCT * FROM iscritti_originale;

-- 3. CHECK: la colonna esito deve essere sempre OK
SELECT 'Righe nel file originale' AS controllo, 95 AS power_bi, (SELECT COUNT(*) FROM iscritti_originale) AS valore_sql,
       IF((SELECT COUNT(*) FROM iscritti_originale) = 95, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Righe senza il duplicato' AS controllo, 94 AS power_bi, (SELECT COUNT(*) FROM iscritti) AS valore_sql,
       IF((SELECT COUNT(*) FROM iscritti) = 94, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Totale studenti' AS controllo, 7312 AS power_bi, (SELECT SUM(totale) FROM iscritti) AS valore_sql,
       IF((SELECT SUM(totale) FROM iscritti) = 7312, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Codici di corso' AS controllo, 45 AS power_bi, (SELECT COUNT(DISTINCT codice_cds) FROM iscritti) AS valore_sql,
       IF((SELECT COUNT(DISTINCT codice_cds) FROM iscritti) = 45, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Studenti laurea triennale L2' AS controllo, 5939 AS power_bi, (SELECT SUM(totale) FROM iscritti WHERE tipo_corso_cod = 'L2') AS valore_sql,
       IF((SELECT SUM(totale) FROM iscritti WHERE tipo_corso_cod = 'L2') = 5939, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Studenti Scienze della Comunicazione' AS controllo, 2125 AS power_bi, (SELECT SUM(totale) FROM iscritti WHERE descrizione_cds = 'SCIENZE DELLA COMUNICAZIONE') AS valore_sql,
       IF((SELECT SUM(totale) FROM iscritti WHERE descrizione_cds = 'SCIENZE DELLA COMUNICAZIONE') = 2125, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Studenti Lettere' AS controllo, 1202 AS power_bi, (SELECT SUM(totale) FROM iscritti WHERE descrizione_cds = 'LETTERE') AS valore_sql,
       IF((SELECT SUM(totale) FROM iscritti WHERE descrizione_cds = 'LETTERE') = 1202, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Studenti nei codici 27...' AS controllo, 4752 AS power_bi, (SELECT SUM(totale) FROM iscritti WHERE codice_cds LIKE '27%') AS valore_sql,
       IF((SELECT SUM(totale) FROM iscritti WHERE codice_cds LIKE '27%') = 4752, 'OK', 'ERRORE') AS esito
UNION ALL
SELECT 'Codici con 10 studenti o meno' AS controllo, 17 AS power_bi, (SELECT COUNT(*) FROM (SELECT codice_cds FROM iscritti GROUP BY codice_cds HAVING SUM(totale) <= 10) AS piccoli) AS valore_sql,
       IF((SELECT COUNT(*) FROM (SELECT codice_cds FROM iscritti GROUP BY codice_cds HAVING SUM(totale) <= 10) AS piccoli) = 17, 'OK', 'ERRORE') AS esito;

-- La riga duplicata che e' stata scartata
SELECT codice_cds, descrizione_cds, descrizione_pds, totale, COUNT(*) AS volte
FROM iscritti_originale
GROUP BY anno, codice_dip, dipartimento, codice_cds, descrizione_cds, codice_pds,
         descrizione_pds, tipo_corso_cod, tipo_corso_des, totale
HAVING COUNT(*) > 1;

-- 4. LE 5 QUERY usate per i dati di Power BI

-- 1_tipo_corso
SELECT tipo_corso_cod,
       tipo_corso_des,
       SUM(totale) AS studenti,
       ROUND(100.0 * SUM(totale) / (SELECT SUM(totale) FROM iscritti), 2) AS percentuale
FROM iscritti
GROUP BY tipo_corso_cod, tipo_corso_des
ORDER BY studenti DESC;

-- 2_top10_corsi
SELECT descrizione_cds AS corso,
       COUNT(DISTINCT codice_cds) AS numero_codici,
       SUM(totale) AS studenti
FROM iscritti
GROUP BY descrizione_cds
ORDER BY studenti DESC
LIMIT 10;

-- 3_aree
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
ORDER BY studenti DESC;

-- 4_codici_nuovi_vecchi
SELECT CASE WHEN codice_cds LIKE '27%' THEN 'Codici 27...'
            ELSE 'Altri codici' END AS gruppo,
       COUNT(DISTINCT codice_cds) AS numero_codici,
       SUM(totale) AS studenti,
       ROUND(1.0 * SUM(totale) / COUNT(DISTINCT codice_cds), 1) AS media_per_codice
FROM iscritti
GROUP BY gruppo
ORDER BY studenti DESC;

-- 5_corsi_piccoli
SELECT codice_cds,
       descrizione_cds AS corso,
       tipo_corso_cod,
       SUM(totale) AS studenti
FROM iscritti
GROUP BY codice_cds, descrizione_cds, tipo_corso_cod
HAVING SUM(totale) <= 10
ORDER BY studenti DESC, codice_cds;
