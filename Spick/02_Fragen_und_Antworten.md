# M162 LB1 – Mögliche Prüfungsfragen mit Antworten

> Mit **Ctrl+F** ein Stichwort aus der Prüfungsfrage suchen. Jede Antwort ist kurz und direkt.

## Strukturierte / unstrukturierte Daten

**Was ist eine Datenstruktur?**
Ein Objekt zur Speicherung und Organisation von Daten. Die Daten sind auf bestimmte Art angeordnet und verknüpft, damit Zugriff und Verwaltung effizient sind.

**Was sind strukturierte Daten?**
Daten, die einem festen Schema / Datenmodell folgen und direkt maschinell verarbeitet werden können (Tabelle, Datenbank, CSV, JSON, XML).

**Was sind unstrukturierte Daten?**
Digitalisierte Informationen ohne formalisierte Struktur; kein Datenmodell, meist keine Metadaten; kein aggregierter Zugriff über eine einzelne Schnittstelle. Beispiele: Texte in natürlicher Sprache, Sprachaufnahmen, Bilder, Videos.

**Was sind semi-strukturierte Daten? Beispiel?**
Teilweise strukturiert. E-Mail: Empfänger, Absender, Betreff strukturiert, Inhalt strukturlos. Auch HTML, JSON/XML mit Freitext.

**Was sind Metadaten?**
Daten über Daten, z. B. Erstelldatum, Uhrzeit, Autor, Dateigrösse.

**Was ist Modellierung? Nachteil?**
Unstrukturierte Daten durch menschliche Intervention in ein Schema bringen. Nachteil: Informationsverlust.

**Nenne Verfahren, um unstrukturierte Daten zu strukturieren.**
Textanalyse/Text-Mining, maschinelles Lernen (Bayes-Klassifikatoren, neuronale Netze, LSA), linguistische Verfahren.

**Vorteil linguistischer Verfahren gegenüber maschinellem Lernen?**
Teilweise schneller und genauer, reduzieren Mehrdeutigkeit, Modelle einfacher zu verstehen; brauchen aber menschliche Intervention.

**Warum sind unstrukturierte Daten im Unternehmen ein Problem?**
Wichtige Infos stecken darin; Nichterfassung kann rechtliche Probleme verursachen. Darum Wissens- und Datenmanagement.

**Ordne Word, Excel, Datenbank dem Strukturierungsgrad zu.**
Word = schwach strukturiert, Excel = mässig strukturiert, Datenbank (Access/Workbench) = stark strukturiert.

**Welches analoge Werkzeug passt zu schwach / mässig / stark strukturiert?**
Gedruckte Unterlagen / Karteikasten / Archiv.

**Welche elektronische Verarbeitung passt zu schwach / mässig / stark?**
Suchmaschine / Tabellenkalkulation / Datenbank.

**Merkmale stark strukturierter Daten?**
Vollständig sortiert/sortierbar, nach mehreren Kriterien sortierbar, Suchen schnell, Einfügen aufwendig.

**Merkmale schwach strukturierter Daten?**
Nicht sortiert, Suchen aufwendig, Einfügen einfach und fast überall möglich.

**Warum kann ein Börsenkurs in Worten nicht als Liniendiagramm dargestellt werden?**
Text ist unstrukturiert; es fehlen strukturierte Zahlenwerte, die man auswerten kann.

**Warum kann Excel aus Zahlen kein Diagramm machen?**
Weil die Zahlen als Typ «Text» gespeichert sind.

**Wie können Suchmaschinen Text (HTML) so schnell durchsuchen?**
Sie strukturieren die Daten vorher: Crawler sammeln Seiten, ein Index (Wort → Seiten) wird gebaut, HTML-Struktur und Meta-Daten werden genutzt, Ranking-Algorithmen sortieren.

**Warum liefern Google, Bing und DuckDuckGo verschiedene Resultate?**
Eigener Index, eigener Ranking-Algorithmus, Personalisierung (Standort, Verlauf), Werbung.

## Dateiformate

