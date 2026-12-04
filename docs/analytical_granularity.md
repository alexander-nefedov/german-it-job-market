# Auswahl und Begründung der analytischen Granularität

## 1. Zielsetzung

Ziel dieser methodischen Untersuchung ist die Bestimmung einer geeigneten analytischen Granularität für die Untersuchung des Arbeitsmarktes im Bereich Informatik und IKT-Berufe in Deutschland und Berlin.

Die Auswahl der Analyseebene erfolgt anhand der Datenverfügbarkeit, der zeitlichen Abdeckung, der Größenordnung der beobachteten Berufssegmente sowie der inhaltlichen Aussagekraft der verwendeten Kennzahlen.

Eine höhere Datengranularität führt nicht zwangsläufig zu einer höheren analytischen Aussagekraft.

## 2. Ausgangssituation

Die Datenbasis umfasst die Berufshauptgruppe 43 der Klassifikation der Berufe 2010 (KldB 2010) mit vier Hierarchieebenen:

| Ebene | Bezeichnung | Anzahl der Kategorien |
|---|---|---:|
| 2 | Berufshauptgruppe | 1 |
| 3 | Berufsgruppe | 4 |
| 4 | Berufsuntergruppe | 22 |
| 5 | Berufsgattung | 37 |

Insgesamt enthält das Datenmodell 64 berufliche Kategorien.

Der Untersuchungszeitraum umfasst zum Zeitpunkt der methodischen Entscheidung 71 Berichtsmonate von Januar 2021 bis November 2026.

## 3. Bewertung der analytischen Eignung

Vor Beginn der berufsspezifischen Analyse wurde eine datenbasierte Untersuchung der verfügbaren Hierarchieebenen durchgeführt.

Die Bewertung berücksichtigt folgende Kriterien:

- Zeitliche Abdeckung der Berufssegmente
- Verfügbarkeit numerischer Werte
- Geheimhaltungsbedingte Unterdrückung einzelner Werte
- Größenordnung der gemeldeten Arbeitsstellen
- Sensitivität abgeleiteter Kennzahlen gegenüber kleinen absoluten Veränderungen
- Regionale Vergleichbarkeit
- Inhaltliche Validität der analytischen Kennzahlen

Die Untersuchung wurde mithilfe einer SQL-Abfrage in `sql/10_occupational_analysis.sql` durchgeführt.

## 4. Ergebnisse der Untersuchung

Auf der dritten Hierarchieebene liegen für alle vier Berufsgruppen in beiden Untersuchungsregionen vollständige Zeitreihen vor. Sowohl die Bestände als auch die Zugänge gemeldeter Arbeitsstellen sind für sämtliche Berichtsmonate verfügbar.

Auf den Hierarchieebenen 4 und 5 nimmt die Datenverfügbarkeit insbesondere für Berlin deutlich ab.

Einzelne Berufssegmente weisen geringe Stellenbestände, unterdrückte Werte, Nullwerte oder unvollständige Zeitreihen auf.

Beispielsweise beträgt die durchschnittliche Anzahl der gemeldeten Arbeitsstellen in Berlin für die Berufsuntergruppe Webadministration (4336) lediglich 0,13 Stellen je Berichtsmonat mit verfügbarem Zahlenwert.

Solche Größenordnungen erschweren insbesondere die Interpretation relativer Veränderungen und abgeleiteter Arbeitsmarktrelationen.

## 5. Inhaltliche Validität der Arbeitsmarktrelationen

Die berufliche Zuordnung registrierter Arbeitsloser und Arbeitsuchender erfolgt anhand des Zielberufs. Gemeldete Arbeitsstellen werden ebenfalls beruflichen Kategorien der KldB zugeordnet.

Der registrierte Zielberuf bildet jedoch nicht zwangsläufig das gesamte tatsächliche berufliche Suchspektrum einer Person ab.

Arbeitsuchende können sich gleichzeitig auf Stellen in unterschiedlichen Berufsgruppen, Berufsuntergruppen und Berufsgattungen bewerben.

Die verfügbaren Daten enthalten keine Informationen über:

- Tatsächliche Bewerbungen auf einzelne Arbeitsstellen
- Alternative berufliche Suchrichtungen
- Individuelle berufliche Mobilität
- Übereinstimmung zwischen Bewerberprofilen und Stellenanforderungen
- Individuelle Einstellungschancen

Die Arbeitslosen-Stellen-Relation und die Arbeitsuchenden-Stellen-Relation beschreiben daher ausschließlich rechnerische Verhältnisse innerhalb des registrierten Arbeitsmarktes.

Sie sind weder als Anzahl tatsächlicher Bewerber pro Arbeitsstelle noch als individuelle Beschäftigungswahrscheinlichkeit zu interpretieren.

## 6. Methodischer Entscheidungsprozess

Ursprünglich war vorgesehen, die Analyse der Arbeitsmarktrelationen auf geeignete Berufsuntergruppen und Berufsgattungen auszuweiten.

Als vorläufiges Auswahlkriterium wurde unter anderem ein monatlicher Mindestbestand von elf gemeldeten Arbeitsstellen diskutiert. Dieser Schwellenwert hätte die relative Veränderung einer Arbeitsmarktrelation bei einer Verringerung des Stellenbestandes um eine Stelle auf maximal zehn Prozent begrenzt.

