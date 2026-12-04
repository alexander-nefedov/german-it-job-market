# IT-Arbeitsmarkt in Deutschland und Berlin

*Entwicklungen, Strukturen und Arbeitsmarktrelationen*

**Untersuchungszeitraum:** Januar 2021 – November 2026  
**Datenstand:** November 2026

## 1. Executive Summary

- **Zunehmendes Ungleichgewicht:** Die Zahl der registrierten Arbeitsuchenden hat sich in beiden Regionen mehr als verdoppelt, ohne dass die gemeldete Arbeitskräftenachfrage entsprechend gestiegen ist.
- **Wendepunkt 2022:** Seit 2023 sinkt der durchschnittliche Stellenbestand von Jahr zu Jahr, während das registrierte Arbeitskräfteangebot wächst.
- **Regionale Disparität:** Trotz eines geringeren relativen Nachfragerückgangs bleiben die Arbeitsmarktrelationen in Berlin deutlich ungünstiger als im Bundesdurchschnitt.
- **Berufsspezifische Unterschiede:** Die Softwareentwicklung weist im November 2026 in beiden Regionen die ungünstigsten Arbeitsmarktrelationen unter den untersuchten Berufsgruppen auf.
- **Struktureller Wandel:** Die Nachfrage nach Tätigkeiten auf Spezialistenniveau erweist sich als vergleichsweise stabil.

## 2. Zielsetzung und analytische Fragestellungen

Ziel ist es, die Entwicklung des Arbeitsmarktes für Informatik- und IKT-Berufe in Deutschland und Berlin seit 2021 zu analysieren und regionale, zeitliche sowie berufsspezifische Unterschiede zu identifizieren.

1.  Wie hat sich das Verhältnis zwischen registriertem Arbeitskräfteangebot und gemeldeter Arbeitskräftenachfrage verändert?
2.  Welche langfristigen Trends und Wendepunkte lassen sich identifizieren?
3.  Inwiefern unterscheidet sich die Entwicklung in Berlin vom Bundesgebiet?
4.  Welche Unterschiede bestehen zwischen den Berufsgruppen hinsichtlich Nachfrage und Arbeitsmarktrelationen?
5.  Wie verändert sich die Nachfragestruktur nach Anforderungsniveau?

Die Untersuchung soll eine datenbasierte Orientierung für Arbeitsuchende, Unternehmen und Arbeitsmarktanalysten ermöglichen.

## 3. Datengrundlage und Methodik

### 3.1 Datengrundlage

Quelle ist die amtliche Statistik der Bundesagentur für Arbeit (BA), monatliche Veröffentlichung „Arbeitsmarkt nach Berufen – Berufe-Heft“.

| Merkmal                     | Beschreibung                                     |
|-----------------------------|--------------------------------------------------|
| Untersuchungszeitraum       | Januar 2021 – November 2026                      |
| Berichtsmonate              | 71                                               |
| Regionen                    | Deutschland, Berlin                              |
| Ergänzende Vergleichsregion | Deutschland ohne Berlin (rechnerisch abgeleitet) |
| Berufsklassifikation        | KldB 2010, Fassung 2020                          |
| Berufshauptgruppe           | 43 – Informatik- und IKT-Berufe                  |
| Datensätze                  | 8.712                                            |

### 3.2 Kennzahlen und Berechnungsmethodik

Die Analyse berücksichtigt die Bestände an registrierten Arbeitslosen, Arbeitsuchenden und gemeldeten Arbeitsstellen sowie den Stellenzugang der jeweils letzten zwölf Monate. Arbeitsmarktrelationen werden als Arbeitslose bzw. Arbeitsuchende je gemeldeter Arbeitsstelle berechnet.

Jahresvergleiche beruhen auf durchschnittlichen Monatswerten identischer Berichtszeiträume (Januar–November). Die jährlichen Arbeitsmarktrelationen werden als Verhältnis dieser Durchschnittswerte berechnet. Basis der Indexierung ist der vollständige Jahresdurchschnitt 2021 (= 100). Beim Stellenzugang entspricht dieser Basiswert dem Mittelwert der zwölf rollierenden Zwölfmonatssummen; diese werden nicht über Berichtsmonate addiert.

### 3.3 Analytische Granularität und Datenqualität

Auf den Ebenen 2 und 3 der KldB werden Angebot, Nachfrage und Arbeitsmarktrelationen untersucht. Auf den Ebenen 4 und 5 beschränkt sich die Analyse auf die gemeldete Nachfrage. Diese Abgrenzung berücksichtigt die Datenverfügbarkeit und die eingeschränkte Aussagekraft beruflich fein differenzierter Arbeitsmarktrelationen. Statistisch geheim gehaltene und fehlende Werte werden nicht durch Nullwerte ersetzt. Hierarchieebenen werden nicht miteinander summiert.