**Welche Dateiformate sind Text? Strukturiert?**
TXT, CSV, JSON, XML, HTML. Natürlicher Text unstrukturiert; CSV, JSON, XML strukturiert (strenge Syntax).

**Unterschied Pixelgrafik und Vektorgrafik?**
Pixelgrafik = punktförmige Speicherung im Raster (PNG, JPG, GIF), wird beim Vergrössern pixelig. Vektorgrafik = berechnete Darstellung (SVG), beliebig skalierbar.

**Ist ein Bild strukturiert?**
Die Information im Bild ist unstrukturiert (Momentaufnahme, maschinell nicht direkt lesbar); die Speicherung (Pixel-Raster) ist strukturiert.

**Video und Sound – strukturiert?**
Analoge Signale, digitalisiert. Information unstrukturiert, Speicherung strukturiert (Samples). Endungen WAV, MP3, MP4, AVI, MPEG, MKV.

**Vorteil von Text als Format?**
Für Menschen leicht lesbar und bearbeitbar; gut für Volltextsuche.

**Was ist HTML im Bezug auf XML?**
Eine spezielle Ausprägung von XML für Webseiten.

## Merkmalstypen und Skalentypen

**Welche drei Skalentypen gibt es?**
Nominalskala, Ordinalskala, Kardinalskala (metrisch; unterteilt in Intervall- und Verhältnisskala).

**Was ist eine Nominalskala?**
Werte ohne Rangordnung; nur gleich/ungleich. Beispiele: Lieblingsmodul, Geschlecht, Studiengang, Familienstand, Telefonnummer.

**Was ist eine Ordinalskala?**
Werte mit Rangordnung, aber Abstände nicht interpretierbar. Beispiele: Schulnoten, Steuerklassen, Präferenzrankings, S/M/L.

**Was ist eine Kardinalskala?**
Rangordnung und interpretierbare, gleichmässige Abstände. Beispiele: Liter Wasser, Preis, Abstand in cm.

**Warum ist die Note keine Kardinalskala?**
Weil der Aufwand zwischen 4 und 5 nicht gleich gross sein muss wie zwischen 5 und 6 → Abstände nicht interpretierbar → ordinal.

**Unterschied Intervallskala und Verhältnisskala?**
Intervallskala: kein natürlicher Nullpunkt (z. B. Temperatur °C). Verhältnisskala: natürlicher Nullpunkt (Preis, Länge, Gewicht), Verhältnisse wie «doppelt so viel» sinnvoll.

**Was sind diskrete Daten?**
Anzahl möglicher Ausprägungen abzählbar (z. B. Lieblingsmodul aus Liste, Anzahl Kinder).

**Was sind stetige Daten?**
Anzahl möglicher Ausprägungen nicht abzählbar (z. B. Freitext-Kommentar, Körpergrösse, Gewicht).

**Welche Skalen sind meist diskret, welche meist stetig?**
Nominal und ordinal meist diskret, kardinal meist stetig.

**Was bedeutet häufbar?**
Mehrere Ausprägungen gleichzeitig möglich (z. B. besuchte Module, Hobbys).

**Was bedeutet nicht häufbar?**
Nur eine Ausprägung möglich (z. B. Lieblingsmodul, Geschlecht, Alter).

**Welche Skala hat die Postleitzahl?**
Nominal (Rechnen ergibt keinen Sinn).

**Welche Skala hat «Zufriedenheit 1–5»?**
Ordinal.

**Welche Skala hat das Alter in Jahren?**
Kardinal (Verhältnisskala).

**Qualitativ oder quantitativ?**
Nominal und ordinal = qualitativ; kardinal = quantitativ (metrisch).

## Datentypen

**Datentyp für ganze Zahlen? Wertebereich?**
INT/INTEGER (SHORT, LONG, BIGINT …), meist 32 Bit: −2³¹ bis 2³¹−1.

**Datentyp für natürliche Zahlen?**
UNSIGNED, BYTE, WORD, CARDINAL; meist 0 bis 2³²−1.

**Datentyp für Geldbeträge?**
Festkommazahl: DECIMAL, NUMERIC, CURRENCY (exakt, feste Nachkommastellen).

