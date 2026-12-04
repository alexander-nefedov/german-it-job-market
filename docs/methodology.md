# Methodologie – German IT Job Market Intelligence

**Datenstand:** November 2026 · **Untersuchungszeitraum:** Januar 2021 bis November 2026

Diese Dokumentation beschreibt die Datengrundlage, Aufbereitung und Berechnungsmethodik des Projekts. Die empirischen Ergebnisse stehen im [Analysebericht](../reports/it_job_market_analysis.md).

## 1. Datenquellen und Untersuchungsrahmen

Grundlage ist die Statistik der Bundesagentur für Arbeit (BA), „Arbeitsmarkt nach Berufen – Berufe-Heft“, Klassifikation der Berufe 2010 (Fassung 2020). Verarbeitet werden die monatlichen XLSX-Veröffentlichungen, Tabellenblatt 2.1, für Deutschland und Berlin. Der Untersuchungsumfang ist auf die Berufshauptgruppe 43 (Informatik- und IKT-Berufe) begrenzt. IT-nahe Tätigkeiten außerhalb dieser Gruppe sind nicht enthalten.

Die Berichtszeitpunkte sind monatliche statistische Stichtage, keine Monatsendbestände. Die Daten umfassen 71 Berichtsmonate und 8.712 Beobachtungen auf unterschiedlichen beruflichen Hierarchieebenen. Deutschland ohne Berlin wird rechnerisch abgeleitet und nicht als zusätzliche Quellregion gespeichert.

## 2. Datenaufbereitung

Die Verarbeitung erfolgt mit Python und pandas. Die Originaldateien bleiben in `data/raw/` erhalten. `scripts/03_extract_transform.py` extrahiert die relevanten Tabellenbereiche, filtert die beruflichen Kategorien, vereinheitlicht die Spalten und Datentypen und erstellt die konsolidierte Datei `data/processed/it_job_market_2021_2026.csv`.

Berufsschlüssel werden als Zeichenketten behandelt. Hierarchieebene und übergeordneter Berufsschlüssel werden aus der beruflichen Klassifikation abgeleitet. Berichtsdatum, Jahr, Monat, Region und Quelldatei ermöglichen die zeitliche und regionale Zuordnung sowie die Rückverfolgung der Beobachtungen.

Die vier numerischen Arbeitsmarktkennzahlen werden als nullable Ganzzahlen verarbeitet. Je Kennzahl wird zusätzlich der Veröffentlichungsstatus gespeichert. Die aufbereitete CSV dient als Schnittstelle zur relationalen Datenbank; eine zusätzliche Staging-Tabelle ist nicht Bestandteil der Architektur.

## 3. Datenqualität

| Quellwert | Numerischer Wert | Status |
|---|---|---|
| Veröffentlichte positive Zahl | Originalwert | `reported` |
| `-` (kein Bestand bzw. Zugang) | 0 | `zero` |
| `*` (statistische Geheimhaltung) | NULL | `suppressed` |
| Fehlende Angabe | NULL | `missing` |

Geheim gehaltene Werte können auch durch sekundäre Geheimhaltung entstehen. Sie werden weder geschätzt noch pauschal als kleine positive Zahlen interpretiert. Nicht veröffentlichte Kategorien sind nicht mit Nullwerten gleichzusetzen.

Die Aufbereitung wird durch Struktur- und Werteprüfungen sowie SQL-Kontrollen der Dimensionen und Faktentabelle begleitet. Referenzen: SQL-Skript zur Dimensionskontrolle, `sql/05_validate_fact.sql` und die Audit-Protokolle im Verzeichnis `reports/`.

Stand nach der Aktualisierung vom 01.12.2026:

| Objekt | Anzahl |
|---|---:|
| Quelldateien / Berichtsperioden | 71 |
| CSV- und Faktendatensätze (jeweils) | 8.712 |
| Deutschland | 4.521 |
| Berlin | 4.191 |
| Berufliche Kategorien | 64 |
| Regionen | 2 |

Die erfolgreiche technische Validierung bedeutet nicht, dass alle beruflichen Unterkategorien vollständig veröffentlicht sind. Die Verfügbarkeit wird kennzahlenspezifisch beurteilt.

## 4. Datenmodell und Aggregation

Das MySQL-Modell folgt einem dimensionalen Schema mit einer Faktentabelle und drei Dimensionen:

| Tabelle | Funktion / Schlüssel |
|---|---|
| `fact_job_market` | Kennzahlen, Statusfelder und Quelldatei; zusammengesetzter Primärschlüssel aus `occupation_code`, `region_id`, `date_id` |
| `dim_occupation` | Berufsschlüssel, Bezeichnung, Hierarchieebene, `parent_code`; Primärschlüssel `occupation_code` |
| `dim_region` | Region; Primärschlüssel `region_id` |
| `dim_date` | Berichtsdatum, Jahr, Monat; Primärschlüssel `date_id` |