Weitere Einzelheiten: [Methodologische Dokumentation](../docs/methodology.md).

## 4. Analyseergebnisse

### 4.1 Arbeitsmarktüberblick

**Abbildung 1: Entwicklung von Angebot und Nachfrage in Berlin, Januar 2021 bis November 2026**

![Entwicklung von Angebot und Nachfrage in Berlin, Januar 2021 bis November 2026](images/01_supply_and_demand.png)

*Quelle: Statistik der Bundesagentur für Arbeit (BA), eigene Darstellung in Power BI. Index: Jahresdurchschnitt 2021 = 100.*

Zwischen Januar 2021 und November 2026 nahm das registrierte Arbeitskräfteangebot wesentlich stärker zu als die gemeldete Arbeitskräftenachfrage.

| Kennzahl                  |   Berlin | Deutschland |
|---------------------------|---------:|------------:|
| Arbeitslose               | +112,4 % |     +96,7 % |
| Arbeitsuchende            | +115,5 % |    +105,2 % |
| Gemeldete Arbeitsstellen  |   +7,7 % |     −19,4 % |
| Stellenzugang (12 Monate) |  +19,2 % |      +1,3 % |

Die Zahl der Arbeitsuchenden je gemeldeter Arbeitsstelle erhöhte sich in Berlin von 7,89 auf 15,80 und bundesweit von 3,38 auf 8,60.

**Zentrale Erkenntnis:** Während sich die Zahl der registrierten Arbeitsuchenden sowohl in Berlin als auch bundesweit mehr als verdoppelte, nahm der Bestand an gemeldeten Arbeitsstellen in Berlin nur geringfügig zu und ging bundesweit deutlich zurück.

Der Vergleich einzelner Berichtsmonate kann durch saisonale Effekte beeinflusst sein. Daher folgt eine Betrachtung identischer Jahresabschnitte.

### 4.2 Zeitliche Entwicklung

**Abbildung 2: Entwicklung der gemeldeten Arbeitskräftenachfrage in Berlin, Januar 2021 bis November 2026**

![Entwicklung der gemeldeten Arbeitskräftenachfrage in Berlin, Januar 2021 bis November 2026](images/02_demand_dynamics.png)

*Quelle: Statistik der Bundesagentur für Arbeit (BA), eigene Darstellung in Power BI. Linke Achse: Stellenbestand; rechte Achse: rollierender Stellenzugang (12 Monate).*

| Jahr (Jan.–Nov.) | Stellen Berlin | Stellen Deutschland | Arbeitsuchende Berlin | Arbeitsuchende Deutschland |
|------------------|---------------:|--------------------:|----------------------:|---------------------------:|
| 2021             |            851 |              18.411 |                 5.416 |                     47.229 |
| 2022             |          1.133 |              23.637 |                 5.413 |                     44.617 |
| 2023             |          1.015 |              21.741 |                 7.365 |                     54.709 |
| 2024             |            797 |              16.563 |                 9.476 |                     69.905 |
| 2025             |            694 |              12.858 |                10.858 |                     84.003 |
| 2026             |            672 |              12.065 |                11.830 |                     97.777 |

*Durchschnittliche Monatsbestände, gerundet.*

**Zentrale Erkenntnis:** Das Jahr 2022 markiert einen Wendepunkt in den betrachteten Jahresdurchschnittswerten. Seit 2023 entwickeln sich Arbeitskräfteangebot und Stellenbestand von Jahr zu Jahr in entgegengesetzte Richtungen. Gegenüber 2022 stieg die durchschnittliche Zahl der Arbeitsuchenden bis 2026 in Berlin um 118,6 % und bundesweit um 119,2 %, während der Stellenbestand um 40,7 % bzw. 49,0 % zurückging.

Der Stellenzugang der letzten zwölf Monate lag im November 2026 bei 2.714 in Berlin und 41.806 bundesweit. Gegenüber Januar 2021 entspricht dies einem Anstieg um 19,2 % bzw. 1,3 %. Bestands- und Zugangsgrößen zeigen damit unterschiedliche Entwicklungen; aus dem Zugang allein lässt sich keine Erholung des Stellenbestands ableiten.

Der Wendepunkt ist deskriptiv bestimmt, nicht durch einen formalen Strukturbruchtest.

### 4.3 Regionaler Vergleich

**Abbildung 3: Regionale Disparität zwischen Berlin und Deutschland, Januar–November 2021–2026**

![Regionale Disparität zwischen Berlin und Deutschland, Januar–November 2021–2026](images/03_regional_disparity.png)