**Unterschied Festkomma und Gleitkomma?**
Festkomma: feste Anzahl Nachkommastellen, exakt (Geld). Gleitkomma (FLOAT, DOUBLE, REAL): Mantisse und Exponent, grosser Bereich, Rundungsfehler möglich.

**Was ist ein Aufzählungstyp?**
ENUM/SET mit frei wählbaren Werten, z. B. (SCHWARZ, ROT, BLAU, GELB). Operationen <, >, =.

**Wertebereich Boolean?**
TRUE/FALSE (oder ≠0/=0, −1/0). Operationen NOT, AND, OR, XOR, NAND, NOR.

**Was ist CHAR?**
Einzelnes Zeichen aus dem Zeichensatz. Konvertierung in INTEGER möglich.

**Was ist ein Zeiger (Pointer)?**
Enthält die Speicheradresse eines Objekts. Operationen Referenz/Dereferenz.

**Was ist NULL?**
Konstanter Nullzeiger (NULL, NIL, None, VOID, Nothing): zeigt auf nichts, verschieden von allen anderen Zeigern.

**Unterschied CHAR(n) und VARCHAR?**
CHAR(n) = Zeichenkette fester Länge; VARCHAR/String = variable Länge.

**Was ist CLOB?**
Character Large Object: sehr lange Zeichenkette.

**Was ist BLOB?**
Binary Large Object: binäre Daten variabler Länge (Bild, Audio, Video).

**Datentypen für Datum und Zeit?**
DATE, TIME, DATETIME, TIMESTAMP; oft Millisekunden seit 1900 als Grundlage; Format z. B. dd.MM.yyyy - HH:mm:ss.

**Was ist ein Verbund (RECORD/STRUCT)?**
Zusammengesetzter Typ aus mehreren Komponenten mit verschiedenen Datentypen, z. B. Prüfung (Fach STRING, Punkte INTEGER, Termin DATUM).

**Was ist Konkatenation?**
Zusammensetzen von Zeichenketten.

**Wo speichert Java einfache, wo komplexe Datentypen?**
Einfache direkt im Stack; komplexe im Heap, im Stack nur ein Pointer (Referenz).

**Welcher Datentyp für 0?**
INTEGER oder BOOLEAN.

**Welcher Datentyp für «oben,unten»?**
ENUM/SET (oder String).

**Welcher Datentyp für «.f},ÌúþÃ¸…»?**
BLOB (Binärdaten als Text dargestellt).

## Datenstrukturen

**Was ist ein Record / Tupel?**
Ein Wert, der andere Werte in fester Anzahl und Folge enthält; entspricht einer Tabellenzeile.

**Was ist ein Array?**
Mehrere Variablen gleichen Datentyps, Zugriff über Index; auch mehrdimensional. Analogie: Ziehnummern beim Take-away.

**Was ist ein assoziatives Array?**
Zugriff über Schlüssel statt numerischem Index (Dictionary), z. B. mit Hashtabelle umgesetzt.

**Was ist eine verkettete Liste?**
Dynamische Speicherung beliebig vieler Objekte; jedes Element verweist auf das nächste. Analogie: Zug-Komposition. Beispiel: Blockchain, Playlist, Undo/Redo.

**Was ist ein Stack? Prinzip? Operationen?**
Stapelspeicher, LIFO (Last In, First Out). push, pop, peek/top. Analogie: Bus – wer zuletzt einsteigt, steigt zuerst aus.

**Was ist eine Queue? Prinzip? Operationen?**
Warteschlange, FIFO (First In, First Out). enqueue, dequeue. Analogie: Schlange vor dem Club.

**Was ist eine Priority Queue?**
Vorrangwarteschlange: Elemente nach Priorität einsortiert (insert), dequeue liefert höchste Priorität. Meist mit Heap umgesetzt. Analogie: Club mit VIP-Liste.

**Was ist ein Graph?**
Knoten mit Referenzen auf mehrere Objekte (Kanten). Operationen einfügen, löschen, finden. Analogie: GPS-Navigation.

