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

## 15. Ergänzungen und Stichwort-Lexikon (A–Z)

> Zusätzliche Fakten und **Synonyme**, damit Ctrl+F auch dann trifft, wenn die Prüfung ein anderes Wort benutzt.

### Ergänzungen nach Thema

**Strukturierte / unstrukturierte Daten**
- **Wissenstreppe** (Tag 1): **Zeichen → Daten → Information → Wissen** (→ Handeln → Kompetenz). Zeichen + Syntax = Daten; Daten + Bedeutung/Kontext = Information; vernetzte Information = Wissen.
- **Strukturierte Daten haben Metadaten** (z. B. Spaltennamen, Datentypen, Schema). Unstrukturierten Daten fehlen sie meistens.
- Strukturierte Daten kann man mit **SQL** abfragen und mit Excel direkt auswerten (Diagramme, Summen).
- **Byte**: **1 Byte = 8 Bit**, damit sind **2⁸ = 256** Werte darstellbar; 7 Bit = 128 Werte.

**Merkmals- und Skalentypen – welche Kennzahl ist sinnvoll?**
| Skala | sinnvolle Kennzahlen / Operationen |
|---|---|
| nominal | Häufigkeit, **Modus** (häufigster Wert); nur = / ≠ |
| ordinal | zusätzlich **Median**, Rang, sortieren (< >) |
| kardinal | zusätzlich **Mittelwert** (Durchschnitt), Differenzen (+ −); Verhältnisskala auch «doppelt so viel» |

- **Mittelwert** ist nur bei **kardinalskalierten** Daten sinnvoll (nicht bei Noten im strengen Sinn, nicht bei Farben).
- Ein Merkmal kann gleichzeitig **nominal und häufbar** sein (z. B. Hobbys, Social-Media-Plattformen).

**Datentypen**
- Ganzzahl-Grössen: **BYTE = 8 Bit**, **SHORT / SMALLINT = 16 Bit**, **INT / INTEGER = 32 Bit** (ca. ±2.1 Milliarden), **LONG / BIGINT = 64 Bit**.
- **FLOAT** (single precision, 32 Bit) vs. **DOUBLE** (double precision, 64 Bit): DOUBLE hat die **doppelte Genauigkeit** (mehr Nachkommastellen).
- **DATE** = nur Datum · **TIME** = nur Uhrzeit · **DATETIME = Datum und Uhrzeit** · **TIMESTAMP** = Zeitpunkt (Datum und Uhrzeit, oft als Zahl seit einem Startzeitpunkt).
- **NULL ist nicht dasselbe wie 0** und nicht dasselbe wie ein leerer Text "": NULL heisst «kein Wert / unbekannt».
- Zahl als **Text** gespeichert → Excel kann nicht rechnen und kein Diagramm erstellen.

**Datenstrukturen**
- **Zweidimensionales / mehrdimensionales Array** = **Array von Arrays** (jedes Feld enthält wieder ein Array), z. B. eine Tabelle/Matrix.
- **Baum**: hat **keine Zyklen** (Kreise); jeder Knoten ausser der Wurzel hat genau einen Elternknoten. **Graph**: darf Zyklen haben.
- **Hashtabelle steht in Konkurrenz zu Baumstrukturen**: Hash = schneller direkter Zugriff, aber ungeordnet; Baum = geordnet, aber mehr Verwaltungsaufwand.
- Einfügen/Löschen in der Mitte: bei der **verketteten Liste einfach** (nur Verweise ändern), beim **Array aufwendig** (Elemente verschieben).
- **top / peek** lesen nur (kein Löschen); **pop** liest und entfernt.

