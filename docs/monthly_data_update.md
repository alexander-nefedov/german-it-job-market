# Monatliche Datenaktualisierung

## 1. Zielsetzung

Die monatliche Datenaktualisierung dient der kontinuierlichen Erweiterung der Datengrundlage des Projekts **German IT Job Market Intelligence**.

Der Aktualisierungsprozess umfasst den Download neuer Quelldateien, die Datenaufbereitung, die Aktualisierung der MySQL-Datenbank sowie die abschließende Ergebniskontrolle.

## 2. Datenquelle

- Bundesagentur für Arbeit (BA)
- Statistik: Arbeitsmarkt nach Berufen
- Klassifikation der Berufe 2010 (KldB 2010)
- Berufsgruppe 43: Informatik- und andere IKT-Berufe
- Untersuchungsregionen: Deutschland und Berlin
- Beginn des Untersuchungszeitraums: Januar 2021
- Aktualisierungsintervall: monatlich

## 3. Aktualisierungsprozess

Alle Python-Skripte werden aus dem Projektstammverzeichnis ausgeführt.

### Schritt 1: Download der Quelldateien

`python scripts/07_download_source_data.py`

Der Berichtszeitraum wird dynamisch bestimmt. Bereits vorhandene Dateien werden nicht erneut heruntergeladen.

Neue Quelldateien werden im Verzeichnis `data/raw/` gespeichert.

### Schritt 2: Datenextraktion und Transformation

`python scripts/03_extract_transform.py`

Alle vorhandenen Quelldateien werden verarbeitet, transformiert und validiert.

Die konsolidierte CSV-Datei wird vollständig neu erstellt:

`data/processed/it_job_market_2021_2026.csv`

### Schritt 3: Aktualisierung der Dimensionstabellen

`python scripts/09_load_dimensions.py`

Die Dimensionstabellen werden mittels UPSERT aktualisiert:

- dim_occupation
- dim_region
- dim_date

Neue Datensätze werden eingefügt. Bestehende Datensätze werden bei Bedarf aktualisiert.

### Schritt 4: Inkrementelle Aktualisierung der Faktentabelle

`python scripts/10_load_fact.py`

Der zuletzt geladene Berichtszeitpunkt wird anhand von MAX(date_id) in der Faktentabelle ermittelt.

Im regulären Aktualisierungsprozess werden ausschließlich Datensätze mit einem späteren Berichtsdatum geladen.

Die Datenbeladung erfolgt mittels UPSERT.

### Schritt 5: Ergebniskontrolle

SQL-Skript: `sql/05_validate_fact.sql`

Die abschließende Kontrolle umfasst:

- Anzahl der Datensätze je Region
- Anzahl der Berichtsperioden
- Letztes verfügbares Berichtsdatum
- Anzahl der Datensätze des neuesten Berichtszeitraums

Die Ergebnisse werden mit den erwarteten Werten aus der aufbereiteten Datengrundlage verglichen.

## 4. Transaktionssicherheit und Wiederholbarkeit

Die Aktualisierung der Dimensionstabellen und der Faktentabelle erfolgt jeweils innerhalb einer eigenen Datenbanktransaktion.

Bei erfolgreicher Verarbeitung werden die Änderungen mittels COMMIT gespeichert. Bei einem Fehler wird die jeweilige Transaktion mittels ROLLBACK zurückgesetzt.

Die Ladeskripte können im regulären sequenziellen Aktualisierungsprozess erneut ausgeführt werden, ohne zusätzliche Datensätze mit identischen Primärschlüsseln zu erzeugen.

## 5. Aktuelle Einschränkungen

- Historische Quelldateien werden nicht automatisch erneut heruntergeladen.
- Nachträgliche Änderungen historischer Daten werden nicht automatisch erkannt oder übernommen.
- Fehlende Datensätze innerhalb bereits geladener Berichtsperioden werden nicht automatisch ergänzt.
- Die konsolidierte CSV-Datei wird bei jeder Aktualisierung vollständig neu erstellt.
- Dimensionstabellen und Faktentabelle werden in getrennten Transaktionen aktualisiert.
- Der Dateiname der konsolidierten CSV-Datei enthält derzeit den festen Zeitraum 2021–2026.
- Die Ausführung der einzelnen Prozessschritte erfolgt derzeit manuell.

## 6. Aktualisierungsprotokoll

### Aktualisierung vom 01.12.2026

Neu hinzugefügter Berichtsmonat: November 2026.

| Kennzahl | Vorher | Nachher |
|---|---:|---:|
| Quelldateien | 70 | 71 |
| Berichtsperioden | 70 | 71 |
| CSV-Datensätze | 8.590 | 8.712 |
| dim_occupation | 64 | 64 |
| dim_region | 2 | 2 |
| dim_date | 70 | 71 |
| fact_job_market | 8.590 | 8.712 |
| Datensätze Deutschland | 4.458 | 4.521 |
| Datensätze Berlin | 4.132 | 4.191 |

Neu geladene Datensätze: 122.

- Deutschland: 63
- Berlin: 59

Aktueller Untersuchungszeitraum: 15.01.2021 bis 15.11.2026.

Ergebnis: Datenaktualisierung erfolgreich abgeschlossen und mittels SQL-Abfrage validiert.