Die anschließende Betrachtung der inhaltlichen Validität zeigte jedoch, dass eine ausreichende Datenverfügbarkeit und geringe rechnerische Sensitivität allein keine hinreichende Grundlage für eine belastbare Interpretation berufsspezifischer Arbeitsmarktrelationen darstellen.

Aus diesem Grund wurde die ursprüngliche analytische Strategie überarbeitet.

Auf den Hierarchieebenen 4 und 5 wird auf die Analyse des registrierten Arbeitskräfteangebots sowie auf die Berechnung von Arbeitsmarktrelationen verzichtet.

Der ursprünglich diskutierte Mindestbestand von elf Arbeitsstellen wird damit nicht als allgemeines Ausschlusskriterium übernommen.

## 7. Festgelegte analytische Granularität

| Ebene | Analytische Funktion | Untersuchungsumfang |
|---|---|---|
| 2 | Strategische Analyseebene | Gesamtmarktanalyse |
| 3 | Zentrale Analyseebene | Vergleich der vier Berufsgruppen |
| 4 | Erweiterte Analyseebene | Differenzierte Analyse der gemeldeten Arbeitskräftenachfrage |
| 5 | Explorative Analyseebene | Selektive Untersuchung einzelner Berufsgattungen und Anforderungsniveaus |

### 7.1. Hierarchieebenen 2 und 3

Auf diesen Ebenen werden folgende Kennzahlen untersucht:

- Bestand an Arbeitslosen
- Bestand an Arbeitsuchenden
- Bestand an gemeldeten Arbeitsstellen
- Gleitender Stellenzugang über zwölf Monate
- Zeitliche Entwicklung der Kennzahlen
- Strukturelle und regionale Anteile
- Arbeitslosen-Stellen-Relation
- Arbeitsuchenden-Stellen-Relation
- Regionale Unterschiede der Arbeitsmarktrelationen

Arbeitsmarktrelationen dienen ausschließlich als ergänzende Indikatoren des registrierten Arbeitsmarktes.

### 7.2. Hierarchieebenen 4 und 5

Auf diesen Ebenen konzentriert sich die Analyse ausschließlich auf die registrierte Arbeitskräftenachfrage:

- Bestand an gemeldeten Arbeitsstellen
- Gleitender Stellenzugang über zwölf Monate
- Absolute und relative Veränderungen
- Entwicklungsindizes
- Berufsspezifische Strukturanteile
- Regionale Unterschiede der gemeldeten Arbeitskräftenachfrage

Eine Analyse des Arbeitskräfteangebots sowie die Berechnung von Arbeitslosen-Stellen-Relationen und Arbeitsuchenden-Stellen-Relationen sind auf diesen Ebenen nicht Bestandteil des festgelegten Analyseumfangs.

## 8. Umgang mit eingeschränkter Datenverfügbarkeit

Die analytische Eignung wird kennzahlenspezifisch bewertet.

Eine eingeschränkte Verfügbarkeit der Stellenbestände führt beispielsweise nicht automatisch zum Ausschluss einer Berufsgruppe aus der Analyse des Stellenzugangs.

Dabei gelten folgende Grundsätze:

- Unterdrückte Werte werden nicht als Nullwerte interpretiert.
- Fehlende Beobachtungen werden nicht automatisch ergänzt.
- Relative Veränderungen bei kleinen Ausgangswerten werden vorsichtig interpretiert.
- Vergleiche erfolgen auf Grundlage geeigneter und vergleichbarer Berichtszeiträume.
- Überlappende gleitende Zwölfmonatssummen werden nicht addiert.
- Berufliche Hierarchieebenen werden nicht gemeinsam summiert.
- Die veröffentlichten Unterkategorien werden nicht grundsätzlich als vollständige Aufgliederung der übergeordneten Kategorie betrachtet.

## 9. Auswirkungen auf die Datenarchitektur und Power BI

Die vollständige Granularität der verfügbaren Quelldaten bleibt im Datenmodell erhalten.

Die methodische Entscheidung betrifft ausschließlich den analytischen Untersuchungsumfang und die Interpretation der Kennzahlen.

In Power BI wird eine hierarchische Navigation ermöglicht. Die verfügbaren Kennzahlen werden entsprechend der festgelegten Analyseebene dargestellt.

Auf diese Weise bleiben spätere Erweiterungen des Analyseumfangs möglich, ohne die bestehende Datenarchitektur grundlegend verändern zu müssen.

## 10. Grenzen und Weiterentwicklung

Die Untersuchung basiert auf administrativen Daten des registrierten Arbeitsmarktes und bildet nicht den gesamten Arbeitsmarkt ab.

Für weiterführende Aussagen über berufliche Mobilität, tatsächliche Einstellungschancen oder Fachkräfteengpässe sind zusätzliche Datenquellen erforderlich.

Die festgelegte analytische Granularität kann bei einer Erweiterung der Datenbasis oder einer wesentlichen Veränderung der Datenverfügbarkeit erneut bewertet werden.

## 11. Dokumentation der Entscheidung

**Entscheidungsdatum:** 01.12.2026

**Datenstand:** November 2026

**Untersuchungszeitraum:** Januar 2021 – November 2026

**Datenquelle:** Statistik der Bundesagentur für Arbeit – Arbeitsmarkt nach Berufen

**SQL-Referenz:** `sql/10_occupational_analysis.sql`

**Methodische Grundentscheidung:**

Maximale Granularität der Datenspeicherung, begründete Granularität der analytischen Untersuchung und kennzahlenspezifische Bewertung der Aussagekraft.