*Quelle: Statistik der Bundesagentur für Arbeit (BA), eigene Darstellung in Power BI. Säulen: absolute Differenz; Linie: Verhältnis Berlin / Deutschland (rechte Achse).*

Die Berliner Nachfrage ging seit 2022 relativ weniger stark zurück als bundesweit. Der Berliner Anteil am durchschnittlichen bundesweiten Stellenbestand stieg von 4,79 % auf 5,57 % (Januar–November 2022 bzw. 2026).

| Arbeitsuchende je Stelle (Jan.–Nov.) | 2022 |  2026 |
|--------------------------------------|-----:|------:|
| Berlin                               | 4,78 | 17,61 |
| Deutschland                          | 1,89 |  8,10 |
| Verhältnis Berlin / Deutschland      | 2,53 |  2,17 |
| Absolute Differenz                   | 2,89 |  9,51 |

**Zentrale Erkenntnis:** Trotz des geringeren relativen Nachfragerückgangs bleiben die Berliner Arbeitsmarktrelationen deutlich ungünstiger. Während sich der relative Abstand zwischen 2022 und 2026 verringerte, nahm die absolute Differenz erheblich zu. Die relative Annäherung ist somit kein Zeichen einer Entspannung des Berliner Arbeitsmarktes.

Deutschland umfasst Berlin. Der ergänzende Vergleich mit Deutschland ohne Berlin zeigt zwischen Januar 2021 und November 2026 ebenfalls eine relative Annäherung bei wachsender absoluter Differenz.

### 4.4 Berufsstruktur

**Abbildung 4: Arbeitsmarktlage nach Berufsgruppen in Berlin, November 2026**

![Arbeitsmarktlage nach Berufsgruppen in Berlin, November 2026](images/04_occupational_structure.png)

*Quelle: Statistik der Bundesagentur für Arbeit (BA), eigene Darstellung in Power BI. Blasengröße: Stellenzugang der letzten zwölf Monate.*

| Berufsgruppe              | Stellen BE | Stellen DE | AS je Stelle BE | AS je Stelle DE |
|---------------------------|-----------:|-----------:|----------------:|----------------:|
| 431 – Informatik          |        314 |      4.910 |            9,32 |            5,87 |
| 432 – IT-Systemanalyse    |        152 |      1.965 |            8,86 |            6,82 |
| 433 – IT-Netzwerktechnik  |        194 |      3.169 |           15,86 |            8,27 |
| 434 – Softwareentwicklung |        108 |      1.769 |           44,26 |           18,72 |
| Insgesamt                 |        768 |     11.813 |           15,80 |            8,60 |

*November 2026; Berufsgruppenbezeichnungen verkürzt; AS = Arbeitsuchende.*

Die Struktur des Stellenbestands ist in beiden Regionen ähnlich. Informatik stellt rund 41 % der Stellen. Die IT-Systemanalyse hat in Berlin einen höheren Anteil (19,8 % gegenüber 16,6 % bundesweit).

**Zentrale Erkenntnis:** Hinter der ähnlichen Nachfragestruktur verbergen sich erhebliche Unterschiede in den Arbeitsmarktrelationen. Besonders ausgeprägt ist das Ungleichgewicht in der Softwareentwicklung: In Berlin beträgt die Relation 44,26 gegenüber 8,86 in der IT-Systemanalyse. Auch bundesweit weist die Softwareentwicklung die höchste Relation auf. Aggregierte IT-Kennzahlen verdecken somit erhebliche berufsspezifische Unterschiede.

Diese Relationen sind keine tatsächlichen Bewerberzahlen oder Wahrscheinlichkeiten einer Einstellung.

### 4.5 Anforderungsniveau

**Abbildung 5: Strukturwandel der gemeldeten Arbeitskräftenachfrage in Berlin, Januar–November 2021–2026**

![Strukturwandel der gemeldeten Arbeitskräftenachfrage in Berlin, Januar–November 2021–2026](images/05_requirement_levels.png)

*Quelle: Statistik der Bundesagentur für Arbeit (BA), eigene Darstellung in Power BI. Dunkeltürkis: Experte; Mitteltürkis: Spezialist; Helltürkis: Fachkraft. Anteile auf Basis verfügbarer Werte der Ebene 5.*

| Anforderungsniveau | Anteil BE (Nov. 2026) | Anteil DE (Nov. 2026) | Index BE 2026 | Index DE 2026 |
|--------------------|----------------------:|----------------------:|--------------:|--------------:|
| Experte            |                48,6 % |                43,5 % |            74 |            59 |
| Spezialist         |                44,4 % |                41,1 % |           106 |            93 |
| Fachkraft          |                 7,1 % |                15,3 % |            40 |            46 |

