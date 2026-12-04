# German IT Job Market Intelligence

**Datenbasierte Analyse des IT-Arbeitsmarktes in Deutschland und Berlin**

Python · pandas · MySQL · SQL · Power BI · DAX

**Datenstand: November 2026** | Januar 2021 – November 2026

## Projektüberblick

Wie hat sich der IT-Arbeitsmarkt seit 2021 verändert? Wo unterscheiden sich Berlin und das Bundesgebiet, und welche Berufsgruppen und Anforderungsniveaus zeigen besonders ausgeprägte Veränderungen?

Dieses End-to-End-Data-Analytics-Projekt untersucht diese Fragen anhand der amtlichen Statistik der Bundesagentur für Arbeit (BA). Es verbindet eine monatlich erweiterbare Datenpipeline mit einem relationalen Datenmodell, SQL-Analysen, einem interaktiven Power-BI-Bericht und einer fachlichen Interpretation der Ergebnisse.

[**Zum vollständigen Analysebericht →**](reports/it_job_market_analysis.md) · [Methodologie](docs/methodology.md)

| Berichtsmonate | Datensätze | Berufliche Kategorien | Power-BI-Seiten |
|---:|---:|---:|---:|
| 71 | 8.712 | 64 | 6 |
## Power BI Dashboard

![IT-Arbeitsmarkt – Überblick](reports/images/dashboard_overview.png)

## Zentrale Erkenntnisse

![Entwicklung von Angebot und Nachfrage in Berlin](reports/images/01_supply_and_demand.png)

*Berlin, Januar 2021 – November 2026. Index: Jahresdurchschnitt 2021 = 100. Quelle: Statistik der BA, eigene Darstellung in Power BI.*

- **Wachsendes Ungleichgewicht:** Von Januar 2021 bis November 2026 stieg die Zahl der registrierten Arbeitsuchenden in Berlin um 115,5 % und bundesweit um 105,2 %. Der gemeldete Stellenbestand stieg in Berlin lediglich um 7,7 % und sank bundesweit um 19,4 %.
- **Wendepunkt 2022:** Im Vergleich der jeweiligen Monate Januar–November sank der durchschnittliche Stellenbestand zwischen 2022 und 2026 in Berlin um 40,7 % und bundesweit um 49,0 %. Die durchschnittliche Zahl der Arbeitsuchenden hat sich in beiden Regionen mehr als verdoppelt.
- **Regionale Disparität:** Zwischen 2022 und 2026 sank das relative Verhältnis der Berliner zur bundesweiten Arbeitsuchenden-Stellen-Relation von 2,53 auf 2,17, während die absolute Differenz von 2,89 auf 9,51 stieg (jeweils Januar–November).
- **Berufsspezifische Unterschiede:** Im November 2026 kamen in Berlin in der Softwareentwicklung 44,26 registrierte Arbeitsuchende auf eine gemeldete Stelle, in der IT-Systemanalyse dagegen 8,86.
- **Struktureller Wandel:** Der Anteil der Spezialistenstellen an den verfügbaren Stellenwerten der Ebene 5 stieg in Berlin von 15,7 % (2023) auf 38,0 % (2026), jeweils Januar–November.

Die Ergebnisse beziehen sich auf den registrierten Arbeitsmarkt. Die Relationen sind keine tatsächlichen Bewerberzahlen pro Stelle und keine individuellen Einstellungschancen.

## Power BI

Der interaktive Bericht umfasst sechs Seiten:

| Seite | Inhalt |
|---|---|
| 01 – Arbeitsmarktüberblick | Zentrale KPIs, Angebot und Nachfrage, Arbeitsmarktrelationen |
| 02 – Zeitliche Entwicklung | Monatsentwicklung und Vorjahresveränderungen |
| 03 – Regionaler Vergleich | Nachfrageindizes, regionale Anteile und Disparitäten |
| 04 – Berufsstruktur | Berufsgruppenvergleich und hierarchischer Drill-down der Nachfrage |
| 05 – Anforderungsniveau | Nachfrage nach Fachkraft, Spezialist und Experte |
| 06 – Methodik & Datenquellen | Definitionen, Berechnungsgrundlagen und Einschränkungen |

![Regionale Disparität zwischen Berlin und Deutschland](reports/images/03_regional_disparity.png)

*Vergleichszeitraum Januar–November. Quelle: Statistik der BA, eigene Darstellung in Power BI.*

Weitere Visualisierungen und ihre Interpretation enthält der [Analysebericht](reports/it_job_market_analysis.md).

## Technologie-Stack

| Technologie | Einsatz |
|---|---|
| Python / pandas | Download, Extraktion, Transformation, Validierung und Datenbeladung |
| MySQL | Relationale Speicherung, dimensionale Modellierung und inkrementelle Aktualisierung |
| SQL | Datenkontrolle, Zeitreihen-, Regional- und Berufsgruppenanalysen |
| Power BI / DAX | Semantisches Modell, dynamische Kennzahlen, Filter und Visualisierung |
| Git / Markdown | Versionsverwaltung und Projektdokumentation |

