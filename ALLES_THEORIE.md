# M162 LB1 - ALLES IN EINER DATEI (Ctrl+F)

> Teil A: Spick (Zusammenfassung, Fragen und Antworten, Lösungen, Praxis). Teil B und C (alle Original-Theorieseiten und Aufträge aus dem GitLab-Repo) werden angehängt, sobald du `original_holen.ps1` ausführst.

# TEIL A - SPICK

---

# M162 LB1 – Theorie-Spick (komplett)

> Alles, was im Theorie-Teil der LB1 geprüft wird. Gleiche Reihenfolge wie die Lernziele.
> Tipp: **Ctrl+F** mit einem Stichwort (z. B. «ordinal», «LIFO», «UTF-8», «Profilbildung», «Kreisdiagramm»).

## Inhalt

1. [Strukturierte und unstrukturierte Daten](#1-strukturierte-und-unstrukturierte-daten)
2. [Dateiformate und Strukturierungsgrad](#2-dateiformate-und-strukturierungsgrad)
3. [Merkmalstypen und Skalentypen](#3-merkmalstypen-und-skalentypen)
4. [Datentypen](#4-datentypen)
5. [Datenstrukturen](#5-datenstrukturen)
6. [Zeichencodierung](#6-zeichencodierung)
7. [Datensicherheit und Datenschutz, Profilbildung](#7-datensicherheit-und-datenschutz-profilbildung)
8. [JSON](#8-json)
9. [Diagrammtypen (Arten und Einsatzgebiete)](#9-diagrammtypen-arten-und-einsatzgebiete)
10. [Datenqualität](#10-datenqualität)
11. [Open Data](#11-open-data)
12. [Excel-Import (TXT/CSV/JSON)](#12-excel-import-txtcsvjson)
13. [Diagramme in Excel erstellen](#13-diagramme-in-excel-erstellen)
14. [Fallen und Merksätze](#14-fallen-und-merksätze)

---

## 1. Strukturierte und unstrukturierte Daten

### Was ist eine Datenstruktur?
- Eine **Datenstruktur** ist ein Objekt zur **Speicherung und Organisation von Daten**.
- Die Daten sind **auf eine bestimmte Art angeordnet und verknüpft**, damit Zugriff und Verwaltung **effizient** sind.
- Eine Datenstruktur wird vor allem durch ihre **Operationen** charakterisiert (Zugriff, Verwaltung: einfügen, suchen, löschen …).
- Wird der Schwerpunkt auf die Operationen gelegt, spricht man auch von einem **abstrakten Datentyp**. Der Übergang ist nicht klar definiert.
- **Grundformen**: Tabelle, Beziehung, Baum, Register, Kette. Spezialisierungen davon, z. B. **B-Baum** (Spezialisierung des Baums, gut für Datenbanken).
- Der **Ressourcenbedarf** eines Algorithmus (Laufzeit und Speicherplatz) hängt von der **Wahl der Datenstruktur** ab.

### Strukturierte Daten
- Folgen einer **exakten Beschreibung (Spezifikation)** bzw. einem **Schema / Datenmodell**.
- Können von Programmen **direkt gelesen, durchsucht, sortiert und ausgewertet** werden.
- Beispiele: Tabelle, Datenbank, CSV, JSON, XML, Adressliste, Lagerverwaltung.

### Unstrukturierte Daten
- Digitalisierte Informationen in einer **nicht formalisierten Struktur**.
- Programme können **nicht über eine einzelne Schnittstelle aggregiert** darauf zugreifen.
- Haben **kein Datenmodell** und meist **keine Metadaten**. In Textdokumenten sind Metadaten und Daten **vermischt**.
- Beispiele: **digitale Texte in natürlicher Sprache**, **Tonaufnahmen menschlicher Sprache**, Bilder, Videos.
- Im Unternehmen liegen oft wichtige Infos in unstrukturierten Daten. Werden sie nicht erfasst, kann das **rechtliche Probleme** verursachen. Darum kümmern sich **Wissensmanagement und Datenmanagement** darum.

### Semi-strukturierte Daten
- Teilweise strukturiert, teilweise frei.
- Standardbeispiel: **E-Mail**. Empfänger, Absender, Betreff (Titel) sind strukturiert, der **Inhalt ist strukturlos**.
- Weitere Beispiele: HTML-Seite, JSON/XML mit freien Textfeldern.

### Metadaten
- **Metadaten = Daten über Daten**: zusätzlich hinterlegte Informationen über die eigentlichen Daten.
- Beispiele: Datum und Uhrzeit der Erstellung, Autor, Dateigrösse, Format, Kamera bei Fotos.

### Modellierung
- Viele Daten sind ursprünglich unstrukturiert. Sie gewinnen Struktur, indem sie durch **menschliche Intervention in ein Schema gebracht** werden = **Modellierung**.
- **Nachteil**: Strukturierung ist oft mit **Informationsverlust** verbunden.

### Verfahren zur Strukturierung unstrukturierter Daten
1. **Textanalyse / Text-Mining**: seit Jahren am Markt, solide Marktreife. Manuell, statistisch, mit maschinellem Lernen oder Verarbeitung natürlicher Sprache. Liefert Begriffe und Konzepte in **Thesauri** (für Business-Intelligence-Analysen).
2. **Maschinelles Lernen**: basiert auf statistischen Verfahren (**Bayes-Klassifikatoren, neuronale Netze, latente semantische Analyse LSA**). Effektiver als klassische Statistik, aber nicht überall anwendbar. Braucht **Überwachung und Training** und tiefes Fachwissen.
3. **Linguistische Verfahren**: können **schneller** als maschinelles Lernen und manchmal **genauer** sein. Reduzieren **Mehrdeutigkeit (Ambiguität)**, brauchen aber **menschliche Intervention**. Modelle **einfacher zu verstehen** als LSA/ML.

### Organisation von Daten
- Neben der **Form** (Text, Ton, Bild …) ist die **Art der Organisation** (Sortierung, Ordnung) wichtig.
- Die Organisation bestimmt, **wie auf Information zugegriffen werden kann**: ob man suchen kann, ob man Elemente vergleichen kann.
- Synonyme für Organisation: **Struktur, Ordnung**.

### Strukturierungsgrad – Tabelle aus dem Unterricht

| | **schwach strukturiert** | **mässig strukturiert** | **stark strukturiert** |
|---|---|---|---|
| **Daten** | beliebiger Text | Tabellen, Listen | Adressen, Lagerverwaltung |
| **Suchen** | schlecht | gut nach sortiertem Kriterium | nach vielen Kriterien möglich |
| **Werkzeug (analog)** | gedruckte Unterlagen | Karteikasten | Archiv |
| **Einfügen** | beliebige Position, einfach | nach Position sortiert | Position und Beziehungen, aufwendig |
| **elektronische Verarbeitung** | Suchmaschine | Tabellenkalkulation | Datenbank |
| **Software-Tool** | **Word** | **Excel** | **Access / Workbench** |

### Strukturierungsgrad im Detail
- **Textdaten**: unstrukturiert. Ausser dem Zeichensatz **keine Einschränkungen**. Auswertungsmöglichkeiten **sehr beschränkt**. Beispiel: Ein Börsenkurs in Worten beschrieben kann **nicht als Liniendiagramm** dargestellt werden.
- **Tabellendaten**: **mässig strukturiert**. Zeilen und Spalten, Daten müssen als Typ «Text» oder «Zahl» definiert werden. Zahlen, die als «Text» definiert sind → Excel kann **kein Diagramm** erstellen. Stärken: sortierte Listen nach verschiedenen Kriterien, schnelles Auswerten von Zahlenreihen.
- **Datenbanken**: 2 bis viele hundert Tabellen, Daten **stark strukturiert** als **Datensätze**. Tabellen stehen in **genau definierter Beziehung** zueinander, Daten sind voneinander abhängig → **sehr gute Auswertemöglichkeiten**. Ein Roman oder Märchenbuch wäre in Datenbankform schlecht lesbar.

### Merkmale stark strukturierter Daten
- vollständig sortiert oder sortierbar
- nach **mehreren Kriterien** sortierbar
- Suchen nach einem sortierten Kriterium ist **einfach und schnell**
- **Einfügen ist aufwändig**, weil die passende Stelle gesucht werden muss

### Merkmale schwach strukturierter Daten
- nicht sortiert
- Suchen nach sortierten Werten ist **aufwändig**
- Einfügen geht **einfach** und ist fast **überall** möglich

> **Merksatz:** Je stärker strukturiert, desto besser das Suchen/Auswerten – desto aufwendiger das Einfügen.

### Suchmaschinen-Widerspruch (Auftrag Suchmaschinen)
- HTML-Seiten sind Text (eher unstrukturiert), trotzdem finden Suchmaschinen sehr schnell passende Resultate.
- Lösung: **Crawler** sammeln Seiten, die Suchmaschine baut vorher einen **Index** (strukturiert: Wort → Seiten). Sie nutzt die **HTML-Struktur** (Titel, Überschriften, Links, Meta-Tags, strukturierte Daten wie schema.org), **Ranking** (Links, Aktualität, Standort, Klickverhalten) und **Text-Mining/KI**.
- → Die Suchmaschine **strukturiert die Daten vorher** (Modellierung), sie sucht nicht im unstrukturierten Text.
- Unterschiede Google / Bing / DuckDuckGo: **eigener Index**, **eigener Ranking-Algorithmus**, **Personalisierung** (Google/Bing nach Standort/Verlauf, DuckDuckGo nicht), Werbung.

---

## 2. Dateiformate und Strukturierungsgrad

| Art | Typische Endungen | Strukturierungsgrad |
|---|---|---|
| **Text** | TXT, JSON, XML, CSV, HTML | natürlicher Text = **sehr schwach / unstrukturiert**. Text mit strenger Syntax (JSON, XML, CSV) = **strukturiert**, maschinenlesbar. |
| **Grafik** | PNG, JPG, GIF, SVG | Information im Bild = **unstrukturiert** (Momentaufnahme, maschinell nicht direkt lesbar). Speicherung selbst strukturiert (Pixel-Raster). |
| **Video / Sound** | WAV, MP3, MP4, AVI, MPEG, MKV | **analoge Signale, digitalisiert** → Information **unstrukturiert**, Speicherung strukturiert (**Samples**). |

- **Text** = «Aneinanderreihen» von zusammengehörenden Zeichen (ASCII, UTF-8 …), die einen Sachverhalt beschreiben. Gut für **Volltextsuche**.
- **Vorteil von Text**: Menschen können ihn einfach verstehen und bearbeiten.
- **HTML** ist eine spezielle Ausprägung von XML für Webseiten.
- **Pixelgrafik** = punktförmige Speicherung (Raster). Beim Vergrössern pixelig. Beispiele: PNG, JPG, GIF.
- **Vektorgrafik** = berechnete Darstellung, jeder Punkt wird berechnet. Beliebig skalierbar. Beispiel: **SVG**.
- JPG: verlustbehaftete Kompression (Fotos). PNG: verlustfrei, Transparenz (Grafiken, Screenshots). GIF: max. 256 Farben, Animation.

---

## 3. Merkmalstypen und Skalentypen

### Übersicht (Bild «Skalenniveaus» aus dem Unterricht)

```
                         Daten
        ┌──────────────────┼──────────────────┐
   Nominalskala       Ordinalskala      Kardinalskala / metrische Skala
   (meist diskret)    (meist diskret)   (meist stetig)
   - keine            - Rangordnung     ├─ Intervallskala   (kein natürlicher Nullpunkt)
     Rangordnung      - keine inter-    └─ Verhältnisskala  (natürlicher Nullpunkt)
                        pretierbaren     - Rangordnung
                        Abstände         - interpretierbare Abstände
   Bsp: Geschlecht,   Bsp: Schulnoten,  Bsp: Preis in EUR, Abstand in cm
   Studiengang,       Steuerklassen,
   Familienstand,     Präferenz-
   Telefonnummer      rankings
        └──── häufbar / nicht häufbar ────┘
```

- **Nominal** und **ordinal** = **qualitative** (kategoriale) Merkmale.
- **Kardinal (metrisch)** = **quantitative** Merkmale.

### Nominalskala
- Werte stehen **in keiner Rangordnung** zueinander. Keine Auswahl ist besser als eine andere.
- Mögliche Vergleiche: nur **gleich / ungleich** (=, ≠). Man kann zählen (Häufigkeit), aber nicht sortieren oder rechnen.
- Beispiele: **Lieblingsmodul**, Geschlecht, Studiengang, Familienstand, **Telefonnummer**, Farbe, Zahlungskanal (Karte/Twint/Bar), Kategorie.
- Achtung: Eine **Telefonnummer** oder **PLZ** ist nominal, obwohl sie aus Ziffern besteht (Rechnen ergibt keinen Sinn).

### Ordinalskala
- Werte stehen in einer **Rangordnung**, aber die **Abstände sind nicht interpretierbar** (nicht sicher gleich gross).
- Vergleiche: =, ≠, **<, >** (sortieren möglich), aber keine sinnvollen Differenzen.
- Beispiele: **Schulnoten / Modulnote**, Steuerklassen, Präferenzrankings, Kleidergrösse S/M/L, Zufriedenheit «sehr gut / gut / schlecht», Bewertung 1–5 Sterne, Altersklassen (13–15, 16–18 …), Platzierung im Rennen.

### Kardinalskala (metrische Skala)
- **Rangordnung UND interpretierbare (gleichmässige) Abstände**.
- Vergleiche: =, ≠, <, >, **+, −** (Abstände/Differenzen sinnvoll).
- Beispiele: **Wassermenge in Litern**, Preis in CHF/EUR, Abstand/Grösse in cm, Gewicht in kg, Temperatur, Anzahl Stück, Alter in Jahren.
- Unterteilung:
  - **Intervallskala**: **kein natürlicher Nullpunkt** → Differenzen sinnvoll, Verhältnisse nicht. Beispiel: **Temperatur in °C** (20 °C ist nicht «doppelt so warm» wie 10 °C), Jahreszahl.
  - **Verhältnisskala**: **natürlicher Nullpunkt** → auch Verhältnisse sinnvoll («doppelt so viel»). Beispiel: Preis, Länge in cm, Gewicht, Alter, Menge.

> **Prüfungsfalle Note:** Die Note ist **keine Kardinalskala**, sondern **ordinal**: Der Aufwand von Note 4 zu 5 ist nicht unbedingt gleich gross wie von 5 zu 6.

### Diskret vs. stetig
- **Diskret**: Anzahl möglicher Ausprägungen ist **abzählbar**.
  - Beispiel aus dem Unterricht: Lieblingsmodul aus dem Berufsbild Informatik (feste Anzahl Module).
  - Weitere: Anzahl Kinder, Würfelaugen, Menge in Stück, Note.
- **Stetig**: Anzahl möglicher Ausprägungen ist **nicht abzählbar** (unendlich viele Zwischenwerte möglich).
  - Beispiel aus dem Unterricht: Kommentar zum Modul m162 (jede Person kann beliebigen Text schreiben).
  - Weitere: Körpergrösse, Gewicht, Zeit, Temperatur, Preis (theoretisch beliebig fein).
- Faustregel aus dem Bild: **Nominal und ordinal meist diskret**, **kardinal meist stetig**.
- Hinweis aus dem Auftrag Fragebogen: Typen können kombiniert werden (z. B. eine Frage ist gleichzeitig nicht häufbar und nominal).

### Häufbar vs. nicht häufbar
- **Häufbar**: **mehrere Ausprägungen gleichzeitig** möglich.
  - Beispiel: «Welche Module haben Sie im letzten Semester besucht?», «Welche Sprachen sprechen Sie?», «Welche Spiele spielen Sie?»
- **Nicht häufbar**: **nur eine Ausprägung** möglich.
  - Beispiel: «Welches ist Ihr **Lieblingsmodul**?», Geschlecht, Alter, Geburtsort.

### Schnelltest: Welcher Typ?

| Merkmal | Skala | diskret/stetig | häufbar |
|---|---|---|---|
| Geschlecht | nominal | diskret | nein |
| Lieblingsfarbe | nominal | diskret | nein |
| Hobbys | nominal | diskret | **ja** |
| Postleitzahl | nominal | diskret | nein |
| Note 1–6 | **ordinal** | diskret | nein |
| Zufriedenheit 1–5 | ordinal | diskret | nein |
| Kleidergrösse S/M/L | ordinal | diskret | nein |
| Altersklasse 16–18 | ordinal | diskret | nein |
| Alter in Jahren | kardinal (Verhältnis) | diskret (ganze Jahre) / stetig | nein |
| Körpergrösse in cm | kardinal (Verhältnis) | **stetig** | nein |
| Temperatur in °C | kardinal (**Intervall**) | stetig | nein |
| Preis in CHF | kardinal (Verhältnis) | stetig | nein |
| Anzahl Geschwister | kardinal (Verhältnis) | **diskret** | nein |
| Freitext-Kommentar | nominal | **stetig** (nicht abzählbar) | nein |

---

## 4. Datentypen

> Gelten **allgemein**, nicht für eine bestimmte Programmiersprache oder Datenbank. Zu jedem Typ: **Bezeichnung, Wertebereich, Operationen**.

### Einfache Datentypen

| Datentyp | Bezeichnungen | Wertebereich | Operationen |
|---|---|---|---|
| **Ganze Zahlen** | BIGINT, BIN, BINARY, BYTE, COMP, **INT, INTEGER**, LONG, MEDIUMINT, SHORT, SMALLINT | meist **32 Bit (−2³¹ … 2³¹−1)**, auch 16 / 64 Bit | +, −, *, <, >, =, Division mit Rest, Modulo |
| **Natürliche Zahlen** | BYTE, CARDINAL, NATURAL, **UNSIGNED** (CHAR/INT/LONG/SHORT), WORD | meist 32 Bit (**0 … 2³²−1**), auch 8 / 16 / 64 Bit | +, −, *, <, >, =, Division mit Rest, Modulo |
| **Festkommazahlen (Dezimalzahlen)** | COMP-3, **CURRENCY**, PACKED DECIMAL, DEC, **DECIMAL, NUMERIC** | abhängig von der **maximalen Stellenanzahl** (meist vorzugeben); CURRENCY (64 Bit): −922'337'203'685'477.5808 … 922'337'203'685'477.5807 | +, −, *, <, >, =, Division mit Rest, Modulo |
| **Aufzählungstypen** | **ENUM**, SET oder implizit | **frei wählbar**, z. B. (SCHWARZ, ROT, BLAU, GELB) | <, >, = |
| **Boolean (logische Werte)** | **BOOL, BOOLEAN**, LOGICAL, implizit | **(TRUE, FALSE)** oder (≠0, =0) oder (=−1, =0) | NOT, AND, XOR, NOR, NAND, OR, =, ≠, >>, << (Shift/Rotate) |
| **Zeichen (einzelnes Zeichen)** | **CHAR, CHARACTER** | alle Elemente des **Zeichensatzes** (z. B. Buchstaben) | <, >, =, Konvertierung in INTEGER |
| **Gleitkommazahlen** | **DOUBLE**, DOUBLE PRECISION, EXTENDED, **FLOAT**, HALF, LONGREAL, **REAL**, SINGLE, SHORTREAL | verschiedene Definitionen | +, −, *, /, <, >, = |
| **Zeiger** | ACCESS, **POINTER**, IntPtr, Stern (*) | **Adresse** des Basistyps (oft anonym) | Referenz, Dereferenz, teils +, −, *, / |
| **Konstanter Nullzeiger** | **NULL**, VOID, None, NIL, Nothing | keiner | = |

- Nullzeiger: verschieden von allen Zeigern auf Objekte («zeigt auf nichts»).
- **Festkomma vs. Gleitkomma**: Festkomma = feste Anzahl Nachkommastellen, **exakt** → ideal für **Geld** (±2'345.1234). Gleitkomma = Zahl mit Exponent (±2.345 E ±12), riesiger Bereich, aber **Rundungsfehler** möglich → für Messwerte/Wissenschaft.
- Ganze Zahlen inkl. negative (−2'345), natürliche Zahlen nur ≥ 0 (2'345).

### Zusammengesetzte Datentypen

| Datentyp | Bezeichnungen | Wertebereich | Operationen |
|---|---|---|---|
| **Zeichenkette fester Länge** | Array of CHAR, **CHAR(n)**, CHAR[n] | alle möglichen Zeichenketten | Stringfunktionen (Teilstring, **Konkatenation** = Zusammensetzung), <, >, = |
| **Zeichenkette variabler Länge** | **String**, Array of CHAR, **VARCHAR**, **CLOB** (Character Large Object), **Text** | Zeichenketten variabler Länge | Teilstring, **Länge**, Konkatenation, <, >, = |
| **Datum & Zeit** | **DATE, TIME, DATETIME, TIMESTAMP** | verschiedene Definitionen; oft Anzahl **Millisekunden seit 1900** als Grundlage | manchmal +, −, meist Methoden; Vergleich mit = oder Methode |
| **Binäre Datenobjekte variabler Länge** | **BLOB** (Binary Large OBject), Bild, Audio, Video | binäre Datenobjekte variabler Länge | Länge, Konkatenation, = |
| **Verbund, Satz, Struktur, Bereich** | **RECORD, STRUCT, CLASS** | Folge **verschiedener Komponenten** mit **verschiedenen Datentypen** | Vergleich (nur gleich/verschieden), Zuweisung |

- Zeichenketten sind eigentlich eine **Reihung von Zeichen (Character)**, werden aber separat aufgeführt, weil sie in vielen Sprachen vordefiniert sind.
- Länge eines variablen Strings: implizit durch **Endezeichen (ASCII \0)**, explizit durch eine Variable oder über eine Standardfunktion.
- **Datumsformat** wird mit einer Zeichenkette definiert, z. B. `dd.MM.yyyy - HH:mm:ss` oder `d.M.yy / H:m`.
- **Verbund-Beispiel**: `type Prüfung is RECORD (Fach: STRING, Schueler: STRING, Punkte: INTEGER, Lehrer: STRING, Termin: DATUM)`.

### Bild «Datentypen» aus dem Unterricht (Zusammenfassung)
- «**D**ies ist ein Text, der sich ändert!» → **einzelnes Zeichen** (D), **Zeichenkette fix** («Dies ist ein Text»), **Zeichenkette variabel** («, der sich ändert!»), **Zeiger** (auf Element), **NULL-Zeiger** (konstant).
- **Aufzählungstyp**: Rot, Blau, Grün. **Boolean**: False, True.
- Zahlenstrahl: **ganze Zahlen** (−2'345), **natürliche Zahlen** (2'345), **Festkommazahlen** (±2'345.1234), **Gleitkommazahlen** (±2.345 E ±12).
- **Datum/Uhrzeit**, **binäre Datenobjekte** (unstrukturierter BLOB, Bild, Audio, Video).
- Alles zusammen kann zu einem **Verbund / einer Struktur** zusammengefasst werden.

### Vereinfachtes Memory Management (Java): Stack und Heap
- Im RAM gibt es **Stack** und **Heap**.
- **Einfache Datentypen** (int, boolean, char, double …) werden **direkt im Stack** gespeichert.
- **Komplexe / zusammengesetzte Datentypen** (String, Objekte, Arrays) werden im **Heap** gespeichert und im Stack mit einem **Pointer referenziert**.
- Darum existieren **Pointer auch in Java und C#** – sie sind versteckt. In C/C++ arbeitet man direkt mit Pointern.

### Typische Zuordnungen (Auftrag Datentypen)

| Wert | Datentyp(en) |
|---|---|
| `A` | CHAR (oder String) |
| `23` | INTEGER (auch Byte, Float, String möglich) |
| `12021.25` | DECIMAL / Festkomma (oder FLOAT) |
| `0` | INTEGER oder BOOLEAN (0 = false) |
| `Ciara` | String / VARCHAR |
| `12.2341235211` | FLOAT / DOUBLE (Gleitkomma) |
| `true` | BOOLEAN |
| `oben,unten` | ENUM / SET (oder String) |
| `.f},ÌúþÃ¸ìîìbõ©/=¹ryïòƒÇâ‘hðÂ.š¿ã‘q` | **BLOB** (Binärdaten als Text angezeigt) |
| `{name: "Meier", vorname: "Maxwell", alter: 21}` | **Verbund / RECORD / Objekt** |

---

## 5. Datenstrukturen

> Für die klassische imperative Programmierung entwickelt. Andere Paradigmen (z. B. funktionale Programmierung) können andere Datenstrukturen erfordern.

### Übersicht

| Struktur | Prinzip | Operationen | Analogie (Unterricht) | Anwendung |
|---|---|---|---|---|
| **Datensatz / Record / Tupel** | Werte, die **andere Werte enthalten**, **feste Anzahl und Folge**; identifiziert durch ein Datenfeld | Zugriff auf Felder | **eine Zeile einer Tabelle** | Kunde, Song, Adresse |
| **Array** | **mehrere Variablen vom selben Datentyp**, **Zugriff über Index**; mehrdimensional möglich | Lesen/Schreiben per Index | **Take-Away Food Ketten mit Ziehnummern** | Listen, Matrizen |
| **Assoziatives Array (Dictionary)** | Zugriff über **Schlüssel** statt Zahl; z. B. mit Hashtabelle umgesetzt | get/put per Schlüssel | — | ["pos01" = "Position 01"] |
| **Verkettete Liste** | **dynamische Speicherung** beliebig vieler Objekte; jedes Element hat **Verweis auf das nächste** | einfügen, löschen, durchlaufen | **Zug-Komposition** (Wagen verbunden) | **Blockchain**, Undo/Redo, Playlist, Druckerwarteschlange, Basis für Stack/Queue |
| **Stapelspeicher / Stack (Kellerspeicher)** | **LIFO** (Last In, First Out): nur in **umgekehrter Reihenfolge** lesbar | **push** (ablegen), **pop** (oberstes lesen + entfernen), **top/peek** (oberstes lesen ohne löschen) | **Einsteigen in Bus/Metro**: wer zuletzt einsteigt, steigt zuerst aus | Zurück-Button, Undo, Funktionsaufrufe |
| **Warteschlange / Queue** | **FIFO** (First In, First Out): in **gleicher Reihenfolge** lesbar | **enqueue** (anstellen), **dequeue** (vorderstes lesen + entfernen) | **Warteschlange vor Club/Disko** | Druckauftrag, Server-Anfragen |
| **Vorrangwarteschlange / Priority Queue** | weicht von FIFO ab: Einfügen **sortiert nach Priorität**; dequeue liefert **höchste Priorität**; meist mit **Heap** umgesetzt | **insert**, dequeue | **Club-Schlange mit VIP-Liste** | Notfallaufnahme, Prozess-Scheduling |
| **Graph** | überwindet Unidirektionalität; **Referenzen auf mehrere Objekte** (Knoten + Kanten) | einfügen, löschen, finden | **GPS-Navigationssystem** | Strassennetz, soziale Netzwerke |
| **Baum** | **spezieller Graph**: **nur eine eingehende**, aber **mehrere ausgehende** Verknüpfungen | einfügen, löschen, suchen | (Stammbaum, Ordnerstruktur) | Dateisystem, **B-Baum** in Datenbanken |
| **Binärbaum** | Spezialform: **höchstens zwei Kinder**; oft **höhen-balanciert** | | | |
| **Suchbaum (geordneter Baum)** | Elemente **geordnet** abgelegt → **schnelles Finden** | | | Index |
| **Heap (Halde, Haufen)** | **Baum + Operationen einer Vorrangwarteschlange** | **insert, remove, extractMin**, auch **merge, changeKey** | | Priority Queue, Heapsort |
| **Hashtabelle (Streuwerttabelle)** | **spezielle Indexstruktur**, **Speicherposition wird direkt berechnet** (Hashfunktion) | einfügen, suchen (sehr schnell) | | Dictionary, Index, Cache |

### Details, die gerne gefragt werden
- **Record**: Ob runde oder eckige Klammern spielt keine Rolle. Wichtig: Daten gehören thematisch zusammen, meist gibt es mehrere Records gleichen Typs → **eine Tabelle pro Typ**. Beispiele: `(ID=12, Vorname=Hans, Nachname=Wenger, Telefonnummer=07911111111, Adresse=Zuercherstrasse 12)`, `[Länge=4.5, Song=Patience, Band=Guns'n'Roses]`.
- **Array**: In dynamisch typisierten Sprachen (Python list, JavaScript Array) können «Array-ähnliche» Strukturen auch **verschiedene Typen** enthalten. Beispiele: `[12, 45, 23, 38, 28]`, `["Hans", "Werner", "Sabine", "Rafael", "Susanne"]`.
- **Hashtabelle vs. Baum**: Bäume können alle Indexwerte **in einer Ordnung** wiedergeben, brauchen aber **mehr Verwaltungsaufwand**. Hashtabellen sind schneller beim direkten Zugriff, aber **ungeordnet**. Bei sehr grossen Datenmengen: **verteilte Hashtabelle**. Suche mit Hashtabelle = **Hashverfahren**.
- **Stack vs. Queue**: Stack = LIFO (Stapel Teller), Queue = FIFO (Schlange).

### Auftrag Datenstrukturen – Lösungen
1. **Adressliste mit mehreren 100 Datensätzen** → **Records in einer Tabelle / Array**; zum schnellen Suchen **Hashtabelle** oder **Suchbaum** als Index.
2. **Viele Werte, schneller Zugriff** → **Hashtabelle** (Position berechnet), **Array** (bei bekanntem Index), **Suchbaum** (wenn sortiert).
3. **Sortieralgorithmus für Zahlen** → **Array** (Index, tauschen), **Heap** (Heapsort), **Binärbaum**.
4. **Uni Zürich Modulregistrierung (Serverüberlastung)** → **Warteschlange (Queue, FIFO)**: Anfragen werden gespeichert und der Reihe nach abgearbeitet.

---

## 6. Zeichencodierung

### Grundidee
- Jedes Zeichen (Zahlen, Buchstaben, Zeilenumbrüche …) wird **binär** gespeichert. Ein Zeichensatz weist jedem Zeichen eine **feste Zahl** zu.
- Durch **Metadaten** weiss ein Programm, ob ein Byte ein Zeichen oder eine Zahl ist. Eigentlich ist es dasselbe.

### ASCII (American Standard Code for Information Interchange)
- **7 Bit** → **128 Zeichen** (0–127). Keine Umlaute.
- Zeichen `A` = Zahl `65` = binär `01000001` → **gleichwertig**.
- Java-Beispiele:
  - `char c = 'A'; int i = c;` → i = **65**
  - `int i = 65; char c = i;` → c = **'A'**
  - `char c = '1'; int i = c;` → i = **49** (nicht 1!)
- **Wichtig:** Die Zahl 65 als **Zeichenkette** «65» braucht **zwei** Zeichen: '6' = **54** (00110110) und '5' = **53** (00110101).

### Wichtige ASCII-Codes

| Zeichen | dez | hex | binär |
|---|---:|---:|---|
| NUL (\0) | 0 | 00 | 00000000 |
| TAB (Tabulator) | 9 | 09 | 00001001 |
| **LF** (Line Feed, neue Zeile) | 10 | 0A | 00001010 |
| **CR** (Carriage Return, Zeilensprung/Wagenrücklauf) | 13 | 0D | 00001101 |
| Leerzeichen (Space) | 32 | 20 | 00100000 |
| ! | 33 | 21 | 00100001 |
| " | 34 | 22 | 00100010 |
| # | 35 | 23 | 00100011 |
| $ | 36 | 24 | 00100100 |
| % | 37 | 25 | 00100101 |
| & | 38 | 26 | 00100110 |
| ' | 39 | 27 | 00100111 |
| ( | 40 | 28 | 00101000 |
| ) | 41 | 29 | 00101001 |
| * | 42 | 2A | 00101010 |
| **+** | **43** | **2B** | 00101011 |
| , | 44 | 2C | 00101100 |
| - | 45 | 2D | 00101101 |
| . | 46 | 2E | 00101110 |
| / | 47 | 2F | 00101111 |
| **0** | **48** | **30** | 00110000 |
| 1 | 49 | 31 | 00110001 |
| 5 | 53 | 35 | 00110101 |
| 6 | 54 | 36 | 00110110 |
| 9 | 57 | 39 | 00111001 |
| : | 58 | 3A | 00111010 |
| ; | 59 | 3B | 00111011 |
| < | 60 | 3C | 00111100 |
| = | 61 | 3D | 00111101 |
| > | 62 | 3E | 00111110 |
| ? | 63 | 3F | 00111111 |
| @ | 64 | 40 | 01000000 |
| **A** | **65** | **41** | 01000001 |
| B | 66 | 42 | 01000010 |
| Z | 90 | 5A | 01011010 |
| [ | 91 | 5B | |
| \ | 92 | 5C | |
| ] | 93 | 5D | |
| _ | 95 | 5F | |
| **a** | **97** | **61** | 01100001 |
| b | 98 | 62 | 01100010 |
| **n** | **110** | **6E** | 01101110 |
| z | 122 | 7A | 01111010 |
| { | 123 | 7B | |
| } | 125 | 7D | |
| **DEL** | **127** | **7F** | 01111111 |

- Bereiche: **0–9 = 48–57 (hex 30–39)**, **A–Z = 65–90 (hex 41–5A)**, **a–z = 97–122 (hex 61–7A)**.
- Steuerzeichen: 0–31 und 127.
- **Kleinbuchstabe = Grossbuchstabe + 32** (z. B. A 65 → a 97).
- **Ziffer z = 48 + z** (z. B. '7' = 55).
- Zeilenende: **Windows CR+LF** (13 10), **Linux/macOS LF** (10).

### 8-Bit-Zeichensätze
- ASCII (7 Bit) reicht nicht für alle Zeichen → das **8. Bit** (= **1 Byte** pro Zeichen) bringt **weitere 128 Werte** (128–255).
- **ANSI**: Erweiterung des ASCII-Codes, genormt vom **American National Standards Institute**; Standard auf Windows und Macintosh in Amerika.
- Für andere Länder wurden die oberen 128 Werte anders belegt → Computer muss zwischen **Codepages** (Zeichensatztabellen) umschalten.
- **ISO/IEC 8859-1 / Latin-1**: Codepage, die oft in **Europa** verwendet wird (lateinische Zeichen und **Umlaute**).

### Unicode
- Entstanden **Ende der 80er-Jahre**, Ziel: **alle Sprachen der Welt in einem Zeichensatz** (auch tote Sprachen, z. B. **Runen**).
- Anfangs **16 Bit**, **2001 auf 32 Bit** umgestellt. **Unicode 4 (2003)**: ca. **100'000 Zeichen**.
- Codierungen:
  - **UTF-32**: jedes Zeichen **4 Byte** (viel Speicher).
  - **UTF-16**: häufige Zeichen **2 Byte** (sonst 4) – **Java** verwendet UTF-16.
  - **UTF-8**: **1 bis 4 Byte** – häufigste Kodierung, besonders im **Internet**.

### UTF-8
- Abkürzung: **UCS Transformation Format 8-Bit**; **UCS = Universal Character Set**.
- Die **ersten 128 Zeichen = ASCII** (1 Byte: `0` + 7 Bit ASCII-Code).
- UTF-8 im Web ist eine **Empfehlung, keine Pflicht**. Anteil Websites mit UTF-8: Mai 2017 **89.0 %**, März 2018 **91.4 %**, März 2020 **95 %**.
- **Die Bitfolge am Anfang des ersten Bytes bestimmt die Länge**:

| Länge | Bitmuster | Beispiel |
|---|---|---|
| 1 Byte | `0xxxxxxx` | `A` → 41 |
| 2 Byte | `110xxxxx 10xxxxxx` | **`ß` → C3 9F** (11000011 10011111), `ä` → C3 A4, `ü` → C3 BC, `ö` → C3 B6, `é` → C3 A9 |
| 3 Byte | `1110xxxx 10xxxxxx 10xxxxxx` | **`➞` → E2 9E 9E**, `€` → E2 82 AC |
| 4 Byte | `11110xxx 10xxxxxx 10xxxxxx 10xxxxxx` | **`😄` → F0 9F 98 84** |

- Merksatz: **11** am Anfang = 2 Byte, **111** = 3 Byte, **1111** = 4 Byte. **Folgebytes beginnen immer mit 10**.

### Falsch dargestellte Zeichen («Mojibake»)
- «GrÃ¶sse», «ZÃ¼rich», «Ã¤» statt «ä» → eine **UTF-8-Datei wurde als ANSI / Latin-1 gelesen**.
- Lösung beim Excel-Import: **Dateiursprung 65001: Unicode (UTF-8)**.
- Lösung bei HTML: Datei-Codierung und `<meta charset="UTF-8">` müssen **übereinstimmen**. Entweder Datei in UTF-8 speichern (Notepad++: Codierung → Konvertieren zu UTF-8) oder den Meta-Tag an die echte Codierung anpassen.

---

## 7. Datensicherheit und Datenschutz, Profilbildung

> Lernziel: «Wählt Informationen aus, welche sich für eine Auswertung eignen und berücksichtigt Aspekte bezüglich allfälliger **Schutzbedürfnisse** (z. B. Personendaten, Geheimhaltung).» Vertiefung später in M231, M182, M183.

### Unterschied

| | **Datensicherheit** | **Datenschutz** |
|---|---|---|
| Schützt | die **Daten** | die **Person** (personenbezogene Daten) |
| Ziel | Daten werden **nicht unbefugt verändert**; **Integrität** gewährleistet; Daten vollständig, korrekt, unverändert | Schutz **personenbezogener Daten** und der **Rechte der Personen an ihren eigenen Daten** |
| Betrifft | **alle Daten** | nur Daten zu einer bestimmten/bestimmbaren **natürlichen Person** |
| Massnahmen | **Zugriffsberechtigungen**, **Datensicherungen (Backups)**, **Protokollierung**, temporäre Arbeitsdaten löschen | **Datenminimierung**, **Pseudonymisierung**, **Anonymisierung**, Einwilligung, Zweckbindung |
| Bei Auswertungen | Nur mit vollständigen, korrekten, unveränderten Daten gibt es **verlässliche Ergebnisse** und fundierte Entscheidungen | Zusammenführen von Daten kann **Profile** ergeben → Schutzbedürfnis steigt |

### Datensicherheit bei Auswertungen
- Sensible Arbeitsdaten **während** der Auswertung ausreichend schützen.
- **Nach** der Auswertung temporäre Arbeitsdaten auf dem Gerät **sauber bereinigen**.
- Bei hochsensiblen Daten auch an **vom System angelegte temporäre Daten** denken: **temporäre Dateien**, **Protokolle / Logfiles**, **Zwischenspeicher von Copy&Paste**.

### Personenbezogene Daten
- **Alle Informationen**, die sich auf eine **bestimmte oder bestimmbare natürliche Person** beziehen.
- **Offensichtlich / direkt**: Name, Adresse, Geburtsdatum, AHV-Nummer, Foto.
- **Indirekte Identifikatoren**: **E-Mail-Adresse, IP-Adresse, Kundennummer, Standortdaten**, Telefonnummer, Autokennzeichen.
- Schon eine **Kombination mehrerer Informationen** kann eine Person identifizierbar machen (z. B. PLZ + Geburtsdatum + Geschlecht).

### Profilbildung
- Werden verschiedene personenbezogene Daten **zusammengeführt und analysiert**, entstehen detaillierte **Persönlichkeits-, Verhaltens- oder Leistungsprofile**.
- Profile erlauben weitreichende **Rückschlüsse** auf eine Person: **Gewohnheiten, Interessen, finanzielle Situation, Verhalten**.
- Dadurch **erhöht sich das Schutzbedürfnis erheblich**: Auch wenn die einzelnen Daten nicht sensibel wirken, kann ihre **Kombination** deutlich stärkeren Schutz erfordern.
- Beispiele: Einkaufsdaten + Standort + Login-Zeiten → Tagesablauf, Gesundheit, Finanzen; Kundenkarte (Cumulus/Supercard), Fitness-Tracker, Social Media.

### Grundsätze bei Auswertungen mit Personendaten
- **Datenminimierung**: nur die personenbezogenen Daten, die für den **Zweck tatsächlich erforderlich** sind.
- Prüfen, ob **Pseudonymisierung** oder **Anonymisierung** möglich ist, um das Risiko zu reduzieren.
  - **Pseudonymisierung**: identifizierende Merkmale durch **Kennzeichen** ersetzen (z. B. «Kunde K-1042»). Mit einer separat gespeicherten Zuordnungstabelle **wieder herstellbar**.
  - **Anonymisierung**: Personenbezug **endgültig entfernt**, nicht wieder herstellbar.
- Ergänzend (allgemeines Datenschutzwissen, Schweiz **DSG**, EU **DSGVO**): Zweckbindung, Transparenz, Einwilligung, Auskunftsrecht, besonders schützenswerte Daten (Gesundheit, Religion, politische Ansichten …).

### Schutzziele der Informationssicherheit (Zusatzwissen)
- **Vertraulichkeit** (nur Berechtigte sehen die Daten), **Integrität** (Daten unverändert/korrekt), **Verfügbarkeit** (Daten sind da, wenn man sie braucht).

---

## 8. JSON

### Was ist JSON?
- **JSON = JavaScript Object Notation**.
- **Textbasiertes Format** für **strukturierte Daten**, für Menschen lesbar und für Maschinen leicht verarbeitbar.
- Unabhängig von der Programmiersprache, Standard für **Datenaustausch im Web (APIs, REST)** und für Konfigurationsdateien.
- Dateiendung **.json**, MIME-Type `application/json`, Zeichensatz in der Regel **UTF-8**.

### Aufbau
- **Objekt** `{ }`: ungeordnete Menge von **Schlüssel-Wert-Paaren** `"schlüssel": wert`, durch Komma getrennt.
- **Array** `[ ]`: **geordnete Liste von Werten**, durch Komma getrennt.
- **Werte** (Datentypen in JSON):
  - **String**: Text in **doppelten Anführungszeichen** `"Meier"`
  - **Number**: Zahl ohne Anführungszeichen, Dezimalpunkt `21`, `4.5`, `-3`, `1.2e5`
  - **Boolean**: `true` / `false` (klein geschrieben)
  - **null**: kein Wert
  - **Objekt** und **Array** (verschachtelbar)
- JSON kennt **keinen Datums-Typ** → Datum als String (z. B. `"2026-12-07"`, ISO-Format).

### Beispiel

```json
{
  "vorname": "Maxwell",
  "nachname": "Meier",
  "alter": 21,
  "lernender": true,
  "zweitname": null,
  "hobbys": ["Gamen", "Velo"],
  "adresse": {
    "strasse": "Zürcherstrasse 12",
    "plz": "8005",
    "ort": "Zürich"
  },
  "noten": [
    { "modul": "M162", "note": 5.5 },
    { "modul": "M319", "note": 5.0 }
  ]
}
```

### Regeln (häufige Fehler)
- Schlüssel **immer** in **doppelten** Anführungszeichen → `{name: "Meier"}` ist **ungültig**, `{'name': 'Meier'}` auch.
- **Kein Komma nach dem letzten Element** (trailing comma ungültig).
- **Keine Kommentare** erlaubt.
- Dezimalzahlen mit **Punkt**, nicht Komma.
- `true`, `false`, `null` **klein** und **ohne** Anführungszeichen.
- Strings dürfen keine echten Zeilenumbrüche enthalten (→ `\n`), Sonderzeichen mit Backslash escapen (`\"`, `\\`).

### JSON vs. CSV vs. XML

| | CSV | JSON | XML |
|---|---|---|---|
| Struktur | flache Tabelle (Zeilen, Trennzeichen) | hierarchisch, **verschachtelt** | hierarchisch, Tags |
| Datentypen | keine (alles Text) | String, Number, Boolean, null, Objekt, Array | keine (alles Text, Schema optional) |
| Grösse | klein | mittel | gross (öffnende + schliessende Tags) |
| Typisch | Excel, Datenexport | Web-APIs, Konfiguration | ältere Schnittstellen, Office-Formate |

- Beim Umwandeln CSV → JSON: **jede Zeile wird ein Objekt**, die **Spaltenüberschriften werden Schlüssel**, alles zusammen ein **Array**.
- Offene Fragen, die JSON nicht abdeckt: **Datum** (nur String), **führende Nullen** (Telefon/PLZ als String speichern), **keine Pflichtfelder / keine Validierung** der Werte (dafür bräuchte es **JSON Schema**).

### Tools aus dem Unterricht
- **jsonlint.com**: validiert JSON. **liquid-technologies.com/online-json-formatter**: formatiert JSON. **jsonformatter.curiousconcept.com**: validiert/formatiert. w3schools XML Validator: validiert XML.
- Tutorials: w3schools.com/js/js_json_intro.asp, tutorialspoint.com/json, json.org (sehr formal), YouTube WebDevSimplified (12 Min).

---

## 9. Diagrammtypen (Arten und Einsatzgebiete)

> Es gibt viele weitere Diagrammtypen mit speziellen Einsatzzwecken (siehe BFS). Im Modul werden die wichtigsten behandelt.

### Liniendiagramm
- Zeigt **zeitlichen Verlauf** oder **Entwicklung (Trend)**.
- Meistens für **Vergleich über Zeit oder Perioden**.
- **Viele Datenpunkte** und **mehrere Serien** möglich.
- **Achtung**: Achsen werden evtl. **nicht linear** gezeichnet (bei **Datenlücken**) → **XY-Achsen-Diagramm (Punkt/Streudiagramm)** verwenden.
- Beispiele: Parteistärke 1919–2019, Fallzahlen pro Tag, Börsenkurs, Temperatur über das Jahr.

### Säulendiagramm
- **Balken- und Säulendiagramm sind gleichwertig** (vertikal bzw. horizontal).
- Für **Vergleiche von Kategorien**.
- Bei **wenigen Serien/Kategorien (≤ 8)**.
- **Gruppiert**: Direktvergleich **mehrerer Serien**.
- **Gestapelt**: Direktvergleich der **Gesamtwerte** über Kategorien.
- **Proportional (100 %) gestapelt**: Direktvergleich der **Proportionen / Anteile** über Kategorien.
- **Kategorien können sortiert** werden, **Achsen kann man skalieren**.
- Beispiele: Parteien 2019 gegenüberstellen, Umsatz pro Kategorie, Männer vs. Frauen pro Altersklasse.

### Balkendiagramm
- Wie Säulendiagramm (waagrecht).
- Bei **vielen Kategorien/Serien (≥ 8)** und bei **langen Beschriftungen**.
- Wird oft **sortiert nach Kategorien (Rangfolge)**.
- Beispiel: Fälle pro Kanton (26 Kantone), Rangliste.

### Kreisdiagramm (Kuchendiagramm)
- **Gute Übersicht einer Verteilung bzw. von Proportionen (Vollkreis = 100 %)**.
- **Nicht mehr als 5 Kategorien**.
- **Farben mit ausreichend Kontrast**.
- **Mehrere Serien** müssen mit **mehreren Diagrammen** abgebildet werden (ein Kreis = **eine** Datenreihe).
- Wird **anstelle von gestapelten, proportionalen Säulen** verwendet.
- **Achtung: Kuchendiagramm (3D) verzerrt Proportionen!**
- Beispiel: Anteile der Zahlungsarten, Marktanteile.

### Weitere Diagrammtypen (Zusatzwissen)
- **XY-/Punktdiagramm (Streudiagramm)**: Zusammenhang zweier Zahlenwerte, oder Zeitreihen mit ungleichen Abständen.
- **Flächendiagramm**: Verlauf über Zeit mit Betonung der Menge.
- **Ringdiagramm (Donut)**: wie Kreis.
- **Histogramm**: Häufigkeitsverteilung von Messwerten in Klassen.
- **Netzdiagramm**: mehrere Merkmale vergleichen (z. B. Profil).
- **Kombidiagramm**: Säulen + Linie (z. B. Umsatz + Wachstum in %).

### Entscheidungshilfe

| Ziel | Diagramm |
|---|---|
| Entwicklung über die Zeit / Trend | **Linie** |
| Kategorien vergleichen (≤ 8) | **Säule** |
| Viele Kategorien (≥ 8), Rangliste, lange Namen | **Balken** (sortiert) |
| Anteile am Ganzen (100 %), ≤ 5 Kategorien | **Kreis** |
| Gesamtwerte über Kategorien | **gestapelte Säule** |
| Anteile über mehrere Kategorien | **100 % gestapelte Säule** |
| Zusammenhang zweier Zahlen, ungleiche Zeitabstände | **XY-Diagramm** |
| Brutto = Netto + Rabatt pro Kategorie | **gestapelte Säule** |

### Bezeichnungen in einem Diagramm
- **Diagrammtitel**, **Achsentitel** (mit Einheit), **Rubriken / Kategorien** (horizontale Achse), **Datenreihen / Serien** (Werte), **Legende**, **Datenbeschriftungen**, **Gitternetzlinien**, **Achsenskalierung**.

### Probleme / Manipulation mit Diagrammen
- **y-Achse beginnt nicht bei 0** → kleine Unterschiede wirken riesig (Beispiel aus dem Unterricht: ARD-Grafik zum Wahlsieg der AfD, 1.9.2024 – «Absicht oder Lüge?»).
- **3D-Effekte** verzerren Proportionen.
- **Ungleiche Zeitabstände** im Liniendiagramm.
- Fehlende Achsentitel, fehlende Einheiten, fehlende Quelle.
- Zu viele Kategorien im Kreis, schlechter Farbkontrast.

---

## 10. Datenqualität

> Lernziel: «Charakterisiert einen Informationsbestand für die Verarbeitung hinsichtlich Qualität, z. B. **Vollständigkeit, Eindeutigkeit, Widersprüchlichkeit, Redundanz** und bereinigt die Daten falls nötig.»

### Ursachen für schlechte Datenqualität
- Ursprung meist bei der **Datenerfassung**.
- **Schlecht strukturierte Eingabemaske**: z. B. nur **ein Feld für die komplette Adresse** (Anschrift, Strasse, PLZ, Ort) → unterschiedlich erfasst, unstrukturiert, inkonsistent. Besser: **mehrere Felder**.
- **Unterschiedliche Interpretation derselben Felder**: Feld «Kunde» → einige tragen Firmenname ein, andere Ansprechpartner, andere beides. Lösung: **klare Feldbezeichnungen, verbindliche Erfassungsrichtlinien, Schulungen**.
- **Zusammenführung aus verschiedenen Datenquellen**: z. B. CRM «Hans Muster, Bahnhofstrasse 10» und Online-Shop «H. Muster, Bahnhofstr. 10» → nicht als dieselbe Person erkannt → **doppelte Einträge, widersprüchliche Infos**, Kunde wird bei Werbeaktion **mehrfach angeschrieben**.
- **Optionale Felder** → **unvollständige Datensätze**, sehr unterschiedliche Vollständigkeit (nicht zwingend schlecht).
- Weitere: Tippfehler, falsche Datentypen/Formate, veraltete Daten, fehlende Plausibilitätsprüfung.

### Merkmale (Dimensionen) von Datenqualität

| Merkmal | Bedeutung | Beispiel für Problem |
|---|---|---|
| **Vollständigkeit** | alle für den Zweck **erforderlichen Daten vorhanden** | fehlende E-Mail-Adresse oder PLZ |
| **Eindeutigkeit** | jeder reale Sachverhalt / jedes Objekt **genau einmal** und eindeutig identifizierbar | Kunde unter mehreren leicht abweichenden Namen |
| **Redundanz** | **dieselbe Information mehrfach gespeichert** | Kunde versehentlich mehrfach angelegt, doppelte Zeilen |
| **Widersprüchlichkeit** | unterschiedliche Datensätze/Quellen enthalten **abweichende Informationen zum gleichen Sachverhalt** | «Bahnhofstrasse 10» vs. «Bahnhofstrasse 12» |

- Zusätzlich oft genannt: **Korrektheit**, **Konsistenz / Einheitlichkeit** (gleiche Schreibweise und Formate), **Aktualität**, **Plausibilität**, **Genauigkeit**.

### Ursache-Wirkung
**fehlende Eindeutigkeit → Redundanz → Widersprüchlichkeit → Vollständigkeit leidet**
- Fehlt Eindeutigkeit, wird dieselbe Entität mehrfach gespeichert (Redundanz).
- Werden die redundanten Datensätze unabhängig gepflegt, entwickeln sie sich auseinander (Widersprüche).
- Relevante Infos stehen nur in einem der Datensätze oder verteilt (Vollständigkeit leidet).
- **Hohe Datenqualität** = Daten **vollständig, eindeutig, konsistent**, **unnötige Redundanz vermieden**.

### Datenbereinigung
- Ziel: fehlerhafte, unvollständige, widersprüchliche oder redundante Daten **systematisch identifizieren und korrigieren**.
- Massnahmen: **Dubletten zusammenführen**, **fehlende Werte ergänzen**, **fehlerhafte Einträge berichtigen**, **uneinheitliche Schreibweisen vereinheitlichen**, **veraltete Datensätze entfernen**.
- Oft anhand **definierter Regeln** oder **automatisierter Verfahren**, bei kritischen Daten **fachlich überprüft**.
- **Einmalige Bereinigung** verbessert den aktuellen Bestand. **Langfristig** nur, wenn die **Ursachen** behoben werden (Erfassungsprozesse, Vorgaben).

### Datenbereinigung in Excel (Reiter «Daten»)
- **Sortieren und Filtern** → fehlerhafte/unvollständige Einträge finden.
- **Duplikate entfernen**.
- **Text in Spalten** (aufteilen, Text → Zahl/Datum umwandeln).
- Daten aus verschiedenen Quellen **zusammenführen**, **Aktualisieren** und **Prüfen** importierter Daten.
- Weitere: **Suchen & Ersetzen (Ctrl+H)**, `GLÄTTEN()` (Leerzeichen), `GROSS2()` (Schreibweise), **Bedingte Formatierung → doppelte Werte**, **Datenüberprüfung** (Eingaben beschränken), **Power Query**.

### Datenbereinigung mit SQL
```sql
UPDATE Kunde SET Ort = 'Zürich' WHERE Ort = 'Zuerich';            -- Schreibweise vereinheitlichen
SELECT * FROM Kunde WHERE EMail IS NULL OR EMail = '';              -- ohne E-Mail (unvollständig)
SELECT * FROM Kunde WHERE PLZ NOT BETWEEN 1000 AND 9999;            -- ungültige PLZ
SELECT Firma, Strasse, PLZ, Ort, COUNT(*) AS Anzahl
FROM Kunde GROUP BY Firma, Strasse, PLZ, Ort HAVING COUNT(*) > 1;   -- Dubletten
SELECT k.* FROM Kunde k LEFT JOIN PLZ_Ort p
  ON k.PLZ = p.PLZ AND k.Ort = p.Ort WHERE p.PLZ IS NULL;           -- Plausibilität PLZ/Ort
```
- SQL eignet sich für **grosse Datenbestände**: Änderungen **reproduzierbar, automatisierbar**, auf viele Datensätze gleichzeitig. Voraussetzung: Regeln **klar definiert** und **vorher geprüft**.
- Tipp aus dem Unterricht: KI kann Übungsdaten mit schlechter Datenqualität (CSV) generieren.

---

## 11. Open Data

- **Open Data** = Daten, die **offen zugänglich, verwertbar, bearbeitbar** und **von jedermann für beliebige Zwecke, auch kommerziell**, geteilt werden können. Lizenziert unter einer **offenen Lizenz**.
- **Einschränkungen**: Nicht alle Daten dürfen frei verfügbar gemacht werden (**Datenschutz, Urheberrecht, Informationsschutz**). Oft Pflicht, den **Urheber zu nennen**.
- **Open Data Handbook** (opendatahandbook.org): warum, Nutzen, wie.
- **opendata.ch**: seit **2011**, für Transparenz, Partizipation, Innovation in der Schweiz.
- Geschichte: Wissenschaft in den **60/70er-Jahren**, **NASA** öffnete Satellitendaten; mit dem **World Wide Web** → Open-Data-Bewegung.
- Bewegungen:
  - **Open Government**: Regierungs- und Verwaltungsdaten – **BFS** (bfs.admin.ch), **Stadt Zürich OGD**, **opendata.swiss**.
  - **Open Science / Open Access**: Forschungsergebnisse, offener Zugang zu Literatur – Open Science UZH, Open Access Network.
  - **Open Source**: Quellcode – GitHub.
- Projekte: Dänemark Public Toilet, **Flugradar** (flightradar24), **Zugradar** (SBB), **Schiffsradar** (marinetraffic).

---

## 12. Excel-Import (TXT/CSV/JSON)

### Textkonvertierungs-Assistent (Methode aus dem Unterricht)
1. Datei muss **innerhalb von Excel** geöffnet werden: **Datei → Öffnen**, Dateityp **Alle Dateien** (oder spezifischer Typ).
2. Schritt 1: **Getrennt**. Vorschau beachten: Umlaute/Sonderzeichen falsch → Datei ist **UTF-8** → **Dateiursprung 65001: Unicode (UTF-8)** wählen (im Dropdown scrollen). **Spaltenüberschriften** → «Daten haben Überschriften» anhaken.
3. Schritt 2: **Separator / Delimiter (Trennzeichen)**: Tabstopp, Semikolon, Komma, Leerzeichen oder **beliebiges Zeichen** («Andere»). **Textqualifizierer**: **Double-Quote `"`** oder **Single-Quote `'`** (Zeichen, das Zeichenketten umgibt).
4. Schritt 3: Datenformat pro Spalte (Standard, Text, Datum), bei Bedarf **Weitere…** → Dezimal- und Tausendertrennzeichen.

### Power Query (Daten → Aus Text/CSV)
- Dateiursprung **65001 UTF-8**, Trennzeichen, Datentyperkennung → **Laden** / **Laden in…** / **Daten transformieren**.
- Power Query: **Erste Zeile als Überschriften verwenden**, Datentyp ändern (**mit Gebietsschema**), Werte ersetzen, Spalte teilen, Format → Kürzen/Säubern, Duplikate entfernen → **Schliessen & laden**.

### JSON importieren
- **Daten → Daten abrufen → Aus Datei → Aus JSON** → Power-Query-Editor → **In Tabelle konvertieren** → Spalte **erweitern** (⇄) → Datentypen prüfen → **Schliessen & laden**.

### Import-Aufträge
- **Mannschaft.txt**: Trennzeichen **Tabstopp**, UTF-8 (Höfliger, Kälin, Grösse), Überschriften.
- **Fragebogen.txt**: Trennzeichen **`|`**, Textqualifizierer **`'`** (eine Überschrift enthält selbst ein `|`), Datum im US-Format (8/31/2020 → Datum MTJ).
- **Partei.txt**: Trennzeichen **`*`**, Dezimal**punkt** (bei Bedarf Dezimaltrennzeichen «.» einstellen oder vorher in Notepad++ ersetzen).

### Typische Import-Probleme

| Problem | Erkennen | Lösung |
|---|---|---|
| Umlaute kaputt | «ZÃ¼rich» | Dateiursprung UTF-8 |
| alles in einer Spalte | «Meier;Zürich;21» in A | richtiges Trennzeichen / Text in Spalten |
| Zahlen als Text | linksbündig, grünes Dreieck, SUMME = 0 | Text in Spalten / In Zahl umwandeln |
| Datum falsch | bleibt Text, Tag/Monat vertauscht | Datenformat Datum (JMT/MTJ), Gebietsschema |
| Überschrift als Daten | Column1, Column2 … | «Erste Zeile als Überschriften» |
| Text mit Trennzeichen drin | «CHF 7,00» in zwei Spalten | Textqualifizierer `"` |

---

## 13. Diagramme in Excel erstellen

Methode aus dem Unterricht (funktioniert immer, auch wenn Daten nicht nebeneinander liegen):
1. Feld markieren, wo das Diagramm hin soll (**keine Daten markieren**).
2. **Einfügen** → Diagramm → leeres Diagramm.
3. Rechtsklick → **Daten auswählen…**
4. **Hinzufügen** (Datenreihe / Serie).
5. (später) Kategorien.
6. **Reihenname**: Zelle mit der Bezeichnung der Reihe.
7. **Reihenwerte**: Inhalt löschen, alle Datenpunkte der Reihe markieren → OK.
8. Rubriken/Kategorien sind nur nummeriert → **Horizontale Achsenbeschriftungen → Bearbeiten**.
9. Inhalt löschen, Bezeichnungen markieren → OK → OK. **Jede Serie hat die gleichen Kategorien → nur einmal definieren**.
10. **Diagrammentwurf → Diagrammelement hinzufügen**: Titel, Achsenbeschriftungen, Legende …

- **Eine Serie** (Säule): Serienbezeichnung wird automatisch **Diagrammtitel**; Legende würde dasselbe zeigen.
- **Zwei Serien**: kein automatischer Titel, Bezeichnungen in der **Legende** (beides standardmässig ausgeblendet).
- **Kreisdiagramm**: nur **eine Serie**; bei mehreren Serien je ein Kreis.

### Checkliste gutes Diagramm
- passender Typ · aussagekräftiger **Titel** (was, wo, wann) · **Achsentitel mit Einheit** · **Legende** bei mehreren Reihen · y-Achse ab **0** · sortierte Kategorien · kein 3D · Quelle · kurze **Interpretation**.

---

## 14. Fallen und Merksätze

- **Note = ordinal**, nicht kardinal.
- **Telefonnummer / PLZ = nominal**, obwohl Ziffern.
- **Temperatur °C = Intervallskala** (kein natürlicher Nullpunkt); **Preis, Länge, Gewicht = Verhältnisskala**.
- **Nominal/ordinal meist diskret, kardinal meist stetig**.
- **'1' ≠ 1**: Zeichen '1' = 49.
- **A = 65, a = 97, 0 = 48, Leerzeichen = 32, LF = 10, CR = 13, TAB = 9, DEL = 127**.
- **ASCII 7 Bit**, **ANSI/Latin-1 8 Bit**, **UTF-8 1–4 Byte**, **UTF-16 2/4 Byte (Java)**, **UTF-32 4 Byte**.
- UTF-8 erstes Byte: **0** = 1 Byte, **110** = 2, **1110** = 3, **11110** = 4; Folgebytes **10**.
- **Stack = LIFO** (push/pop/peek), **Queue = FIFO** (enqueue/dequeue), **Priority Queue = höchste Priorität zuerst**.
- **Baum = spezieller Graph**, **Heap = Baum + Priority Queue**, **Hashtabelle = Position berechnet**.
- **Datensicherheit = Daten (Integrität)**, **Datenschutz = Person (personenbezogene Daten)**.
- **Profilbildung**: Kombination harmloser Daten → Schutzbedürfnis steigt.
- **Pseudonymisiert = umkehrbar**, **anonymisiert = nicht umkehrbar**.
- **JSON**: Schlüssel in `"…"`, kein Komma am Ende, kein Datumstyp, `true/false/null` klein.
- **Linie = Zeit**, **Säule = Kategorien**, **Balken = viele Kategorien**, **Kreis = Anteile (≤ 5, 1 Serie, kein 3D)**.
- **Vollständigkeit, Eindeutigkeit, Redundanz, Widersprüchlichkeit**; Kette: Eindeutigkeit fehlt → Redundanz → Widerspruch.
- **E-Mail = semi-strukturiert**. **Word = schwach, Excel = mässig, Datenbank = stark strukturiert**.
- **Modellierung** = in ein Schema bringen, Nachteil **Informationsverlust**.
- **SVG = Vektorgrafik**, PNG/JPG/GIF = Pixelgrafik.


---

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


---

# M162 LB1 – Lösungen zu allen Aufträgen

> Lösungsvorschläge zu den Aufträgen im Repo. Die Aufgabenstellungen stehen in `Daten_Formate/Aufträge/` und `Auswertungen_Excel/Aufträge/`.

## Auftrag Steckbrief
- Steckbrief auf Mural mit demografischen Angaben (Alter, Geschlecht, Name), Interessen an Informatik und privaten Interessen.
- Erkenntnis: Ein Steckbrief ist frei geschriebener Text und damit **unstrukturiert**. Um ihn auszuwerten (z. B. wie viele mögen Gaming?), muss man ihn **strukturieren** (feste Felder, Fragebogen, JSON) → **Modellierung**.

## Auftrag Fragebogen
Gefordert: min. 2× stetig, min. 3× diskret (nominal, ordinal, kardinal), min. 1× häufbar, min. 1× nicht häufbar.

| Nr. | Frage | Antwort-Art | Typ |
|---|---|---|---|
| 1 | Wie viele Stunden gamst du pro Woche? (genaue Zahl) | Zahl | stetig, kardinal, nicht häufbar |
| 2 | Was gefällt dir an deinem Lieblingsspiel? | Freitext | stetig, nicht häufbar |
| 3 | Welche Plattform nutzt du am meisten? (PC / Konsole / Handy) | eine Auswahl | diskret, **nominal**, nicht häufbar |
| 4 | Wie gut gefällt dir das Spiel? (1 = gar nicht … 5 = sehr) | eine Auswahl | diskret, **ordinal**, nicht häufbar |
| 5 | Wie viele Spiele hast du dieses Jahr gekauft? (0, 1, 2 …) | ganze Zahl | diskret, **kardinal**, nicht häufbar |
| 6 | Welche Genres spielst du? (Shooter, Sport, RPG, Strategie …) | Mehrfachauswahl | diskret, nominal, **häufbar** |

Umsetzung (Google/Microsoft Forms): 1 und 5 «Kurzantwort» mit Zahlenprüfung, 2 «Absatz», 3 «Multiple Choice», 4 «Lineare Skala», 6 «Kästchen».

## Auftrag Suchmaschinen
- **Widerspruch**: HTML ist Text (eher unstrukturiert), trotzdem findet Google «Berufsschule» sofort.
- **Lösung der Suchmaschinen**:
  - **Crawler** besuchen laufend Webseiten und speichern sie.
  - **Index**: vorher erstellte strukturierte Liste «Wort → Seiten». Bei der Suche wird nur der Index abgefragt.
  - **HTML-Struktur**: Titel, Überschriften, Links, Meta-Tags, strukturierte Daten (schema.org).
  - **Ranking**: Verlinkung, Aktualität, Standort, Klickverhalten.
  - **Text-Mining / KI**: Synonyme, Bedeutung, Tippfehler.
  - → Die Suchmaschine macht aus unstrukturiertem Text **strukturierte Daten** (Modellierung).
- **Unterschiede Google / Bing / DuckDuckGo**: eigener Index, eigener Algorithmus, Personalisierung (Google/Bing nach Standort und Verlauf; DuckDuckGo sammelt keine persönlichen Daten), Werbung, eigene Dienste (Karten, Bewertungen). DuckDuckGo nutzt u. a. Bing-Resultate.

## Auftrag Datentypen

### Aufgabe 1
| Wert | Datentyp(en) |
|---|---|
| A | CHAR (oder String) |
| 23 | INTEGER (auch Byte, Float, String) |
| 12021.25 | DECIMAL (Festkomma) oder FLOAT |
| 0 | INTEGER oder BOOLEAN |
| Ciara | String / VARCHAR |
| 12.2341235211 | FLOAT / DOUBLE |
| true | BOOLEAN |
| oben,unten | ENUM / SET (oder String) |
| .f},ÌúþÃ¸ìîìbõ©/=¹ryïòƒÇâ‘hðÂ.š¿ã‘q | BLOB (Binärdaten) |
| {name: "Meier", vorname: "Maxwell", alter: 21} | Verbund / RECORD / Objekt |

### Aufgabe 2 – Darstellung 1 (Tabelle) vs. Darstellung 2 `{Wert = 5.4, Name = Marcel Maier}`
- Beide enthalten **dieselben Daten**: einen Verbund «Note» mit den Feldern Wert und Name.
- **Tabelle**: Feldnamen einmal im Kopf, jeder Datensatz eine Zeile → gut für **viele Datensätze** (Excel, Datenbank), kompakt.
- **Klammer-Schreibweise**: Feldname steht bei jedem Wert → **selbsterklärend für ein einzelnes Objekt**, ähnlich JSON/Programmcode, braucht mehr Platz.

### Aufgabe 3 – ASCII-Codes
| Zeichen | dez | hex |
|---|---:|---:|
| + | 43 | 2B |
| n | 110 | 6E |
| TAB | 9 | 09 |
| CR (Zeilensprung) | 13 | 0D |
| LF (neue Zeile) | 10 | 0A |
| Leerzeichen | 32 | 20 |
| 0 – 9 | 48 – 57 | 30 – 39 |
| A – Z | 65 – 90 | 41 – 5A |
| a – z | 97 – 122 | 61 – 7A |
| DEL | 127 | 7F |

### Aufgabe 4 – HTML-Seiten mit falschen Zeichen
- **Seite a (Datei-Codierung)**: Datei in Notepad++ öffnen → **Codierung → Konvertieren zu UTF-8** → speichern (passend zum Meta-Tag).
- **Seite b (Meta-Tag)**: im `<head>` den Meta-Tag an die echte Codierung der Datei anpassen, z. B. `<meta charset="UTF-8">` oder `<meta charset="ISO-8859-1">`.
- Regel: **Datei-Codierung und Meta-Tag müssen übereinstimmen**.

## Auftrag Datenstrukturen
1. **Adressliste (100e Datensätze)**: Records in einer Tabelle/Array; Hashtabelle oder Suchbaum als Index für schnelles Suchen.
2. **Viele Werte, schneller Zugriff**: Hashtabelle (Position berechnet); Array bei bekanntem Index; Suchbaum wenn sortiert.
3. **Sortieralgorithmus**: Array (Index, tauschen, z. B. Bubblesort); Heap (Heapsort); Binärbaum.
4. **Uni Zürich Modulregistrierung**: **Warteschlange (Queue, FIFO)** – Anfragen gespeichert und der Reihe nach abgearbeitet, Server nicht überlastet, wer zuerst kommt, wird zuerst bedient.

## Auftrag Open Data
Beispiel: **Parteistärke im Nationalrat** (Bundesamt für Statistik BFS).
1. **So kommt man an die Daten**: bfs.admin.ch oder opendata.swiss → «Parteistärke Nationalrat» suchen → Excel/CSV herunterladen. **Keine Registrierung, kein API-Key**. Quelle (BFS) nennen. (Andere Quellen wie Stadt Zürich bieten zusätzlich eine **API** mit JSON/CSV.)
2. **Felder**: Partei (Text, nominal), Wahljahr (1919 … 2019), Wähleranteil in % (Dezimalzahl, kardinal).
3. **Nutzen**: Entwicklung der Parteien über 100 Jahre zeigen; für Politik-/ABU-Unterricht, Medien, Vergleiche.
4. **Diagramm**: Liniendiagramm, Jahre als Kategorien, eine Reihe pro Partei; Titel «Wähleranteil der Parteien im Nationalrat 1919–2019», y-Achse «Anteil in %», Quelle BFS.

## Auftrag JSON Adressdaten
Beispiel CSV:
```
Vorname;Nachname;Geburtsdatum;PLZ;Ort;Telefon
Anna;Keller;14.03.1998;8005;Zürich;0441234567
Luca;Rossi;02.11.2001;3011;Bern;0319876543
```
Als JSON:
```json
[
  {"Vorname": "Anna", "Nachname": "Keller", "Geburtsdatum": "14.03.1998", "PLZ": 8005, "Ort": "Zürich", "Telefon": "0441234567"},
  {"Vorname": "Luca", "Nachname": "Rossi", "Geburtsdatum": "02.11.2001", "PLZ": 3011, "Ort": "Bern", "Telefon": "0319876543"}
]
```
- **Interpretation**: Ganze Datei = **Array**, jede CSV-Zeile = **Objekt**, **Spaltenüberschriften = Schlüssel** (bei jedem Datensatz wiederholt → JSON länger als CSV). Texte in Anführungszeichen, Zahlen ohne.
- **Offene Fragen**: kein **Datumstyp** (nur String, welches Format?), **Telefonnummer** als Zahl verliert führende 0 → String, **PLZ** Zahl oder Text?, keine **Pflichtfelder / Validierung** (dafür JSON Schema).

## Auftrag JSON Steckbrief
Alle JSON-Typen verwendet (Objekt, Array, String, Number, Boolean, null), 4 Datensätze (erfundene Beispieldaten):
```json
[
  {
    "name": "Jonas",
    "alter": 17,
    "lehrberuf": "Informatiker EFZ",
    "lernender": true,
    "informatik": {"lieblingssprache": "Java", "betriebssystem": "Windows", "erfahrungJahre": 3.5},
    "hobbys": ["Gamen", "Fussball", "Musik"],
    "lieblingsband": null
  },
  {
    "name": "Lena",
    "alter": 18,
    "lehrberuf": "Informatikerin EFZ",
    "lernender": true,
    "informatik": {"lieblingssprache": "Python", "betriebssystem": "macOS", "erfahrungJahre": 2},
    "hobbys": ["Zeichnen", "Serien"],
    "lieblingsband": "Coldplay"
  },
  {
    "name": "Sara",
    "alter": 17,
    "lehrberuf": "Informatikerin EFZ",
    "lernender": true,
    "informatik": {"lieblingssprache": "JavaScript", "betriebssystem": "Windows", "erfahrungJahre": 1},
    "hobbys": ["Tanzen", "Lesen", "Reisen"],
    "lieblingsband": null
  },
  {
    "name": "Herr Muster",
    "alter": 45,
    "lehrberuf": null,
    "lernender": false,
    "informatik": {"lieblingssprache": "SQL", "betriebssystem": "Linux", "erfahrungJahre": 20},
    "hobbys": ["Velo"],
    "lieblingsband": "Queen"
  }
]
```
Validieren mit jsonformatter.curiousconcept.com → «Valid JSON».

## Auftrag Import
| Datei | Trennzeichen | Einstellungen |
|---|---|---|
| **Mannschaft.txt** | **Tabstopp** | Getrennt, UTF-8 (Grösse, Höfliger, Kälin), Überschriften anhaken. Leere Felder bei Spiel01–12 gewollt (A = anwesend). |
| **Fragebogen.txt** | **`|`** | UTF-8, Überschriften, Andere: `|`, **Textqualifizierer `'`** (eine Überschrift enthält selbst `|`: «1=sehr schlecht| 5=sehr gut»). Datum US-Format 8/31/2020 → Spalte als **Datum MTJ**. Google-Forms-Export. |
| **Partei.txt** | **`*`** | Andere: `*`. Zahlen mit **Dezimalpunkt** (28.84972357) → Schritt 3 «Weitere…» Dezimaltrennzeichen «.», oder vorher in Notepad++ `*` durch `;` ersetzen. Erste Zeile = Wahljahre 1919–2019, jede weitere Zeile = Partei mit Wähleranteil in %. |

## Auftrag Diagramme I (Parteizugehörigkeit)
- **Liniendiagramm** Stärkeverlauf **SP** über die Zeit: Kategorien = Jahre, eine Reihe = SP.
- **Säulendiagramm** alle Parteien im **Jahr 2019**: Kategorien = Parteien, eine Reihe = 2019.
- **Säulendiagramm SP und SVP in 1919 und 2019**: gruppiert, Kategorien = Jahre (1919, 2019), Reihen = SP und SVP (oder umgekehrt).

## Auftrag Diagramme II (Corona 13.08.2021)
- Bestätigte Fälle pro Kanton → **Balkendiagramm** (26 Kantone, sortiert).
- Männer vs. Frauen pro Altersklasse → **gruppiertes Säulen-/Balkendiagramm mit 2 Serien**.
- Fallzahlen pro Tag → **Liniendiagramm** mit einer Serie.
- Achsen korrekt beschriftet, aussagekräftige Titel, Legende wo nötig, kurze Interpretation und Schlussfolgerung.

## Auftrag Modulnoten
- TXT importieren (direkt oder vorher in CSV umwandeln).
- **Minuspunkte** pro Modul: `=WENN(Note<4; 4-Note; 0)`.
- **Ungenügende Noten**: `=ZÄHLENWENN(Noten; "<4")`.
- **Schnitt**: `=MITTELWERT(Noten)`.
- **Wiederholen?** `=WENN(ODER(Ungenügende>1; Minuspunkte>1; Schnitt<4); "Wiederholen"; "Bestanden")`.

## Auftrag Konsumentenpreise
- BFS-Daten zum Landesindex der Konsumentenpreise herunterladen und verstehen.
- Diagramm 1: Entwicklung der Schweiz über die Monate → **Liniendiagramm**.
- Diagramm 2: letzter Stand Schweiz vs. andere Länder → **Säulen-/Balkendiagramm**.
- Kurzer eigener Text zur Erklärung der Daten.


---

# M162 LB1 – Praxisteil Excel: Vorgehen Schritt für Schritt

> Gilt für die Praxisaufgabe: CSV importieren → bereinigen → pro Kategorie auswerten (Menge, Umsatz brutto, Rabatt, Umsatz netto) → 3 Diagramme → Datenqualität dokumentieren.
> Excel auf Deutsch (Schweiz): Dezimal**punkt**, Formel-Trennzeichen **Semikolon `;`**.

## Bewertung (40 Punkte) und was dafür nötig ist

| Bereich | Punkte | Was du machen musst |
|---|---:|---|
| 1. Datenimport | 4 | vollständig, richtige Spalten, richtiges Trennzeichen, Umlaute korrekt (UTF-8) |
| 2. Datenqualität | 12 | Auffälligkeiten erkennen und fachgerecht bearbeiten; bereinigte Daten nachvollziehbar |
| 3. Berechnung und Auswertung | 12 | korrekte Formeln, Auswertung pro Kategorie, **nur geeignete Datensätze** |
| 4. Diagramme | 8 | mind. **3 verschiedene** passende Diagrammarten, aus der Kategorieauswertung, beschriftet |
| 5. Dokumentation | 4 | Arbeitsschritte und Entscheidungen kurz und nachvollziehbar |

**Blätter:** Rohdaten · Bereinigt · Auswertung · Diagramme · Datenqualität

## 0. Arbeitsmappe anlegen
1. Leere Arbeitsmappe → 5 Blätter: **Rohdaten, Bereinigt, Auswertung, Diagramme, Datenqualität** (Doppelklick auf Reiter = umbenennen).
2. Sofort als **.xlsx** speichern, regelmässig **Ctrl+S**.

## 1. Rohdaten importieren
1. Blatt Rohdaten, A1 → **Daten → Aus Text/CSV** → Datei wählen.
2. **Dateiursprung: 65001 Unicode (UTF-8)** (Umlaute prüfen), **Trennzeichen** wählen (Komma / Semikolon / Tab), **Datentyperkennung: Datentypen nicht erkennen** (Rohdaten bleiben unverändert).
3. **Laden in… → Tabelle → Vorhandenes Arbeitsblatt `=Rohdaten!$A$1`**.
4. Falls oben «Column1, Column2 …» steht: Abfrage doppelklicken → **Start → Erste Zeile als Überschriften verwenden** → Schritt «Geänderter Typ» löschen (X) → **Schliessen & laden**.
5. Falls die Daten in einem neuen Blatt landen: leeres Rohdaten-Blatt löschen, neues Blatt in «Rohdaten» umbenennen.
6. **Kontrolle**: Anzahl Zeilen notieren, Text mit Komma (z. B. «CHF 7,00») steht in **einer** Zelle (Textqualifizierer `"`).

Alternative ohne Power Query: Datei → Öffnen → Alle Dateien → Textkonvertierungs-Assistent (Getrennt, UTF-8, Überschriften, Trennzeichen, Textqualifizierer `"`).

## 2. Bereinigen (Blatt Bereinigt)
1. Rohdaten kopieren: Zelle in Tabelle → **Ctrl+A zweimal** → Ctrl+C → Bereinigt A1 → **Einfügen als Werte (123)**.
2. Zeile 1 → **Daten → Filtern**.
3. **Duplikate**: **Daten → Duplikate entfernen** (alle Spalten, «Daten haben Überschriften») → Meldung notieren (z. B. «5 entfernt, 120 bleiben»).
4. **Kategorien normalisieren**: Filter der Kategorie-Spalte öffnen → alle Schreibweisen ansehen → **Ctrl+H** (Suchen & Ersetzen) oder von Hand. Achtung bei Leerzeichen vor/nach dem Text («␣CATERING␣»). Alternativ Hilfsspalte `=GLÄTTEN(GROSS2(C2))`.
5. **Preise als Text** («CHF 7,00»): «CHF » entfernen, Komma → Punkt (Ctrl+H) oder bei wenigen Zellen **von Hand überschreiben**.
   - Achtung: Bei «Alle ersetzen» nicht die **Überschrift** mit ersetzen («Preis CHF» → «Preis»). Nur die Datenzellen markieren.
6. **Text → Zahl**: Spalte markieren → **Daten → Text in Spalten → Fertig stellen** (Preis, Menge, Rabatt). Danach rechtsbündig, keine grünen Dreiecke / Warnsymbole. Format: Zahl, 2 Dezimalstellen.
7. **Ausreisser**: Filter → Zahlenfilter → **Grösser als** (z. B. 1000) → mit anderen Verkäufen desselben Produkts vergleichen → z. B. 3800.00 statt 38.00 = **Faktor 100 (Kommafehler)** → korrigieren.
8. **Fehlender Preis**: Filter **(Leere)** → Preis vom **gleichen Produkt** übernehmen (Probe mit Rabatt, falls der Rabatt fix in % ist).
9. **Fehlende Menge**: Filter **(Leere)** → wenn herleitbar (z. B. Rabatt = 10 % von Preis × Menge → Menge = Rabatt ÷ (Preis × 0.1)), eintragen; sonst **nicht raten** → später «Auswerten = Nein».
10. **Datum vereinheitlichen**: abweichende Formate (TT.MM.JJJJ vs. JJJJ-MM-TT) → **Text in Spalten → Datum JMT** oder von Hand neu eintippen (wird zu echtem Datum, rechtsbündig) → Format TT.MM.JJJJ.
11. **Unplausible Datensätze** (z. B. andere ID-Serie, Produktnamen «Leistung 01–20», Preise passen nicht zur Kategorie) → als Test-/Platzhalterdaten markieren und begründet ausschliessen (oder begründet behalten).
12. Weitere Prüfungen: negative Mengen, Mengen = 0, Rabatt > Umsatz, unmögliche Daten (Zukunft), leere Zeilen.

## 3. Berechnungsspalten (Blatt Bereinigt)
Reihenfolge wichtig (Doppelklick-Ausfüllen braucht Daten links daneben):
1. Überschriften: **I1** `Umsatz brutto CHF`, **J1** `Umsatz netto CHF`, **K1** `Auswerten`, **L1** `Bemerkung`.
2. **I2**: `=WENN(K2="Ja";E2*F2;0)` → Doppelklick auf das Ausfüllkästchen.
3. **J2**: `=WENN(K2="Ja";I2-G2;0)` → Doppelklick.
4. **K2**: `Ja` → Doppelklick.
5. «Nein» setzen bei ausgeschlossenen Zeilen (fehlende Menge nicht herleitbar, Testdaten, negative Menge …) + Begründung in Spalte L.
6. Geänderte Zeilen **gelb**, ausgeschlossene **rot** einfärben.

(Spaltenbuchstaben anpassen: E = Preis, F = Menge, G = Rabatt CHF. Ist der Rabatt in **%**: Rabatt CHF = `=I2*G2`, Netto = `=I2-Rabatt CHF`.)

## 4. Auswertung (Blatt Auswertung)
| | A | B | C | D | E | F |
|---|---|---|---|---|---|---|
| 3 | Kategorie | Menge total | Umsatz brutto CHF | Rabatt CHF | Umsatz netto CHF | Anzahl Transaktionen |
| 4 | Kategorie 1 | Formel | Formel | Formel | Formel | Formel |

```
B4:  =SUMMEWENNS(Bereinigt!F:F;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")
C4:  =SUMMEWENNS(Bereinigt!I:I;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")
D4:  =SUMMEWENNS(Bereinigt!G:G;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")
E4:  =SUMMEWENNS(Bereinigt!J:J;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")
F4:  =ZÄHLENWENNS(Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")
Total:     =SUMME(B4:B6)
Kontrolle: =WENN(RUNDEN(C7-D7-E7;2)=0;"OK";"Fehler")
```
- Kategorienamen in A **exakt gleich** schreiben wie in Bereinigt.
- Alternative: **Pivot-Tabelle** (Einfügen → PivotTable; Zeilen = Kategorie; Werte = Summe Menge, Summe Brutto …; Filter Auswerten = Ja).
- Zusatz: Rabatt-Anteil `=D4/C4` in %.

## 5. Diagramme (Blatt Diagramme)
Methode: leeres Diagramm → Rechtsklick **Daten auswählen** → **Hinzufügen** (Reihenname + Reihenwerte) → **Horizontale Achsenbeschriftungen Bearbeiten** (Kategorien).
1. **Säulendiagramm Umsatz nach Kategorie**: Reihe `=Auswertung!E3` / `=Auswertung!E4:E6`, Kategorien `=Auswertung!A4:A6`. Titel, Achsentitel «Umsatz in CHF», Datenbeschriftungen.
2. **Kreisdiagramm Menge nach Kategorie** (oder Balken): `=Auswertung!B4:B6`, Datenbeschriftung in **%**, Legende.
3. **Rabatt**: **gestapelte Säulen** mit 2 Reihen Netto (E) + Rabatt (D) → ganze Säule = Brutto, oberer Teil = Rabatt. Alternativ: Säulen nur Rabatt CHF, oder Rabatt-Anteil in %.
- Checkliste: 3 verschiedene Arten, aus Auswertung, Titel, Achsentitel mit Einheit, Legende bei mehreren Reihen, keine 3D-Effekte.

## 6. Datenqualität dokumentieren (Blatt Datenqualität)
Tabelle: **Nr. · Problem · Betroffene Datensätze · Qualitätsmerkmal · Massnahme / Entscheidung**

Vorlage (Beispiel Übung A10 Serie A):

| Problem | Datensätze | Merkmal | Massnahme |
|---|---|---|---|
| Import | alle 125 | — | Aus Text/CSV, UTF-8, Komma, Textqualifizierer " |
| Doppelte Datensätze | N001–N005 | Eindeutigkeit / Redundanz | Duplikate entfernen, 125 → 120 |
| « CATERING » uneinheitlich | N006, N012, N018, N024 | Einheitlichkeit | → «Catering» |
| Zwei Datumsformate | N007, N013, N019, N025 | Einheitlichkeit | in Datum TT.MM.JJJJ umgewandelt |
| Preis als Text «CHF 7,00» | N008, N014, N020 | Korrektheit (Datentyp) | «CHF» entfernt, Komma → Punkt, Zahl |
| Preis 100× zu hoch | N009, N015, N021 | Plausibilität | auf Normalpreis korrigiert (38.00 / 14.50 / 24.00) |
| Preis fehlt | N010, N016, N022 | Vollständigkeit | vom gleichen Produkt übernommen, passt zu Rabatt 10 % |
| Menge fehlt, Rabatt vorhanden | N023 | Vollständigkeit | Menge 3 aus Rabatt (4.95 ÷ (16.50 × 0.1)) |
| Menge fehlt, kein Rabatt | N011, N017 | Vollständigkeit | nicht herleitbar → nicht ausgewertet |
| «Süsses & Take-away» unplausibel | T001–T020 | Plausibilität | andere ID-Serie, «Leistung 01–20», Menge immer 1, Preise 74–258 → Testdaten, nicht ausgewertet |

Darunter: «Brutto = Preis × Menge; Netto = Brutto − Rabatt. Auswertung mit SUMMEWENNS nur für Auswerten = Ja. Gelb = angepasst, rot = ausgeschlossen.»

### Kontrollwerte Übung A10 Serie A
| Kategorie | Menge | Brutto CHF | Rabatt CHF | Netto CHF | Anzahl |
|---|---:|---:|---:|---:|---:|
| Bäckerei & Café | 61 | 265.80 | 8.34 | 257.46 | 34 |
| Mittagessen | 53 | 653.50 | 10.15 | 643.35 | 31 |
| Catering | 55 | 1'274.50 | 31.05 | 1'243.45 | 33 |
| **Total** | **169** | **2'193.80** | **49.54** | **2'144.26** | **98** |

## Häufige Fehler
| Symptom | Ursache |
|---|---|
| Kategorie zeigt 0 | Name anders geschrieben, oder Zahlen noch Text |
| Formel zeigt #NAME? | Komma statt Semikolon, englische Funktionsnamen |
| Summe viel zu hoch | Ausreisser (Faktor 100) nicht korrigiert, Duplikate nicht entfernt |
| Ctrl+H findet «CHF » nicht | Sonderzeichen-Leerzeichen → nur «CHF» suchen oder von Hand ändern |
| Ctrl+H ersetzt nur 1 | «Ersetzen» statt «Alle ersetzen», Filter aktiv, oder nur Überschrift getroffen |
| Datum springt beim Ändern zurück | ist jetzt echtes Datum (rechtsbündig) → richtig |
| grünes Dreieck / Warnsymbol | Zahl als Text → Text in Spalten |
| Doppelklick-Ausfüllen geht nicht | links daneben keine Daten → zuerst Nachbarspalte füllen |

## Excel-Funktionen Deutsch ↔ Englisch
| Deutsch | Englisch | Zweck |
|---|---|---|
| SUMME | SUM | Summe |
| SUMMEWENN / SUMMEWENNS | SUMIF / SUMIFS | Summe mit Bedingung(en) |
| ZÄHLENWENN / ZÄHLENWENNS | COUNTIF / COUNTIFS | zählen mit Bedingung |
| ANZAHL / ANZAHL2 | COUNT / COUNTA | Zahlen / nicht leere Zellen zählen |
| ANZAHLLEEREZELLEN | COUNTBLANK | leere Zellen zählen |
| MITTELWERT | AVERAGE | Durchschnitt |
| WENN | IF | Bedingung |
| UND / ODER | AND / OR | Logik |
| RUNDEN | ROUND | runden |
| GLÄTTEN | TRIM | Leerzeichen entfernen |
| GROSS / KLEIN / GROSS2 | UPPER / LOWER / PROPER | Schreibweise |
| WECHSELN | SUBSTITUTE | Text ersetzen |
| WERT | VALUE | Text → Zahl |
| DATWERT | DATEVALUE | Text → Datum |
| SVERWEIS / XVERWEIS | VLOOKUP / XLOOKUP | nachschlagen |
| LINKS / RECHTS / TEIL | LEFT / RIGHT / MID | Textteile |
| ISTLEER | ISBLANK | leer? |
| WENNFEHLER | IFERROR | Fehler abfangen |