**Was ist ein Baum?**
Spezieller Graph: jeder Knoten hat nur eine eingehende, aber mehrere ausgehende Verknüpfungen.

**Was ist ein Binärbaum?**
Baum mit höchstens zwei Kindern pro Knoten, oft höhen-balanciert.

**Was ist ein Suchbaum?**
Geordneter Baum, Elemente sortiert abgelegt → schnelles Finden.

**Was ist ein Heap?**
Vereint Baumstruktur mit Operationen einer Vorrangwarteschlange: insert, remove, extractMin, merge, changeKey.

**Was ist eine Hashtabelle?**
Indexstruktur, bei der die Speicherposition direkt berechnet wird (Hashfunktion) → sehr schneller Zugriff; ungeordnet.

**Hashtabelle vs. Baum?**
Baum: alle Werte in Ordnung abrufbar, mehr Verwaltungsaufwand. Hashtabelle: schneller direkter Zugriff, keine Ordnung.

**Welche Struktur für eine Adressliste mit 100en Datensätzen?**
Records in Tabelle/Array; zusätzlich Hashtabelle oder Suchbaum für schnelles Suchen.

**Welche Struktur für schnellen Zugriff auf viele Werte?**
Hashtabelle (oder Array mit Index).

**Welche Struktur für einen Sortieralgorithmus?**
Array (auch Heap, Binärbaum).

**Welche Struktur für Anfragen, die der Reihe nach bearbeitet werden (Modulregistrierung Uni Zürich)?**
Queue (FIFO).

**Welche Struktur für den Zurück-Button / Undo?**
Stack (LIFO).

**Welche Struktur verwendet die Blockchain?**
Verkettete Liste (Blöcke verweisen aufeinander).

## Zeichencodierung

**Was ist ASCII?**
American Standard Code for Information Interchange: 7-Bit-Zeichensatz, 128 Zeichen, weist jedem Zeichen eine feste Zahl zu.

**Wie viele Zeichen hat ASCII?**
128 (0–127).

**Wie wird «A» gespeichert?**
65 dezimal, 41 hex, 01000001 binär.

**Welchen ASCII-Wert hat «a»?**
97 (hex 61).

**Welchen ASCII-Wert hat das Zeichen «0»? «1»?**
48 (hex 30); 49 (hex 31).

**Leerzeichen? TAB? LF? CR? DEL? «+»? «n»?**
32 (20h); 9 (09h); 10 (0Ah); 13 (0Dh); 127 (7Fh); 43 (2Bh); 110 (6Eh).

**Wie wird die Zahl 65 als Zeichenkette «65» gespeichert?**
Zwei Zeichen: '6' = 54 (00110110), '5' = 53 (00110101).

**Was ergibt char c = '1'; int i = c;?**
i = 49.

**Was ist ANSI?**
8-Bit-Erweiterung von ASCII, genormt vom American National Standards Institute; Standard auf Windows/Mac in Amerika.

**Was ist ISO 8859-1 / Latin-1?**
8-Bit-Codepage für Europa mit lateinischen Zeichen und Umlauten.

**Was ist eine Codepage?**
Zeichensatztabelle, die die oberen 128 Werte (128–255) länderspezifisch belegt; der Computer muss zwischen Codepages umschalten.

**Was ist Unicode?**
Zeichensatz, der alle Sprachen der Welt vereint (auch tote Sprachen, Runen). Ende 80er entstanden, anfangs 16 Bit, ab 2001 32 Bit; Unicode 4 (2003) ca. 100'000 Zeichen.

**Unterschied UTF-8, UTF-16, UTF-32?**
UTF-8: 1–4 Byte (Internet); UTF-16: 2 oder 4 Byte (Java); UTF-32: immer 4 Byte.

**Wofür steht UTF-8?**
UCS Transformation Format 8-Bit; UCS = Universal Character Set.

**Wie erkennt man die Länge eines UTF-8-Zeichens?**
Am Anfang des ersten Bytes: 0 = 1 Byte, 110 = 2 Byte, 1110 = 3 Byte, 11110 = 4 Byte. Folgebytes beginnen mit 10.

