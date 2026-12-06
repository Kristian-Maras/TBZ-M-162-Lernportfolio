# M162 LB1 – KURZSPICK (zuerst hier schauen)

> Die wichtigsten Antworten auf einen Blick. Details: `01_Theorie_Spick.md` · alles in einer Datei: `ALLES_THEORIE.md` (Ctrl+F).

## 1 · Strukturierte / unstrukturierte Daten
| | schwach (unstrukturiert) | mässig | stark |
|---|---|---|---|
| Beispiel | Fliesstext, Audio, Bild, Video | Tabelle, Liste | Datenbank, Adressen, Lager |
| Tool | **Word**, Suchmaschine | **Excel** | **Datenbank** (Access/Workbench) |
| analog | gedruckte Unterlagen | Karteikasten | Archiv |
| Suchen | schlecht | gut nach sortiertem Kriterium | nach vielen Kriterien |
| Einfügen | **einfach**, überall | nach Position | **aufwendig** |

- **Strukturiert** = festes Schema/Datenmodell, maschinell auswertbar. **Unstrukturiert** = kein Datenmodell, meist keine Metadaten.
- **Semi-strukturiert** = E-Mail (Kopf strukturiert, Inhalt frei), HTML.
- **Metadaten** = Daten über Daten (Autor, Datum). **Modellierung** = in Schema bringen → **Informationsverlust** möglich.
- Strukturieren mit: **Text-Mining**, **maschinelles Lernen**, **linguistische Verfahren** (brauchen menschliche Intervention).
- CSV/JSON/XML = Text **mit strenger Syntax → strukturiert**. Bild/Ton/Video: Information unstrukturiert, Speicherung strukturiert (Pixel/Samples). **SVG = Vektor**, PNG/JPG/GIF = Pixel.
- «JSON ist grundsätzlich vollständig strukturiert, **unabhängig** vom Inhalt» → **falsch**.
- Wissenstreppe: Zeichen → Daten → Information → Wissen.

## 2 · Merkmals- und Skalentypen
| Skala | Regel | Beispiele | Kennzahl |
|---|---|---|---|
| **Nominal** | keine Rangordnung | Geschlecht, Lieblingsmodul, Farbe, **PLZ, Telefonnummer**, Kategorie | Häufigkeit/Modus |
| **Ordinal** | Rangordnung, **Abstände nicht interpretierbar** | **Note**, Sterne 1–5, S/M/L, zufrieden/unzufrieden, Altersklassen, Rang | + Median |
| **Kardinal (metrisch)** | Rangordnung **+ gleiche Abstände** | Liter, CHF, cm, kg, Minuten, Anzahl | + Mittelwert |
| ↳ Intervall | **kein** natürlicher Nullpunkt | **Temperatur °C** | kein «doppelt so» |
| ↳ Verhältnis | natürlicher Nullpunkt | Preis, Länge, Gewicht, Dauer | «doppelt so» ok |

- **Note = ordinal** (Aufwand 4→5 ≠ 5→6).
- **Diskret** = abzählbar (Anzahl, Note, Auswahlliste). **Stetig** = nicht abzählbar (Grösse, Gewicht, Zeit, **Freitext**).
- Nominal/ordinal **meist diskret**, kardinal **meist stetig**.
- **Häufbar** = mehrere Antworten (Mehrfachauswahl, Hobbys). **Nicht häufbar** = eine Antwort (Alter, Geschlecht).
- Nominal = qualitativ · ordinal = qualitativ · kardinal = quantitativ.

## 3 · Datentypen
| Typ | Namen | Merke |
|---|---|---|
| Ganze Zahl | INT (32 Bit), SHORT (16), BIGINT/LONG (64), BYTE (8) | −2³¹ … 2³¹−1 |
| Natürliche Zahl | UNSIGNED, WORD | nur ≥ 0 |
| Festkomma | **DECIMAL, NUMERIC, CURRENCY** | exakt → **Geld** |
| Gleitkomma | **FLOAT, DOUBLE**, REAL | Exponent, **Rundungsfehler**; DOUBLE genauer |
| Aufzählung | ENUM, SET | feste Werte (ROT, BLAU) |
| Boolean | BOOL, BOOLEAN | TRUE/FALSE, AND/OR/NOT/XOR |
| Zeichen | CHAR | ein Zeichen, → INTEGER konvertierbar |
| Zeiger / NULL | POINTER / NULL, NIL, None | Adresse / kein Wert (≠ 0) |
| Zeichenkette | **CHAR(n) fest**, **VARCHAR/String/TEXT/CLOB variabel** | Konkatenation = zusammensetzen |
| Datum/Zeit | DATE, TIME, DATETIME, TIMESTAMP | Format dd.MM.yyyy |
| Binär | **BLOB** | Bild, Audio, Video |
| Verbund | RECORD, STRUCT, CLASS | verschiedene Typen gemischt |