## Datenbasis

- Quelle: Statistik der Bundesagentur für Arbeit, „Arbeitsmarkt nach Berufen – Berufe-Heft“, Tabellenblatt 2.1.
- Berufsklassifikation: KldB 2010, Fassung 2020; Berufshauptgruppe 43 – Informatik- und IKT-Berufe.
- Regionen: Deutschland und Berlin; Deutschland ohne Berlin wird rechnerisch abgeleitet.
- Kennzahlen: registrierte Arbeitslose, Arbeitsuchende, gemeldete Arbeitsstellen und rollierender Stellenzugang (12 Monate).

## Datenarchitektur

```mermaid
flowchart LR
    A[BA: XLSX] --> B[Python / pandas: ETL]
    B --> C[Validierte CSV]
    C --> D[MySQL: Star Schema]
    D --> E[SQL-Analyse]
    D --> F[Power BI / DAX]
    E --> G[Analysebericht]
    F --> G
```

Das dimensionale Datenmodell besteht aus `fact_job_market` und den drei Dimensionen `dim_date`, `dim_region` und `dim_occupation`. Eine Beobachtung entspricht einer beruflichen Kategorie in einer Region zu einem Berichtszeitpunkt. Die berufliche Hierarchie bleibt bis zur fünften Ebene erhalten.

## Methodische Entscheidungen

- Jahresvergleiche verwenden identische Berichtsmonate; Indexbasis ist der vollständige Jahresdurchschnitt 2021 (= 100).
- Jährliche Arbeitsmarktrelationen werden als Verhältnis durchschnittlicher Monatsbestände berechnet.
- Überlappende Zwölfmonatssummen werden nicht addiert; berufliche Hierarchieebenen werden nicht gemeinsam summiert.
- Statistisch geheim gehaltene und fehlende Werte bleiben von echten Nullwerten unterscheidbar.
- Die analytische Granularität wurde anhand der Datenverfügbarkeit, Fallzahlen und inhaltlichen Aussagekraft bewertet: Ebenen 2–3 für Angebot, Nachfrage und Relationen; Ebenen 4–5 ausschließlich für die gemeldete Nachfrage. Die vollständige verfügbare Granularität bleibt gespeichert.

Details: [Methodologie](docs/methodology.md) und [Auswahl und Begründung der analytischen Granularität](docs/analytical_granularity.md).

## Repository-Struktur

```text
german-it-job-market/
├── data/                 # Rohdaten, aufbereitete Daten, Referenzen
├── scripts/              # Python-Datenpipeline
├── sql/                  # Datenmodell, Validierung und Analyse
├── notebooks/            # Explorative Arbeit
├── powerbi/              # Power-BI-Artefakte
├── docs/                 # Methodik und Aktualisierungsanleitung
├── reports/              # Analysebericht und Visualisierungen
│   ├── images/
│   └── it_job_market_analysis.md
├── .env.example
├── .gitignore
└── README.md
```

## Reproduzierbarkeit und Aktualisierung

Voraussetzungen: Python mit den benötigten Projektbibliotheken, MySQL und Power BI Desktop. Die lokale Datenbankverbindung muss eingerichtet sein; Zugangsdaten gehören nicht in das öffentliche Repository.

Für die erstmalige Einrichtung werden die SQL-Skripte zur Erstellung der Datenbank, Dimensionen und Faktentabelle (`sql/01_create_database.sql` bis `sql/03_create_fact_table.sql`) ausgeführt.

Der reguläre monatliche Aktualisierungsprozess wird aus dem Projektstammverzeichnis gestartet:

```bash
python scripts/07_download_source_data.py
python scripts/03_extract_transform.py
python scripts/09_load_dimensions.py
python scripts/10_load_fact.py
```

Anschließend erfolgen die SQL-Ergebniskontrolle mit `sql/05_validate_fact.sql` und die Aktualisierung des Power-BI-Modells. Der Ablauf wird derzeit manuell angestoßen; historische Korrekturen werden nicht automatisch übernommen.

Siehe [Monatliche Datenaktualisierung](docs/monthly_data_update.md) für den vollständigen Ablauf und seine Einschränkungen.

## Dokumentation

| Dokument | Inhalt |
|---|---|
| [Analysebericht](reports/it_job_market_analysis.md) | Ergebnisse, Interpretation und Handlungsempfehlungen |
| [Methodologie](docs/methodology.md) | Datenaufbereitung, Modellierung und Berechnungsmethodik |
| [Analytische Granularität](docs/analytical_granularity.md) | Datenbasierter methodischer Entscheidungsprozess |
| [Monatliche Datenaktualisierung](docs/monthly_data_update.md) | Aktualisierungsprozess und Protokoll |

## Ausblick

Mögliche Erweiterungen sind zusätzliche Regionen, IT-nahe Berufsgruppen außerhalb der KldB-Gruppe 43 sowie ergänzende Daten zu Online-Stellenanzeigen und nachgefragten Kompetenzen. Die bestehende Datenpipeline bildet die Grundlage für die regelmäßige Fortschreibung der Untersuchung.