**Wie viele Bytes braucht «ß» in UTF-8?**
2 Byte (C3 9F).

**Wie viele Bytes braucht «➞» / «€» in UTF-8?**
3 Byte (E2 9E 9E / E2 82 AC).

**Wie viele Bytes braucht «😄» in UTF-8?**
4 Byte (F0 9F 98 84).

**Wie viele Bytes braucht «A» in UTF-8?**
1 Byte – gleich wie ASCII.

**Welcher Anteil der Websites nutzt UTF-8?**
Mai 2017 89 %, März 2018 91.4 %, März 2020 95 %.

**Warum steht «Ã¤» statt «ä»?**
UTF-8-Datei wurde als ANSI/Latin-1 gelesen. Lösung: Codierung UTF-8 wählen (Excel: Dateiursprung 65001) bzw. Meta-Tag/Dateicodierung angleichen.

**Wie flickt man eine HTML-Seite mit falschen Zeichen?**
Datei-Codierung anpassen (z. B. in Notepad++ in UTF-8 konvertieren) oder Meta-Tag `<meta charset="...">` an die tatsächliche Codierung anpassen. Beide müssen übereinstimmen.

## Datensicherheit und Datenschutz

**Unterschied Datensicherheit und Datenschutz?**
Datensicherheit schützt die Daten (keine unbefugte Veränderung, Integrität). Datenschutz schützt Personen und ihre Rechte an personenbezogenen Daten.

**Was bedeutet Integrität?**
Daten sind vollständig, korrekt und unverändert.

**Massnahmen für Datensicherheit?**
Zugriffsberechtigungen, Datensicherungen (Backups), Protokollierung; temporäre Arbeitsdaten nach der Auswertung löschen.

**Welche temporären Daten muss man bei sensiblen Auswertungen beachten?**
Temporäre Dateien, Protokolle/Logfiles, Zwischenablage (Copy&Paste).

**Was sind personenbezogene Daten?**
Alle Informationen zu einer bestimmten oder bestimmbaren natürlichen Person: Name, Adresse, Geburtsdatum, aber auch E-Mail, IP-Adresse, Kundennummer, Standortdaten.

**Ist eine IP-Adresse ein Personendatum?**
Ja, indirekter Identifikator.

**Was ist Profilbildung?**
Zusammenführen und Analysieren verschiedener personenbezogener Daten zu Persönlichkeits-, Verhaltens- oder Leistungsprofilen (Gewohnheiten, Interessen, Finanzen, Verhalten).

**Warum ist Profilbildung problematisch?**
Die Kombination einzeln harmloser Daten erlaubt weitreichende Rückschlüsse → das Schutzbedürfnis steigt erheblich.

**Was ist Datenminimierung?**
Nur die personenbezogenen Daten verarbeiten, die für den Zweck tatsächlich nötig sind.

**Unterschied Pseudonymisierung und Anonymisierung?**
Pseudonymisierung: Name durch Kennzeichen ersetzt, mit Zuordnungstabelle umkehrbar. Anonymisierung: Personenbezug endgültig entfernt.

**Welche Schutzziele gibt es?**
Vertraulichkeit, Integrität, Verfügbarkeit.

## JSON

**Wofür steht JSON?**
JavaScript Object Notation.

**Was ist JSON?**
Textbasiertes, menschenlesbares Format für strukturierte Daten, v. a. für Datenaustausch im Web (APIs) und Konfiguration.

**Welche Datentypen kennt JSON?**
String, Number, Boolean (true/false), null, Objekt, Array.

**Was bedeuten { } und [ ] in JSON?**
{ } = Objekt (Schlüssel-Wert-Paare), [ ] = Array (geordnete Liste).

**Ist {name: "Meier"} gültiges JSON?**
Nein – Schlüssel müssen in doppelten Anführungszeichen stehen: {"name": "Meier"}.

**Ist {'name': 'Meier'} gültig?**
Nein – nur doppelte Anführungszeichen erlaubt.