- Java: einfache Typen im **Stack**, Objekte im **Heap** + Pointer im Stack (Pointer in Java versteckt).
- Zahl als **Text** → kein Rechnen, kein Diagramm.

## 4 · Datenstrukturen
| Struktur | Prinzip | Operationen | Analogie / Einsatz |
|---|---|---|---|
| Record/Tupel | feste Anzahl Werte | — | **Tabellenzeile** |
| Array | gleicher Typ, **Index** | — | Ziehnummern; 2D = Array von Arrays |
| Assoz. Array | **Schlüssel** | — | Dictionary |
| Verkettete Liste | Verweis aufs **nächste** | einfügen einfach | **Zug**, Blockchain, Playlist |
| **Stack** | **LIFO** | **push, pop, peek/top** | **Bus**, Undo, Zurück-Button |
| **Queue** | **FIFO** | **enqueue, dequeue** | **Club-Schlange**, Drucker, Uni-Anmeldung |
| Priority Queue | höchste **Priorität** zuerst | insert | **VIP-Liste**, Notaufnahme; mit Heap |
| Graph | Knoten + Kanten, mehrere Verbindungen | — | **GPS** |
| Baum | spez. Graph: **1 eingehende**, mehrere ausgehende, keine Zyklen | — | Ordner, B-Baum (DB) |
| Binärbaum | max. **2** Kinder | — | balanciert |
| Heap | **Baum + Priority Queue** | insert, remove, **extractMin**, merge | — |
| Hashtabelle | Position **berechnet** | — | schnell, **ungeordnet** (Baum = geordnet) |

## 5 · Zeichencodierung
- **ASCII 7 Bit = 128** Zeichen, keine Umlaute. **ANSI / Latin-1 (ISO 8859-1) 8 Bit = 256**, Codepages, Umlaute.
- **Unicode**: alle Sprachen (auch Runen), Ende 80er, 2001 → 32 Bit. **UTF-8 = 1–4 Byte** (Web, ASCII-kompatibel), **UTF-16 = 2/4 Byte (Java)**, **UTF-32 = immer 4 Byte**.
- UTF-8 = **UCS Transformation Format 8-Bit**. Empfehlung, keine Pflicht (2020: 95 % der Websites).
- Erstes Byte: **0**=1 Byte · **110**=2 · **1110**=3 · **11110**=4 · Folgebytes **10**.
- ß/ä/ü = 2 Byte (ä C3 A4, ü C3 BC, ß C3 9F) · € und ➞ = 3 Byte · 😄 = 4 Byte.

| Zeichen | dez | hex | | Zeichen | dez | hex |
|---|---|---|---|---|---|---|
| TAB | 9 | 09 | | 0–9 | 48–57 | 30–39 |
| LF | 10 | 0A | | A–Z | 65–90 | 41–5A |
| CR | 13 | 0D | | a–z | 97–122 | 61–7A |
| Leerzeichen | 32 | 20 | | + | 43 | 2B |
| DEL | 127 | 7F | | n | 110 | 6E |

- Zeichen **'1' = 49** (nicht 1). Text «65» = zwei Bytes **54 53**. **a = A + 32**.
- «Ã¤» statt «ä» = **UTF-8 als Latin-1 gelesen** → Excel: Dateiursprung **65001 UTF-8**; HTML: Datei-Codierung = `<meta charset>`.