**Zeichencodierung**
- **ASCII** wird mit **7 Bit** codiert, aber meist in **1 Byte** gespeichert (erstes Bit = 0).
- **UTF-16** ist **nicht** immer 2 Byte: seltene Zeichen (z. B. Emojis) brauchen **4 Byte**.
- **Unicode-Codepunkt**-Schreibweise: **U+0041** = «A», **U+00E4** = «ä», **U+20AC** = «€».
- **BOM** (Byte Order Mark): optionale Kennung am Dateianfang (bei UTF-8: EF BB BF), damit Programme die Codierung erkennen.

**Datensicherheit / Datenschutz**
- **Verhaltensprofil**, **Persönlichkeitsprofil**, **Leistungsprofil** = Formen der **Profilbildung**.
- Datenschutz (Schweiz, revDSG seit 2023) schützt **natürliche Personen**; Daten **juristischer Personen** (Firmen) sind nicht der Kern des Datenschutzes, aber oft **Geschäftsgeheimnisse** → Datensicherheit / Geheimhaltung (Vertraulichkeit).
- **Verschlüsselung** ist eine Massnahme der Datensicherheit (Vertraulichkeit). Datenschutz verlangt **nicht**, dass alle Daten verschlüsselt werden, sondern angemessene Massnahmen.
- **Zweckbindung**: Personendaten nur für den vorgesehenen Zweck verwenden.
- Daten, die **keiner Person zugeordnet** werden können (anonym), fallen nicht unter den Datenschutz.
- **Pseudonymisierte** Daten bleiben **personenbezogen** (Zuordnung möglich); die Zuordnungstabelle muss **separat** aufbewahrt werden.
- Schutzziele (CIA): **Vertraulichkeit** (Confidentiality, geheim), **Integrität** (Integrity, unverändert/korrekt), **Verfügbarkeit** (Availability).

**JSON**
- Zwischen Schlüssel und Wert steht ein **Doppelpunkt** `:`; Paare und Array-Elemente werden mit **Komma** getrennt.
- **Geschweifte Klammern** `{ }` = Objekt, **eckige Klammern** `[ ]` = Array.
- **Leeres Objekt** `{}` und **leeres Array** `[]` sind gültig.
- **Doppelte Schlüssel** im selben Objekt sind zu vermeiden (nicht eindeutig, Parser nehmen meist den letzten Wert).
- Schlüssel sind Strings und dürfen **Leerzeichen im Schlüssel** enthalten (`"Vor Name": "Anna"`), solange sie in doppelten Anführungszeichen stehen.
- In einem **Array dürfen verschiedene Datentypen** gemischt werden: `[1, "zwei", true, null, {"a": 1}]` ist gültig.
- `null` (kein Wert) ist **nicht** dasselbe wie der String `"null"`; `1.5` ist eine Number, `"1.5"` ein String.
- JSON stammt von **JavaScript**, ist aber **sprachunabhängig** – **nicht an Java gebunden** und kein Microsoft-Format.
- **JSON ↔ XML**: JSON lässt sich einfach (oft automatisiert) **in XML umwandeln, ohne Daten zu verlieren** (beide hierarchisch). JSON ist kompakter (keine schliessenden Tags).
- JSON ist ein **textbasiertes**, menschenlesbares Format (kein Binärformat). Syntaktisch gültiges JSON ist nicht automatisch inhaltlich korrekt (dafür **JSON Schema**).

**Diagramme**
- Die **Legende erklärt**, welche **Farbe/Form zu welcher Datenreihe** gehört; bei **einer** Serie meist nicht nötig, bei **mehreren** Serien nötig.
- **Kreisdiagramm** kann **keine negativen Werte** darstellen (Anteile am Ganzen); mehrere Serien → **mehrere Kreisdiagramme**.
- **Balkendiagramm** bei **langen Beschriftungen** (Kategorienamen) und vielen Kategorien.
- **Kuchendiagramm** = Kreisdiagramm. **Säulendiagramm** = vertikal, **Balkendiagramm** = horizontal.
- **Streudiagramm** = XY-Diagramm = Punktdiagramm (Zusammenhang / Korrelation zweier Zahlenwerte).