**Ist ["a", "b",] gültig?**
Nein – kein Komma nach dem letzten Element.

**Wie speichert man ein Datum in JSON?**
Als String (z. B. "2026-12-07"), es gibt keinen Datumstyp.

**Unterschied JSON und CSV?**
CSV ist flach (Zeilen, Trennzeichen, keine Typen). JSON ist hierarchisch/verschachtelbar und kennt Datentypen.

**Was passiert beim Umwandeln von CSV nach JSON?**
Jede Zeile wird ein Objekt, die Spaltenüberschriften werden Schlüssel, alles in einem Array.

**Womit validiert man JSON?**
jsonlint.com oder jsonformatter.curiousconcept.com.

**Was deckt JSON nicht ab?**
Keine Datumstypen, keine Pflichtfelder/Validierung (dafür JSON Schema), führende Nullen nur als String.

## Diagrammtypen

**Wofür ein Liniendiagramm?**
Zeitlicher Verlauf, Entwicklung, Trend; viele Datenpunkte und Serien möglich.

**Problem beim Liniendiagramm bei Datenlücken?**
Achsen evtl. nicht linear → XY-Achsen-Diagramm verwenden.

**Wofür ein Säulendiagramm?**
Vergleich von Kategorien (bis ca. 8). Gruppiert, gestapelt oder 100 % gestapelt.

**Was zeigt ein gruppiertes / gestapeltes / 100 % gestapeltes Säulendiagramm?**
Gruppiert: mehrere Serien direkt vergleichen. Gestapelt: Gesamtwerte. 100 % gestapelt: Proportionen/Anteile.

**Wann Balken statt Säulen?**
Bei vielen Kategorien (≥ 8), langen Beschriftungen, Rangfolgen (sortiert).

**Wofür ein Kreisdiagramm? Regeln?**
Verteilung/Anteile am Ganzen (100 %). Max. 5 Kategorien, genug Farbkontrast, nur eine Serie pro Kreis, kein 3D.

**Warum kein 3D-Kuchendiagramm?**
Verzerrt die Proportionen.

**Welches Diagramm für Parteistärke über 100 Jahre?**
Liniendiagramm.

**Welches Diagramm für alle Parteien im Jahr 2019?**
Säulendiagramm (oder Balken).

**Welches Diagramm für Fälle pro Kanton (26)?**
Balkendiagramm, sortiert.

**Welches Diagramm für Männer vs. Frauen pro Altersklasse?**
Gruppiertes Säulen-/Balkendiagramm mit zwei Serien.

**Welches Diagramm für den gewährten Rabatt pro Kategorie?**
Gestapelte Säule (Netto + Rabatt = Brutto) oder Säule nur mit Rabatt.

**Wie kann ein Diagramm täuschen?**
y-Achse nicht bei 0, 3D-Effekte, ungleiche Zeitabstände, fehlende Achsentitel/Einheiten.

**Welche Elemente gehören in ein Diagramm?**
Titel, Achsentitel mit Einheit, Kategorien, Datenreihen, Legende (bei mehreren Reihen), evtl. Datenbeschriftungen, Quelle.

## Datenqualität

**Nenne vier Merkmale von Datenqualität.**
Vollständigkeit, Eindeutigkeit, Redundanz (vermeiden), Widersprüchlichkeit (vermeiden). Zusätzlich Korrektheit, Konsistenz, Aktualität.

**Was ist Vollständigkeit?**
Alle für den Zweck nötigen Daten sind vorhanden.

**Was ist Eindeutigkeit?**
Jedes reale Objekt existiert genau einmal und ist eindeutig identifizierbar.

**Was ist Redundanz?**
Dieselbe Information ist mehrfach gespeichert.

**Was ist Widersprüchlichkeit?**
Verschiedene Datensätze/Quellen enthalten abweichende Infos zum gleichen Sachverhalt.

**Wie hängen die Merkmale zusammen?**
Fehlende Eindeutigkeit → Redundanz → (unabhängige Pflege) Widersprüche → Vollständigkeit leidet.