Die Fremdschlüssel verbinden die Faktentabelle mit den Dimensionen. Die berufliche Dimension enthält zusätzlich eine selbstreferenzierende Hierarchie. Die vier Ebenen (2 bis 5) umfassen 1 Berufshauptgruppe, 4 Berufsgruppen, 22 Berufsuntergruppen und 37 Berufsgattungen.

Eine Beobachtung entspricht einer beruflichen Kategorie in einer Region zu einem Berichtszeitpunkt. Über- und untergeordnete Berufskategorien dürfen nicht gemeinsam summiert werden. Für aggregierte Analysen werden die veröffentlichten Werte der jeweils geeigneten Hierarchieebene verwendet. In Power BI berücksichtigt die Kennzahlenlogik bei hierarchischer Auswahl die jeweils obersten ausgewählten Berufsschlüssel, um Doppelzählungen zu vermeiden. Unterkategorien können wegen der Veröffentlichungspraxis und Geheimhaltung unvollständig sein.

## 5. Kennzahlen und Berechnungsmethodik

### 5.1 Basiskennzahlen

| Kennzahl | Feld | Bedeutung |
|---|---|---|
| Arbeitslose (AL) | `unemployed` | Registrierter Bestand |
| Arbeitsuchende (AS) | `job_seekers` | Registrierter Bestand |
| Gemeldete Arbeitsstellen (V) | `vacancies` | Bestand gemeldeter Stellen |
| Stellenzugang (12M) | `vacancies_inflow_12m` | Zugang der jeweils letzten zwölf Monate |

Arbeitslose und Arbeitsuchende sind keine disjunkten Gruppen und werden nicht addiert. Der Stellenzugang ist eine Stromgröße über ein rollierendes Zeitfenster und wird direkt aus der BA-Statistik übernommen. Er wird nicht aus der Veränderung des Stellenbestandes berechnet.

### 5.2 Abgeleitete Kennzahlen

| Kennzahl | Berechnung |
|---|---|
| AL je Stelle | AL / V |
| AS je Stelle | AS / V |
| Absolute Veränderung | aktueller Wert − Vergleichswert |
| Relative Veränderung (%) | (aktueller Wert / Vergleichswert − 1) × 100 |
| Entwicklungsindex | aktueller Wert / Basiswert × 100 |
| Strukturanteil (%) | Teilwert / Bezugswert × 100 |

Bei einem Nenner von null oder fehlenden erforderlichen Werten ist eine Relation bzw. relative Veränderung nicht definiert. Fehlende Werte werden nicht durch Null ersetzt. Monats- und Vorjahresveränderungen beziehen sich auf den jeweiligen Vormonat bzw. Vorjahresmonat.

Arbeitsmarktrelationen sind rechnerische Indikatoren des registrierten Arbeitsmarktes, keine tatsächlichen Bewerberzahlen je Stelle oder Einstellungswahrscheinlichkeiten.

### 5.3 Indexierung

Für alle vier Basiskennzahlen gilt der Jahresdurchschnitt 2021 = 100. Der Basiswert ist das arithmetische Mittel der zwölf Monatswerte des Basisjahres im jeweiligen regionalen und beruflichen Bezugsrahmen. Die Basis bleibt bei Vergleichen verkürzter Berichtszeiträume unverändert.

Beim Stellenzugang (12M) ist der Basiswert der Durchschnitt von zwölf überlappenden Zwölfmonatssummen. Er ist nicht mit der Summe der im Kalenderjahr 2021 neu gemeldeten Stellen gleichzusetzen. Rollierende Zwölfmonatssummen werden nicht über mehrere Berichtsmonate addiert.

## 6. Zeitliche Vergleichbarkeit

Bestandskennzahlen werden für Jahresbetrachtungen als arithmetisches Mittel der monatlichen Bestände dargestellt. Jährliche Arbeitsmarktrelationen werden als Verhältnis der durchschnittlichen Bestände berechnet (z. B. Mittelwert AS / Mittelwert V), nicht als arithmetisches Mittel der monatlichen Relationen.

Für den Vergleich mit dem unvollständigen Berichtsjahr 2026 werden für alle Jahre die Monate Januar bis November herangezogen. In den entsprechenden Power-BI-Visualisierungen wird der Vergleichszeitraum anhand des letzten verfügbaren Monats angepasst. Der Index für Januar bis November 2021 kann daher vom Wert 100 abweichen, da der Basiswert den gesamten Jahresdurchschnitt 2021 darstellt.

Einzelne Monatswerte und Jahresdurchschnitte sind ausdrücklich zu unterscheiden. Vergleiche einzelner Monate können saisonal beeinflusst sein. Bei lückenhaften Unterkategorien beziehen sich Mittelwerte auf verfügbare Beobachtungen; Unterschiede in der Abdeckung können die Vergleichbarkeit einschränken.

## 7. Regionale Vergleichbarkeit

Deutschland umfasst Berlin. Für ergänzende Vergleiche wird Deutschland ohne Berlin aus den additiven Basiskennzahlen berechnet:

- Restgebiet = Deutschland − Berlin, jeweils für dieselbe Kennzahl, Berufskategorie und Berichtsperiode.
- Relationen des Restgebiets werden aus den abgeleiteten Beständen neu berechnet, nicht durch Subtraktion regionaler Relationen.
- Berliner Anteil (%) = Berlin / Deutschland × 100.
- Absolute regionale Differenz = Relation Berlin − Relation Deutschland.
- Relatives regionales Verhältnis = Relation Berlin / Relation Deutschland.

Bei Jahresvergleichen werden regionale Anteile aus den durchschnittlichen Monatswerten identischer Berichtszeiträume berechnet. Absolute Differenz und relatives Verhältnis können sich unterschiedlich entwickeln. Das Bundesgebiet und das Restgebiet sind heterogene Vergleichsräume; sie ersetzen keinen Vergleich strukturell ähnlicher Städte.

## 8. Analytische Granularität

Die vollständige verfügbare Granularität bleibt im Datenmodell erhalten. Der analytische Umfang wird dagegen nach Datenverfügbarkeit und inhaltlicher Validität begrenzt:

| Ebene | Analyseumfang |
|---|---|
| 2–3 | Arbeitskräfteangebot, gemeldete Nachfrage und Arbeitsmarktrelationen |
| 4–5 | Ausschließlich gemeldete Nachfrage: Bestände, Zugänge, Dynamik und Struktur |

Die Entscheidung vom 01.12.2026 basiert auf einer Untersuchung der Datenverfügbarkeit, zeitlichen Abdeckung, Fallzahlen und Interpretierbarkeit. Der zunächst diskutierte Mindestbestand von elf Stellen wurde nicht als allgemeines Ausschlusskriterium übernommen. Der vollständige Entscheidungsprozess ist in [Auswahl und Begründung der analytischen Granularität](analytical_granularity.md) dokumentiert.

Die Analyse nach Anforderungsniveau verwendet verfügbare Daten der Ebene 5. Die Kategorien Fachkraft, Spezialist und Experte beschreiben die Komplexität beruflicher Tätigkeiten, nicht den individuellen Bildungsabschluss oder die Seniorität. Prozentuale Anteile beziehen sich auf die verfügbaren Werte. Die historische Abdeckungsprüfung der Stellenbestände auf Ebene 5 ergab im Untersuchungszeitraum mindestens 97,45 % für Berlin und 99,95 % für Deutschland; daraus folgt keine vollständige Abdeckung jeder einzelnen Berufsgattung oder anderer Kennzahlen.

## 9. Methodische Limitationen

- Die Statistik bildet nur den registrierten Arbeitsmarkt ab. Nicht gemeldete Stellen und nicht registrierte Arbeitskräfte sind nicht enthalten.
- Die berufliche Zuordnung von Arbeitsuchenden anhand des Zielberufs bildet nicht ihr vollständiges Suchspektrum ab. Tatsächliche Bewerbungen, Matching und Einstellungen sind nicht beobachtbar.
- Geheimhaltung, fehlende Kategorien und kleine Fallzahlen begrenzen die Aussagekraft tieferer Gliederungsebenen. Die BA veröffentlicht nicht grundsätzlich sämtliche Unterkategorien; Summen verfügbarer Unterkategorien können von übergeordneten Beständen abweichen.
- Änderungen der Berufsklassifikation und der statistischen Erfassung können Zeitvergleiche beeinflussen. Die BA weist unter anderem auf Einschränkungen bei der Erfassung beruflicher Merkmale im Zusammenhang mit der Registrierung ukrainischer Staatsangehöriger ab Juni 2022 hin.
- Regionale Wirtschaftsstruktur und Meldeverhalten können die Vergleichbarkeit beeinflussen.
- Die Untersuchung ist deskriptiv; sie identifiziert Entwicklungen und Zusammenhänge, aber keine kausalen Wirkungen.

## 10. Datenaktualisierung und Reproduzierbarkeit

Die monatliche Aktualisierung umfasst Download, vollständige Neuerstellung der konsolidierten CSV, UPSERT der Dimensionen, inkrementelles Laden neuer Berichtsperioden in die Faktentabelle und SQL-Ergebniskontrolle. Die einzelnen Schritte werden derzeit manuell ausgeführt. Historische Korrekturen und Lücken in bereits geladenen Perioden werden nicht automatisch übernommen.

Die konkreten Befehle, Transaktionsgrenzen, technischen Einschränkungen und das Aktualisierungsprotokoll stehen in [Monatliche Datenaktualisierung](monthly_data_update.md).

Die SQL-Analysen und das Power-BI-Modell verwenden die aufbereitete relationale Datenbasis. Der statische Analysebericht dokumentiert den jeweiligen Datenstand; seine Texte und Abbildungen müssen bei einer späteren Veröffentlichung neuer Ergebnisse entsprechend aktualisiert werden.