### Stichwort-Lexikon (Synonyme → Bedeutung)

| Stichwort / Synonym | Bedeutung, siehe |
|---|---|
| Aggregieren | zusammenfassen (Summe, Anzahl) |
| Anonymisierung | Personenbezug endgültig entfernt (§7) |
| Array, Feld, Liste | Werte gleichen Typs mit Index (§5) |
| Assoziatives Array, Dictionary, Map | Zugriff über Schlüssel (§5) |
| Balkendiagramm | horizontal, viele Kategorien (§9) |
| BLOB | Binary Large Object, Bild/Audio/Video (§4) |
| Boolean, logischer Wert, Wahrheitswert | TRUE/FALSE (§4) |
| Character, CHAR, Zeichen | einzelnes Zeichen (§4) |
| CLOB | Character Large Object, langer Text (§4) |
| Codepage, Zeichensatztabelle | länderspezifische 8-Bit-Belegung (§6) |
| CSV | Comma-Separated Values, Text mit Trennzeichen (§2, §12) |
| Delimiter, Separator, Trennzeichen | trennt Spalten beim Import (§12) |
| Dequeue / Enqueue | aus Queue nehmen / in Queue stellen (§5) |
| Diskret | abzählbar (§3) |
| Dublette, Duplikat | doppelter Datensatz → Redundanz (§10) |
| FIFO | First In, First Out → Queue (§5) |
| Festkommazahl, Dezimalzahl, DECIMAL, NUMERIC, CURRENCY | exakt, Geld (§4) |
| Gleitkommazahl, FLOAT, DOUBLE, REAL | Mantisse + Exponent (§4) |
| Halde, Haufen | Heap (§5) |
| Häufbar / Mehrfachnennung | mehrere Antworten möglich (§3) |
| Hashtabelle, Streuwerttabelle | Position berechnet (§5) |
| Integrität | Daten vollständig, korrekt, unverändert (§7) |
| Kardinalskala, metrische Skala | Rangordnung + Abstände (§3) |
| Kellerspeicher, Stapelspeicher, Stack | LIFO (§5) |
| Knoten, Kante | Bausteine eines Graphen/Baums (§5) |
| Konkatenation | Zeichenketten zusammensetzen (§4) |
| Kreisdiagramm, Kuchendiagramm, Tortendiagramm | Anteile (§9) |
| LIFO | Last In, First Out → Stack (§5) |
| Merkmal, Variable, Attribut | Eigenschaft, die erhoben wird (§3) |
| Ausprägung | möglicher Wert eines Merkmals (§3) |
| Metadaten | Daten über Daten (§1) |
| Modellierung | in ein Schema bringen (§1) |
| Nominalskala | keine Rangordnung (§3) |
| Ordinalskala, Rangskala | Rangordnung (§3) |
| Pointer, Zeiger, Referenz | Speicheradresse (§4) |
| Priority Queue, Vorrangwarteschlange, Prioritätswarteschlange | höchste Priorität zuerst (§5) |
| Pseudonymisierung | Kennzeichen statt Name, umkehrbar (§7) |
| Record, Datensatz, Tupel, Verbund, STRUCT | zusammengehörige Werte (§4, §5) |
| Redundanz | Info mehrfach gespeichert (§10) |
| Säulendiagramm | vertikal, Kategorien (§9) |
| Semi-strukturiert | teilweise strukturiert, z. B. E-Mail (§1) |
| Stetig, kontinuierlich | nicht abzählbar (§3) |
| String, Zeichenkette, VARCHAR, TEXT | Text (§4) |
| Textqualifizierer | " oder ' um Texte beim Import (§12) |
| Tupel | Datensatz, Tabellenzeile (§5) |
| Warteschlange, Queue | FIFO (§5) |
| XY-Diagramm, Punktdiagramm, Streudiagramm | zwei Zahlenwerte (§9) |