## 6 · Datensicherheit vs. Datenschutz
| | Datensicherheit | Datenschutz |
|---|---|---|
| schützt | **Daten** | **Person** |
| Ziel | **Integrität**: nicht unbefugt verändert, vollständig, korrekt | Rechte an **personenbezogenen** Daten |
| Massnahmen | Zugriffsrechte, **Backups**, Protokollierung, Verschlüsselung, temp. Daten löschen (Zwischenablage, Logfiles) | **Datenminimierung**, **Pseudonymisierung**, **Anonymisierung**, Zweckbindung |

- Personenbezogen = **bestimmte oder bestimmbare natürliche Person**: Name, Adresse, Geburtsdatum, **E-Mail, IP-Adresse, Kundennummer, Standort**; schon eine **Kombination** (PLZ + Geburtsdatum + Geschlecht) reicht.
- **Profilbildung**: Zusammenführen harmloser Daten → **Persönlichkeits-, Verhaltens-, Leistungsprofil** (Gewohnheiten, Interessen, Finanzen) → **Schutzbedürfnis steigt**.
- **Pseudonymisiert** = Kennzeichen statt Name, mit Zuordnungstabelle **umkehrbar** (bleibt personenbezogen). **Anonymisiert** = **endgültig** kein Personenbezug.
- Schutzziele: Vertraulichkeit · Integrität · Verfügbarkeit.

## 7 · JSON
- **JavaScript Object Notation**, Textformat, sprachunabhängig, Web-APIs, `.json`, UTF-8.
- `{ }` **Objekt** (`"schlüssel": wert`), `[ ]` **Array**. Werte: **String** `"…"`, **Number** `4.5`, **Boolean** `true/false`, **null**, Objekt, Array.
- **Ungültig**: Schlüssel ohne `"…"` (`{name: …}`), einfache Anführungszeichen, **Komma am Ende**, Kommentare, Dezimalkomma.
- **Gültig**: leeres `{}` / `[]`, gemischte Typen im Array, verschachteln, Leerzeichen im Schlüssel.
- **Kein Datumstyp** → Datum als String. `"18"` = String, `18` = Number. `null` ≠ `"null"`.
- Array mit Objekten ≠ «Objekt mit Tupeln». Kommas zwischen Paaren sind **nötig**.
- CSV → JSON: Zeile = Objekt, Spaltenüberschrift = Schlüssel. JSON ↔ **XML ohne Datenverlust** umwandelbar. JSON kompakter (keine schliessenden Tags).
- Gültig ≠ inhaltlich korrekt (dafür JSON Schema). Prüfen: **jsonlint.com**.

## 8 · Diagrammtypen
| Diagramm | wofür | Regeln / Fallen |
|---|---|---|
| **Linie** | **Zeitverlauf, Trend**, viele Punkte, mehrere Serien | bei Datenlücken → **XY-Diagramm** |
| **Säule** | **Kategorien vergleichen** (≤ 8) | gruppiert = Serien vergleichen · **gestapelt = Gesamtwerte** · **100 % gestapelt = Anteile** |
| **Balken** | **viele Kategorien (≥ 8)**, lange Namen, **Rangliste (sortiert)** | = Säule horizontal |
| **Kreis** | **Anteile am Ganzen (100 %)** | **max. 5 Kategorien**, **1 Serie** (sonst mehrere Kreise), Kontrast, **kein 3D**, keine negativen Werte |
| XY/Punkt | Zusammenhang zweier Zahlen | — |

- Elemente: **Titel**, **Achsentitel mit Einheit**, Kategorien, Datenreihen, **Legende** (bei mehreren Serien), Datenbeschriftungen.
- Täuschung: **y-Achse nicht bei 0**, 3D-Effekte, ungleiche Zeitabstände.
- Excel: 1 Serie → Name wird automatisch **Titel**; 2 Serien → **Legende**.

## Datenqualität (Praxis)
- **Vollständigkeit** (fehlende Werte) · **Eindeutigkeit** (Objekt genau 1×) · **Redundanz** (doppelt gespeichert) · **Widersprüchlichkeit** (10 vs. 12).
- Kette: Eindeutigkeit fehlt → Redundanz → Widerspruch → Vollständigkeit leidet.
- Ursachen: 1 Feld für ganze Adresse, unklare Feldnamen («Kunde»), Quellen zusammenführen, optionale Felder.
- Excel: Filtern, **Duplikate entfernen**, **Text in Spalten**, Ctrl+H, GLÄTTEN, Datenüberprüfung.