*Verfügbare Daten der Ebene 5; Index Januar–November 2026, Jahresdurchschnitt 2021 = 100. Rundungsdifferenzen möglich.*

**Zentrale Erkenntnis:** Der Nachfragerückgang betrifft die Anforderungsniveaus unterschiedlich. Während der Stellenbestand auf Fachkraft- und Expertenniveau deutlich unter dem Basiswert liegt, erweist sich das Spezialistenniveau als vergleichsweise stabil. In Berlin liegt dessen durchschnittlicher Stellenbestand 2026 rund 6 % über dem Basiswert. Zugleich stieg der Anteil der Spezialistenstellen am durchschnittlichen verfügbaren Stellenbestand von 15,7 % im Jahr 2023 auf 38,0 % im Jahr 2026 (jeweils Januar–November). Dies weist auf einen strukturellen Wandel der gemeldeten Nachfrage hin.

Anforderungsniveaus beschreiben die Komplexität von Tätigkeiten und sind nicht mit Junior-, Middle- oder Senior-Positionen gleichzusetzen. Die Anteile beziehen sich auf verfügbare Werte, nicht auf eine lückenlose Erfassung aller Stellen.

## 5. Handlungsempfehlungen

### Für Arbeitsuchende

- Berufliche Perspektiven anhand einzelner Berufsgruppen statt ausschließlich aggregierter IT-Kennzahlen bewerten.
- Angesichts der Berliner Arbeitsmarktrelationen eine Erweiterung des geografischen Suchradius prüfen.
- Die vergleichsweise stabile Nachfrage auf Spezialistenniveau als Ausgangspunkt für die Prüfung von Spezialisierungs- und Weiterbildungsmöglichkeiten nutzen.

### Für Unternehmen

- Rekrutierungsstrategien nach Berufsgruppen differenzieren.
- Angesichts des wachsenden registrierten Arbeitskräfteangebots bestehende Anforderungsprofile und Möglichkeiten interner Qualifizierung prüfen.

### Für Arbeitsmarktanalysten

- Regionale, berufsspezifische und zeitliche Entwicklungen gemeinsam betrachten.
- Die Datengrundlage um Online-Stellenanzeigen, nachgefragte Kompetenzen und tatsächliche Einstellungen erweitern.

Die Empfehlungen sind Ansatzpunkte für weitere Entscheidungen, keine Nachweise ihrer individuellen Wirksamkeit.

## 6. Limitationen

- **Marktabdeckung:** Die BA-Statistik bildet nur den registrierten Teil des Arbeitsmarktes ab.
- **Arbeitsmarktrelationen:** Die Relationen erlauben keine unmittelbaren Rückschlüsse auf tatsächliche Bewerberzahlen oder individuelle Einstellungschancen.
- **Berufliche Abgrenzung:** IT-nahe Tätigkeiten außerhalb der Berufshauptgruppe 43 bleiben unberücksichtigt.
- **Datenverfügbarkeit:** Statistische Geheimhaltung, fehlende Angaben und geringe Fallzahlen können die Vergleichbarkeit auf tieferen Ebenen einschränken.
- **Anforderungsniveau:** Die Klassifikation beschreibt die Komplexität der Tätigkeit, nicht den individuellen Bildungsabschluss oder die Berufserfahrung.
- **Regionale Vergleichbarkeit:** Wirtschaftsstruktur und Meldeverhalten können die Kennzahlen beeinflussen. Das Bundesgebiet ist ein heterogener Vergleichsraum.
- **Kausalität:** Die Untersuchung ist deskriptiv. Technologische, konjunkturelle oder unternehmensbezogene Ursachen können anhand der Daten nicht eindeutig identifiziert werden.

## 7. Fazit und Ausblick

Seit 2022 trifft ein wachsendes registriertes Arbeitskräfteangebot auf eine rückläufige gemeldete Arbeitskräftenachfrage. Diese Entwicklung verläuft weder regional noch berufsspezifisch einheitlich. Die vergleichsweise höhere Stabilität der Nachfrage in Berlin, die Unterschiede zwischen Berufsgruppen und der Strukturwandel nach Anforderungsniveau verdeutlichen die Grenzen einer rein aggregierten Betrachtung.

Eine Weiterentwicklung bietet sich durch zusätzliche Datenquellen, weitere Regionen und IT-nahe Berufsgruppen sowie eine Analyse nachgefragter Kompetenzen an. Die entwickelte Datenpipeline und das interaktive Power-BI-Dashboard bilden die Grundlage für eine regelmäßige Aktualisierung und Erweiterung der Analyse.
