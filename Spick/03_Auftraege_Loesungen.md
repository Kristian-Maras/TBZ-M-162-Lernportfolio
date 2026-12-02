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