**Ursachen schlechter Datenqualität?**
Schlechte Eingabemasken (ein Feld für ganze Adresse), unterschiedliche Interpretation von Feldern («Kunde»), Zusammenführen verschiedener Quellen, optionale Felder, Tippfehler.

**Wie vermeidet man die Ursachen?**
Mehrere strukturierte Felder, klare Feldbezeichnungen, verbindliche Erfassungsrichtlinien, Schulungen, Pflichtfelder, Datenüberprüfung.

**Was macht man bei der Datenbereinigung?**
Dubletten zusammenführen, fehlende Werte ergänzen, Fehler korrigieren, Schreibweisen vereinheitlichen, veraltete Datensätze entfernen.

**Reicht eine einmalige Bereinigung?**
Nein – langfristig müssen die Ursachen behoben werden.

**Excel-Werkzeuge zur Bereinigung?**
Sortieren, Filtern, Duplikate entfernen, Text in Spalten, Suchen & Ersetzen, GLÄTTEN, Datenüberprüfung, Power Query.

**SQL zum Vereinheitlichen von «Zuerich»?**
UPDATE Kunde SET Ort = 'Zürich' WHERE Ort = 'Zuerich';

**SQL zum Finden von Dubletten?**
SELECT Firma, Strasse, PLZ, Ort, COUNT(*) FROM Kunde GROUP BY Firma, Strasse, PLZ, Ort HAVING COUNT(*) > 1;

**Vorteil SQL für Bereinigung?**
Für grosse Datenmengen; reproduzierbar, automatisierbar, auf viele Datensätze gleichzeitig.

## Open Data

**Was ist Open Data?**
Offen zugängliche Daten, die von allen für beliebige Zwecke (auch kommerziell) genutzt, bearbeitet und geteilt werden dürfen, unter offener Lizenz.

**Einschränkungen von Open Data?**
Datenschutz, Urheberrecht, Informationsschutz; oft Pflicht zur Nennung des Urhebers.

**Beispiele Open Government?**
BFS, Open Data Stadt Zürich, opendata.swiss.

**Seit wann gibt es opendata.ch?**
Seit 2011.

**Projekte mit Open Data?**
Flightradar24, Zugradar SBB, Marinetraffic, Toiletten Dänemark.

## Excel-Import und Praxis

**Wie importiert man eine TXT-Datei mit dem Assistenten?**
In Excel über Datei → Öffnen (Alle Dateien) → Getrennt, Dateiursprung, Überschriften → Trennzeichen, Textqualifizierer → Datenformat → Fertig stellen.

**Was ist ein Delimiter?**
Trennzeichen (Separator) zwischen Spalten: Tab, Semikolon, Komma, Leerzeichen, beliebiges Zeichen.

**Was ist ein Textqualifizierer?**
Zeichen, das Zeichenketten umgibt (" oder '), damit ein Trennzeichen im Text nicht als Spaltentrennung gilt.

**Umlaute falsch beim Import?**
Dateiursprung 65001: Unicode (UTF-8).

**Wie importiert man JSON in Excel?**
Daten → Daten abrufen → Aus Datei → Aus JSON → Power Query: In Tabelle konvertieren, erweitern, Datentypen → Schliessen & laden.

**Zahlen sind linksbündig mit grünem Dreieck – was tun?**
Zahl als Text gespeichert → Daten → Text in Spalten → Fertig stellen (oder «In Zahl umwandeln»).

**Formel Umsatz pro Kategorie?**
=SUMMEWENNS(Umsatzspalte; Kategoriespalte; Kategorie; Auswertenspalte; "Ja").

**Wie stellt man den Rabatt sinnvoll dar?**
Brutto = Menge × Preis, Netto = Brutto − Rabatt; gestapelte Säule Netto + Rabatt pro Kategorie.

**Was tun bei fehlendem Preis?**
Preis vom gleichen Produkt übernehmen (wenn eindeutig), sonst ausschliessen; dokumentieren.

**Was tun bei fehlender Menge?**
Herleiten, wenn möglich (z. B. aus Rabatt), sonst nicht raten, sondern ausschliessen; dokumentieren.
