# M162 LB1 – SPICK (Start hier)

> **So benutzt du ihn:** Stichwort aus der Prüfungsaussage nehmen → unten in **B (Stichwort A–Z)** oder **C (Fragetyp)** suchen → Link klicken → kurzer Abschnitt mit Antwort.
> Noch mehr Details: Ctrl+F in [`ALLES_THEORIE.md`](ALLES_THEORIE.md) · Kurz als PDF: [`Spick/00_KURZSPICK_Druck.pdf`](Spick/00_KURZSPICK_Druck.pdf) · Praxis: [`Spick/04_Praxis_Excel.md`](Spick/04_Praxis_Excel.md)

**Prüfung:** 20 Min Theorie (8 Fragen, K-Prim: 0 Fehler = 1 P., 1 Fehler = ½ P.) · 75 Min Praxis (KI nur mit Prompt-Log)

## A · Inhalt nach Lernziel

| Lernziel | Abschnitte |
|---|---|
| **[1 · Strukturierte und unstrukturierte Daten](#1--strukturierte-und-unstrukturierte-daten)** | [1A Arten von Daten](#1a-arten-von-daten) · [1B Strukturierungsgrad](#1b-strukturierungsgrad) · [1C Metadaten, Modellierung, Verfahren](#1c-metadaten-modellierung-verfahren) · [1D Dateiformate](#1d-dateiformate) · [1E Fallen Strukturierung](#1e-fallen-strukturierung) |
| **[2 · Merkmalstypen und Skalentypen](#2--merkmalstypen-und-skalentypen)** | [2A Skalentypen](#2a-skalentypen) · [2B Diskret, stetig, häufbar](#2b-diskret-stetig-häufbar) · [2C Schnelltest Skalen](#2c-schnelltest-skalen) · [2D Fallen Skalen](#2d-fallen-skalen) |
| **[3 · Datentypen](#3--datentypen)** | [3A Einfache Datentypen](#3a-einfache-datentypen) · [3B Zusammengesetzte Datentypen](#3b-zusammengesetzte-datentypen) · [3C Speicher und Zuordnung](#3c-speicher-und-zuordnung) |
| **[4 · Datenstrukturen](#4--datenstrukturen)** | [4A Übersicht Datenstrukturen](#4a-übersicht-datenstrukturen) · [4B Welche Struktur passt?](#4b-welche-struktur-passt) · [4C Fallen Datenstrukturen](#4c-fallen-datenstrukturen) |
| **[5 · Zeichencodierung](#5--zeichencodierung)** | [5A Zeichensätze](#5a-zeichensätze) · [5B UTF-8 Bytes](#5b-utf-8-bytes) · [5C ASCII-Tabelle](#5c-ascii-tabelle) · [5D Zahl oder Zeichen, Mojibake](#5d-zahl-oder-zeichen-mojibake) |
| **[6 · Datensicherheit und Datenschutz](#6--datensicherheit-und-datenschutz)** | [6A Unterschied Sicherheit vs. Schutz](#6a-unterschied-sicherheit-vs-schutz) · [6B Personenbezogene Daten](#6b-personenbezogene-daten) · [6C Profilbildung](#6c-profilbildung) · [6D Minimierung, Pseudonym, Anonym](#6d-minimierung-pseudonym-anonym) |
| **[7 · JSON](#7--json)** | [7A Aufbau JSON](#7a-aufbau-json) · [7B Gültig oder ungültig](#7b-gültig-oder-ungültig) · [7C JSON vs. CSV vs. XML](#7c-json-vs-csv-vs-xml) |
| **[8 · Diagrammtypen](#8--diagrammtypen)** | [8A Diagrammtypen und Einsatz](#8a-diagrammtypen-und-einsatz) · [8B Säulen-Varianten](#8b-säulen-varianten) · [8C Welches Diagramm passt?](#8c-welches-diagramm-passt) · [8D Beschriftung und Täuschung](#8d-beschriftung-und-täuschung) |
| **[9 · Datenqualität](#9--datenqualität)** | [9A Merkmale Datenqualität](#9a-merkmale-datenqualität) · [9B Ursachen und Bereinigung](#9b-ursachen-und-bereinigung) |
| **[10 · Praxis Excel](#10--praxis-excel)** | [10A Import](#10a-import) · [10B Bereinigen](#10b-bereinigen) · [10C Auswertung und Diagramme](#10c-auswertung-und-diagramme) · [10D Datenqualität-Doku und Prompt-Log](#10d-datenqualität-doku-und-prompt-log) |

## B · Stichwort A–Z

| | | | |
|---|---|---|---|
| [100 % gestapelt](#8b-säulen-varianten) | [Datenstruktur (Definition)](#1a-arten-von-daten) | [Java UTF-16](#5a-zeichensätze) | [Pseudonymisierung](#6d-minimierung-pseudonym-anonym) |
| [3D-Diagramm](#8d-beschriftung-und-täuschung) | [Datum in JSON](#7a-aufbau-json) | [JSON Aufbau](#7a-aufbau-json) | [push / pop / peek](#4a-übersicht-datenstrukturen) |
| [Anonymisierung](#6d-minimierung-pseudonym-anonym) | [DECIMAL](#3a-einfache-datentypen) | [JSON ↔ XML](#7c-json-vs-csv-vs-xml) | [Queue](#4a-übersicht-datenstrukturen) |
| [ANSI](#5a-zeichensätze) | [DEL (127)](#5c-ascii-tabelle) | [JSON-Fehler](#7b-gültig-oder-ungültig) | [Record / Tupel](#4a-übersicht-datenstrukturen) |
| [API (JSON)](#7a-aufbau-json) | [dequeue / enqueue](#4a-übersicht-datenstrukturen) | [jsonlint](#7c-json-vs-csv-vs-xml) | [Redundanz](#9a-merkmale-datenqualität) |
| [Archiv](#1b-strukturierungsgrad) | [Diagramm wählen](#8c-welches-diagramm-passt) | [kardinal / metrisch](#2a-skalentypen) | [Schutzziele](#6a-unterschied-sicherheit-vs-schutz) |
| [Array](#4a-übersicht-datenstrukturen) | [Dictionary](#4a-übersicht-datenstrukturen) | [Karteikasten](#1b-strukturierungsgrad) | [semi-strukturiert](#1a-arten-von-daten) |
| [Array von Arrays (2D)](#4a-übersicht-datenstrukturen) | [diskret](#2b-diskret-stetig-häufbar) | [Kellerspeicher](#4a-übersicht-datenstrukturen) | [Skalen-Schnelltest](#2c-schnelltest-skalen) |
| [ASCII](#5a-zeichensätze) | [DOUBLE / FLOAT](#3a-einfache-datentypen) | [Kombination von Daten](#6b-personenbezogene-daten) | [Stack](#4a-übersicht-datenstrukturen) |
| [ASCII-Codes Tabelle](#5c-ascii-tabelle) | [Duplikate](#9b-ursachen-und-bereinigung) | [Konkatenation](#3b-zusammengesetzte-datentypen) | [stetig](#2b-diskret-stetig-häufbar) |
| [Assoziatives Array](#4a-übersicht-datenstrukturen) | [E-Mail (semi-strukturiert)](#1a-arten-von-daten) | [Kreisdiagramm](#8a-diagrammtypen-und-einsatz) | [Strukturierungsgrad](#1b-strukturierungsgrad) |
| [Ausreisser (Praxis)](#10b-bereinigen) | [E-Mail-Adresse (Personendatum)](#6b-personenbezogene-daten) | [Kundennummer](#6b-personenbezogene-daten) | [Suchbaum](#4a-übersicht-datenstrukturen) |
| [Backup](#6a-unterschied-sicherheit-vs-schutz) | [Eindeutigkeit](#9a-merkmale-datenqualität) | [Latin-1 / ISO 8859-1](#5a-zeichensätze) | [Suchmaschine](#1c-metadaten-modellierung-verfahren) |
| [Balkendiagramm](#8a-diagrammtypen-und-einsatz) | [ENUM / SET](#3a-einfache-datentypen) | [Legende](#8d-beschriftung-und-täuschung) | [SVG](#1d-dateiformate) |
| [Baum](#4a-übersicht-datenstrukturen) | [Excel (mässig strukturiert)](#1b-strukturierungsgrad) | [LIFO](#4a-übersicht-datenstrukturen) | [Säulendiagramm](#8a-diagrammtypen-und-einsatz) |
| [Bereinigen (Praxis)](#10b-bereinigen) | [extractMin](#4a-übersicht-datenstrukturen) | [Linguistische Verfahren](#1c-metadaten-modellierung-verfahren) | [Temperatur °C](#2d-fallen-skalen) |
| [BIGINT](#3a-einfache-datentypen) | [Festkommazahl](#3a-einfache-datentypen) | [Liniendiagramm](#8a-diagrammtypen-und-einsatz) | [temporäre Daten / Logfiles](#6a-unterschied-sicherheit-vs-schutz) |
| [Binärbaum](#4a-übersicht-datenstrukturen) | [FIFO](#4a-übersicht-datenstrukturen) | [Maschinelles Lernen](#1c-metadaten-modellierung-verfahren) | [Text in Spalten](#10b-bereinigen) |
| [BLOB](#3b-zusammengesetzte-datentypen) | [Formeln SUMMEWENNS](#10c-auswertung-und-diagramme) | [Median / Mittelwert](#2a-skalentypen) | [Text-Mining](#1c-metadaten-modellierung-verfahren) |
| [Blockchain](#4a-übersicht-datenstrukturen) | [gestapelte Säule](#8b-säulen-varianten) | [Metadaten](#1c-metadaten-modellierung-verfahren) | [Textqualifizierer](#10a-import) |
| [Boolean](#3a-einfache-datentypen) | [Gleitkommazahl](#3a-einfache-datentypen) | [Modellierung](#1c-metadaten-modellierung-verfahren) | [UCS Transformation Format](#5a-zeichensätze) |
| [Bus (Analogie)](#4a-übersicht-datenstrukturen) | [GPS (Graph)](#4a-übersicht-datenstrukturen) | [Mojibake «Ã¤»](#5d-zahl-oder-zeichen-mojibake) | [Unicode](#5a-zeichensätze) |
| [C3 A4 / C3 BC (ä, ü)](#5b-utf-8-bytes) | [Graph](#4a-übersicht-datenstrukturen) | [natürliche Zahlen](#3a-einfache-datentypen) | [unstrukturiert](#1a-arten-von-daten) |
| [CHAR / CHAR(n)](#3a-einfache-datentypen) | [gruppierte Säule](#8b-säulen-varianten) | [nicht häufbar](#2b-diskret-stetig-häufbar) | [UTF-16 / UTF-32](#5a-zeichensätze) |
| [CLOB](#3b-zusammengesetzte-datentypen) | [gültiges JSON](#7b-gültig-oder-ungültig) | [nominal](#2a-skalentypen) | [UTF-8 Bytes](#5b-utf-8-bytes) |
| [Club-Schlange](#4a-übersicht-datenstrukturen) | [Hashtabelle](#4a-übersicht-datenstrukturen) | [Note (ordinal!)](#2d-fallen-skalen) | [VARCHAR / String](#3b-zusammengesetzte-datentypen) |
| [Codepage](#5a-zeichensätze) | [Heap](#4a-übersicht-datenstrukturen) | [NULL](#3a-einfache-datentypen) | [Verbund / RECORD / STRUCT](#3b-zusammengesetzte-datentypen) |
| [CR / LF](#5c-ascii-tabelle) | [Heap / Stack (Java-Speicher)](#3c-speicher-und-zuordnung) | [null in JSON](#7b-gültig-oder-ungültig) | [Verhältnisskala](#2a-skalentypen) |
| [CSV](#7c-json-vs-csv-vs-xml) | [HTML](#1d-dateiformate) | [Objekt / Array (JSON)](#7a-aufbau-json) | [Verkettete Liste](#4a-übersicht-datenstrukturen) |
| [CURRENCY](#3a-einfache-datentypen) | [häufbar](#2b-diskret-stetig-häufbar) | [ordinal](#2a-skalentypen) | [Vollständigkeit](#9a-merkmale-datenqualität) |
| [DATE / DATETIME / TIMESTAMP](#3b-zusammengesetzte-datentypen) | [Import CSV / JSON (Excel)](#10a-import) | [Pixel- / Vektorgrafik](#1d-dateiformate) | [Vorrangwarteschlange](#4a-übersicht-datenstrukturen) |
| [Datenbank (stark strukturiert)](#1b-strukturierungsgrad) | [Index (Suchmaschine)](#1c-metadaten-modellierung-verfahren) | [PLZ (nominal)](#2c-schnelltest-skalen) | [Widersprüchlichkeit](#9a-merkmale-datenqualität) |
| [Datenminimierung](#6d-minimierung-pseudonym-anonym) | [Informationsverlust](#1c-metadaten-modellierung-verfahren) | [Pointer / Zeiger](#3a-einfache-datentypen) | [Wissenstreppe](#1c-metadaten-modellierung-verfahren) |
| [Datenqualität](#9a-merkmale-datenqualität) | [Integrität](#6a-unterschied-sicherheit-vs-schutz) | [Priority Queue](#4a-übersicht-datenstrukturen) | [Word (schwach)](#1b-strukturierungsgrad) |
| [Datenschutz](#6a-unterschied-sicherheit-vs-schutz) | [Intervallskala](#2a-skalentypen) | [Profilbildung](#6c-profilbildung) | [XY-Diagramm](#8a-diagrammtypen-und-einsatz) |
| [Datensicherheit](#6a-unterschied-sicherheit-vs-schutz) | [IP-Adresse](#6b-personenbezogene-daten) | [Prompt-Log](#10d-datenqualität-doku-und-prompt-log) | [y-Achse / Täuschung](#8d-beschriftung-und-täuschung) |

## C · Nach Fragetyp

| Frage in der Prüfung | Antwort | Frage | Antwort |
|---|---|---|---|
| «Welche Skala hat …?» / ordinal oder kardinal? | [→ 2C](#2c-schnelltest-skalen) | «Ist das häufbar / diskret / stetig?» | [→ 2B](#2b-diskret-stetig-häufbar) |
| «Ist das stark / schwach strukturiert?» | [→ 1B](#1b-strukturierungsgrad) | «Welcher Datentyp passt für …?» | [→ 3C](#3c-speicher-und-zuordnung) |
| «Welche Datenstruktur passt für …?» | [→ 4B](#4b-welche-struktur-passt) | «Wie viele Byte braucht … in UTF-8?» | [→ 5B](#5b-utf-8-bytes) |
| «ASCII-Code von …?» | [→ 5C](#5c-ascii-tabelle) | «Warum falsche Umlaute?» | [→ 5D](#5d-zahl-oder-zeichen-mojibake) |
| «Datensicherheit oder Datenschutz?» | [→ 6A](#6a-unterschied-sicherheit-vs-schutz) | «Ist das ein Personendatum?» | [→ 6B](#6b-personenbezogene-daten) |
| «Anonym oder pseudonym?» | [→ 6D](#6d-minimierung-pseudonym-anonym) | «Ist dieses JSON gültig?» | [→ 7B](#7b-gültig-oder-ungültig) |
| «Array, Objekt, Datentyp im JSON?» | [→ 7A](#7a-aufbau-json) | «Welches Diagramm passt für …?» | [→ 8C](#8c-welches-diagramm-passt) |
| «Was zeigt gestapelt / 100 %?» | [→ 8B](#8b-säulen-varianten) | «Wie täuscht ein Diagramm?» | [→ 8D](#8d-beschriftung-und-täuschung) |
| Typische Fallen Strukturierung | [→ 1E](#1e-fallen-strukturierung) | Typische Fallen Skalen | [→ 2D](#2d-fallen-skalen) |
| Typische Fallen Datenstrukturen | [→ 4C](#4c-fallen-datenstrukturen) | Datenqualität Merkmale | [→ 9A](#9a-merkmale-datenqualität) |

---

## 1 · Strukturierte und unstrukturierte Daten

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 1A Arten von Daten
| Art | Bedeutung | Beispiele |
|---|---|---|
| **strukturiert** | festes Schema / **Datenmodell**, maschinell direkt auswertbar | Datenbank, Tabelle, CSV, JSON, XML |
| **semi-strukturiert** | Teil fest, Teil frei | **E-Mail** (Absender/Betreff fest, Inhalt frei), HTML |
| **unstrukturiert** | **kein Datenmodell**, meist **keine Metadaten**, kein aggregierter Zugriff über eine Schnittstelle | Fliesstext, Sprach-/Tonaufnahme, Bild, Video |

- **Datenstruktur** = Objekt zur **Speicherung und Organisation** von Daten, so angeordnet und verknüpft, dass Zugriff und Verwaltung **effizient** sind; charakterisiert durch ihre **Operationen**.
- **Organisation** (Ordnung) bestimmt, **wie** man auf Information zugreift (suchen, vergleichen).
- Unstrukturierte Daten sind **bei ihrem Ursprung häufig**; im Unternehmen kann Nichterfassung **rechtliche Probleme** geben → **Wissens-/Datenmanagement**.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 1B Strukturierungsgrad
| | schwach | mässig | stark |
|---|---|---|---|
| Daten | beliebiger Text | Tabellen, Listen | Adressen, Lagerverwaltung |
| Suchen | schlecht | gut nach sortiertem Kriterium | nach **vielen** Kriterien |
| Einfügen | **einfach**, überall | nach Position sortiert | **aufwendig** (Position + Beziehungen) |
| analog | gedruckte Unterlagen | **Karteikasten** | **Archiv** |
| elektronisch | Suchmaschine | Tabellenkalkulation | Datenbank |
| Software | **Word** | **Excel** | **Access / Workbench** |

- **Stark**: sortiert/sortierbar, nach mehreren Kriterien, Suchen schnell, Einfügen aufwendig. **Schwach**: unsortiert, Suchen aufwendig, Einfügen einfach.
- **Text** = unstrukturiert (Börsenkurs in Worten → kein Liniendiagramm). **Tabelle** = mässig (Zahlen als **Text** → kein Diagramm). **Datenbank** = stark (Tabellen in **definierter Beziehung**).

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 1C Metadaten, Modellierung, Verfahren
- **Metadaten** = Daten über Daten (Autor, Erstelldatum, Spaltennamen). In Textdokumenten mit den Daten **vermischt**.
- **Modellierung** = durch **menschliche Intervention** in ein **Schema** bringen. Nachteil: **Informationsverlust**.
- Verfahren zum Strukturieren: **Text-Mining** (liefert Begriffe in **Thesauri**), **maschinelles Lernen** (Bayes, neuronale Netze, LSA; braucht Training), **linguistische Verfahren** (schneller/genauer, weniger Mehrdeutigkeit, aber **menschliche Intervention** nötig).
- **Wissenstreppe**: Zeichen → Daten → Information → Wissen.
- **Suchmaschinen**: Crawler + **Index** (strukturiert) + HTML-Struktur + Ranking → Text wird vorher strukturiert.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 1D Dateiformate
| Art | Endungen | Struktur |
|---|---|---|
| Text | TXT, CSV, JSON, XML, HTML | natürlicher Text unstrukturiert; mit **strenger Syntax** (CSV/JSON/XML) **strukturiert**, maschinenlesbar; Vorteil: für Menschen lesbar |
| Grafik | PNG, JPG, GIF, **SVG** | Inhalt unstrukturiert (Momentaufnahme); **Pixelgrafik** = Raster (PNG/JPG/GIF), **Vektorgrafik** = berechnet (**SVG**) |
| Video / Sound | WAV, MP3, MP4, AVI, MKV | analoge Signale digitalisiert; Inhalt unstrukturiert, Speicherung strukturiert (**Samples**) |

- HTML = Ausprägung von XML für Webseiten.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 1E Fallen Strukturierung
- «JSON ist grundsätzlich vollständig strukturiert, **unabhängig** vom Inhalt» → **falsch**.
- «Sprachaufnahme ist strukturiert, **weil** als Samples gespeichert» → **falsch**.
- «Strukturierung ist immer verlustfrei» → **falsch**.
- «Bei stark strukturierten Daten ist Einfügen einfach» → **falsch**.
- «Excel = stark strukturiert» → **falsch** (mässig). «E-Mail vollständig unstrukturiert» → **falsch** (semi).

## 2 · Merkmalstypen und Skalentypen

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 2A Skalentypen
| Skala | Regel | Beispiele | Kennzahl |
|---|---|---|---|
| **Nominal** | **keine Rangordnung**, nur = ≠ | Geschlecht, Lieblingsmodul, Farbe, Studiengang, Familienstand, **PLZ, Telefonnummer**, Kategorie, Zahlungsart | Häufigkeit / Modus |
| **Ordinal** | **Rangordnung**, Abstände **nicht** interpretierbar | **Note**, Sterne 1–5, S/M/L, zufrieden…unzufrieden, Steuerklassen, Präferenzrankings, Altersklassen, Rang | + Median |
| **Kardinal** (metrisch) | Rangordnung **+ gleiche, interpretierbare Abstände** | Liter, CHF, cm, kg, Minuten, Alter, Anzahl | + Mittelwert |
| ↳ **Intervall** | **kein** natürlicher Nullpunkt | **Temperatur °C**, Jahreszahl | kein «doppelt so» |
| ↳ **Verhältnis** | **natürlicher Nullpunkt** | Preis, Länge, Gewicht, Dauer | «doppelt so» ok |

- Nominal + ordinal = **qualitativ**, kardinal = **quantitativ**.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 2B Diskret, stetig, häufbar
- **Diskret** = Ausprägungen **abzählbar** (Auswahlliste, Note, Anzahl Kinder/Stück/Klicks).
- **Stetig** = **nicht abzählbar** (Körpergrösse, Gewicht, Zeit, **Freitext-Kommentar**).
- Nominal/ordinal **meist diskret**, kardinal **meist stetig**.
- **Häufbar** = **mehrere** Ausprägungen (Mehrfachauswahl, besuchte Module, Hobbys, Sprachen).
- **Nicht häufbar** = **eine** Ausprägung (Lieblingsmodul, Geschlecht, Alter).
- Kombinationen möglich (z. B. nominal **und** häufbar).

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 2C Schnelltest Skalen
| Merkmal | Skala | diskret/stetig | häufbar |
|---|---|---|---|
| PLZ / Telefonnummer | nominal | diskret | nein |
| Hobbys / Verkehrsmittel (Mehrfachauswahl) | nominal | diskret | **ja** |
| Note 1–6 | **ordinal** | diskret | nein |
| Zufriedenheit / Sterne | ordinal | diskret | nein |
| Kleidergrösse S/M/L | ordinal | diskret | nein |
| Anzahl Kinder / Stück | kardinal | **diskret** | nein |
| Körpergrösse, Gewicht, Dauer | kardinal (Verhältnis) | **stetig** | nein |
| Temperatur °C | kardinal (**Intervall**) | stetig | nein |
| Preis CHF / Einkommen | kardinal (Verhältnis) | stetig | nein |
| Freitext-Kommentar | nominal | **stetig** | nein |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 2D Fallen Skalen
- **Note = ordinal** (Aufwand 4→5 ≠ 5→6) – nicht kardinal.
- **PLZ / Telefonnummer = nominal**, obwohl Ziffern.
- **20 °C ist nicht doppelt so warm wie 10 °C** (Intervallskala).
- Mittelwert von Farben/Noten «sinnvoll» → **falsch**.
- «Ordinal: Abstände interpretierbar» → **falsch**. «Kardinal: keine Rangordnung» → **falsch**.

## 3 · Datentypen

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 3A Einfache Datentypen
| Typ | Namen | Wertebereich / Merke | Operationen |
|---|---|---|---|
| Ganze Zahl | **INT/INTEGER** (32 Bit), SHORT/SMALLINT (16), **BIGINT/LONG (64)**, BYTE (8) | −2³¹ … 2³¹−1 (≈ ±2.1 Mia.) | + − * < > = Modulo |
| Natürliche Zahl | **UNSIGNED**, WORD, CARDINAL | nur **≥ 0** | wie oben |
| Festkomma | **DECIMAL, NUMERIC, CURRENCY** | feste Nachkommastellen, **exakt → Geld** | wie oben |
| Gleitkomma | **FLOAT, DOUBLE**, REAL | Mantisse + Exponent, **Rundungsfehler**; DOUBLE = doppelte Genauigkeit | + − * / |
| Aufzählung | **ENUM, SET** | feste, frei wählbare Werte (ROT, BLAU) | < > = |
| Boolean | **BOOL, BOOLEAN** | **TRUE / FALSE** (oder ≠0 / 0) | AND, OR, NOT, XOR, NAND, NOR |
| Zeichen | **CHAR** | ein Zeichen; → INTEGER konvertierbar ('A' = 65) | < > = |
| Zeiger | POINTER, * | **Speicheradresse** | Referenz, Dereferenz |
| Nullzeiger | **NULL**, NIL, None, VOID | «kein Wert» – **nicht 0**, nicht "" | = |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 3B Zusammengesetzte Datentypen
| Typ | Namen | Merke |
|---|---|---|
| Zeichenkette fest | **CHAR(n)** | feste Länge (z. B. PLZ) |
| Zeichenkette variabel | **VARCHAR, String, TEXT, CLOB** | variable Länge; Ende z. B. **\0**; **Konkatenation** = zusammensetzen, Teilstring, Länge |
| Datum / Zeit | **DATE** (Datum), TIME (Zeit), **DATETIME / TIMESTAMP** (beides) | oft ms seit 1900; Format dd.MM.yyyy |
| Binärobjekt | **BLOB** | Bild, Audio, Video |
| Verbund | **RECORD, STRUCT, CLASS** | Komponenten **verschiedener** Typen, z. B. Prüfung(Fach STRING, Punkte INTEGER, Termin DATUM); Vergleich nur = ≠ |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 3C Speicher und Zuordnung
- **Java**: einfache Typen direkt im **Stack**; Objekte (String, Arrays) im **Heap**, im Stack nur **Pointer** (Pointer in Java versteckt, in C/C++ direkt).
- Zuordnung (Auftrag): A → CHAR · 23 → INTEGER · 12021.25 → DECIMAL · 0 → INTEGER/BOOLEAN · Ciara → VARCHAR · 12.2341235211 → FLOAT/DOUBLE · true → BOOLEAN · oben,unten → ENUM/SET · Zeichensalat → BLOB · {name, vorname, alter} → RECORD.
- Felder wählen: Lohn → **DECIMAL** · ja/nein → **BOOLEAN** · Foto → **BLOB** · Name → **VARCHAR** · Geburtsdatum → **DATE** (nicht String!).
- Zahl als **Text** gespeichert → kein Rechnen, kein Diagramm.

## 4 · Datenstrukturen

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 4A Übersicht Datenstrukturen
| Struktur | Prinzip | Operationen | Analogie / Einsatz |
|---|---|---|---|
| **Record / Tupel / Datensatz** | feste Anzahl + Folge von Werten | Feldzugriff | **Tabellenzeile** |
| **Array** | Werte **gleichen Typs**, Zugriff per **Index** | lesen/schreiben | **Ziehnummern**; 2D = **Array von Arrays** |
| **Assoziatives Array** | Zugriff per **Schlüssel** | get/put | **Dictionary** |
| **Verkettete Liste** | Element → Verweis aufs **nächste**, dynamisch | einfügen/löschen **einfach** | **Zug-Komposition**, **Blockchain**, Playlist, Undo |
| **Stack** (Stapel-/Kellerspeicher) | **LIFO** | **push, pop, peek/top** | **Bus** (zuletzt rein, zuerst raus), Zurück-Button, Undo |
| **Queue** (Warteschlange) | **FIFO** | **enqueue, dequeue** | **Club-Schlange**, Drucker, Server-Anfragen, Uni-Anmeldung |
| **Priority Queue** (Vorrangwarteschlange) | **höchste Priorität** zuerst | insert, dequeue | **VIP-Liste**, Notaufnahme; meist mit **Heap** |
| **Graph** | Knoten + Kanten, **mehrere** Verbindungen | einfügen, löschen, finden | **GPS-Navigation** |
| **Baum** | spezieller Graph: **1 eingehende**, mehrere ausgehende, **keine Zyklen** | | Ordner, **B-Baum** (Datenbank) |
| **Binärbaum** | max. **2 Kinder**, balanciert | | |
| **Suchbaum** | **geordnet** → schnelles Finden | | Index |
| **Heap** (Halde) | **Baum + Priority Queue** | insert, remove, **extractMin**, merge, changeKey | |
| **Hashtabelle** (Streuwerttabelle) | Position **berechnet** (Hashfunktion) | sehr schnell | **ungeordnet**; Konkurrenz zu Bäumen; verteilt möglich |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 4B Welche Struktur passt?
| Situation | Struktur |
|---|---|
| Undo, Zurück-Button, zuletzt zuerst | **Stack** |
| Drucker, Anfragen in Eingangsreihenfolge, Uni-Anmeldung | **Queue** |
| Notaufnahme, VIP, Priorität | **Priority Queue** |
| schneller Zugriff per Schlüssel/Personalnummer | **Hashtabelle** |
| Adressliste mit 100en Datensätzen | **Records in Tabelle/Array** (+ Index) |
| Sortieralgorithmus | **Array** (Heap, Binärbaum) |
| Strassennetz, Freunde-Netzwerk | **Graph** |
| Ordnerstruktur, sortiertes Suchen | **Baum / Suchbaum** |
| Blockchain, Playlist | **verkettete Liste** |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 4C Fallen Datenstrukturen
- push/pop gehören zur **Queue** → **falsch** (Stack). enqueue/dequeue = Queue.
- Queue = LIFO → **falsch** (FIFO). Stack = FIFO → **falsch**.
- Priority Queue gibt das **zuletzt** eingefügte aus → **falsch**.
- Binärbaum mit beliebig vielen Kindern → **falsch**. Baum = jeder mit jedem verbunden → **falsch**.
- Hashtabelle gibt sortiert aus → **falsch**. Graph = spezieller Baum → **falsch** (umgekehrt).
- Verkettete Liste: Einfügen in der Mitte aufwendig / neu anlegen → **falsch**.
- top/peek löscht → **falsch** (nur lesen).

## 5 · Zeichencodierung

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 5A Zeichensätze
| Zeichensatz | Bit/Byte | Merke |
|---|---|---|
| **ASCII** | **7 Bit = 128** Zeichen | American Standard Code for Information Interchange; keine Umlaute; meist in 1 Byte gespeichert |
| **ANSI** | 8 Bit = 256 | Erweiterung von ASCII, American National Standards Institute (USA, Windows/Mac) |
| **ISO 8859-1 / Latin-1** | 8 Bit = 256 | **Codepage** für Europa mit **Umlauten** |
| **Unicode** | bis 32 Bit | **alle Sprachen** (auch tote, **Runen**); Ende 80er; 2001 → 32 Bit; Unicode 4 (2003) ≈ 100'000 Zeichen |
| **UTF-8** | **1–4 Byte** | **UCS Transformation Format 8-Bit**; ASCII-kompatibel; Web (2020: 95 %), Empfehlung, keine Pflicht |
| **UTF-16** | 2 oder 4 Byte | **Java** |
| **UTF-32** | **immer 4 Byte** | viel Speicher |

- 1 Byte = 8 Bit = 256 Werte; Codepages = länderspezifische obere 128 Werte.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 5B UTF-8 Bytes
| erstes Byte beginnt mit | Länge | Beispiele |
|---|---|---|
| `0` | 1 Byte (= ASCII) | A = 41 |
| `110` | 2 Byte | **ä = C3 A4, ü = C3 BC, ö = C3 B6, ß = C3 9F**, é = C3 A9 |
| `1110` | 3 Byte | **€ = E2 82 AC, ➞ = E2 9E 9E** |
| `11110` | 4 Byte | **😄 = F0 9F 98 84** |

- **Folgebytes beginnen mit `10`**.
- Zählen: «Grüezi» = 6 Zeichen, 7 Byte in UTF-8, 24 Byte in UTF-32.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 5C ASCII-Tabelle
| Zeichen | dez | hex | | Zeichen | dez | hex |
|---|---|---|---|---|---|---|
| NUL \0 | 0 | 00 | | **0** … 9 | **48** … 57 | 30 … 39 |
| **TAB** | **9** | 09 | | **A** … Z | **65** … 90 | **41** … 5A |
| **LF** neue Zeile | **10** | 0A | | **a** … z | **97** … 122 | **61** … 7A |
| **CR** Zeilensprung | **13** | 0D | | **+** | **43** | 2B |
| **Leerzeichen** | **32** | 20 | | **n** | **110** | 6E |
| **DEL** | **127** | 7F | | 5 / 6 | 53 / 54 | 35 / 36 |

- **a = A + 32**. Ziffer z = 48 + z. Steuerzeichen 0–31 und 127.
- Windows-Zeilenende **CR+LF**, Linux/Mac **LF**.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 5D Zahl oder Zeichen, Mojibake
- **'A' = 65 = 01000001** (Zeichen und Zahl binär gleich; Metadaten entscheiden).
- Zeichen **'1' = 49**, nicht 1. Text **«65» = zwei Bytes 54 und 53**.
- «Ã¤ / Ã¼ / GrÃ¶sse» = **UTF-8-Datei als Latin-1/ANSI gelesen**.
- Lösung Excel: **Dateiursprung 65001 UTF-8**. HTML: Datei-Codierung und **`<meta charset="UTF-8">` müssen übereinstimmen** (Notepad++ → Codierung → Konvertieren zu UTF-8).

## 6 · Datensicherheit und Datenschutz

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 6A Unterschied Sicherheit vs. Schutz
| | **Datensicherheit** | **Datenschutz** |
|---|---|---|
| schützt | die **Daten** (alle Daten, auch Geschäftsdaten) | die **Person** |
| Ziel | **Integrität**: nicht **unbefugt verändert**, vollständig, korrekt → verlässliche Auswertungen | Rechte der Personen an ihren **personenbezogenen** Daten |
| Massnahmen | **Zugriffsberechtigungen, Backups, Protokollierung**, Verschlüsselung, temporäre Daten löschen | **Datenminimierung, Pseudonymisierung, Anonymisierung**, Zweckbindung |

- Schutzziele: **Vertraulichkeit** (geheim) · **Integrität** (unverändert) · **Verfügbarkeit**.
- Nach Auswertung **temporäre Arbeitsdaten löschen**: temporäre Dateien, **Logfiles**, **Zwischenablage** (Copy & Paste).
- Vertiefung später in M231, M182, M183.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 6B Personenbezogene Daten
- = alle Infos zu einer **bestimmten oder bestimmbaren natürlichen Person**.
- Direkt: Name, Adresse, **Geburtsdatum**, Foto. **Indirekt**: **E-Mail, IP-Adresse, Kundennummer, Standortdaten/GPS**, Telefonnummer.
- Schon eine **Kombination** (PLZ + Geburtsdatum + Geschlecht) macht identifizierbar.
- Kern ist die **natürliche Person**; Firmendaten (juristische Personen) → eher Geheimhaltung/Datensicherheit.
- **Anonyme** Daten fallen nicht mehr unter den Datenschutz.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 6C Profilbildung
- Zusammenführen + Analysieren personenbezogener Daten → **Persönlichkeits-, Verhaltens-, Leistungsprofile**.
- Rückschlüsse auf **Gewohnheiten, Interessen, finanzielle Situation, Verhalten** (z. B. Einkaufsdaten, Fitness-App mit GPS + Puls).
- **Schutzbedürfnis steigt erheblich** – auch wenn die Einzeldaten harmlos sind.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 6D Minimierung, Pseudonym, Anonym
- **Datenminimierung**: nur die für den **Zweck nötigen** Daten verwenden.
- **Pseudonymisierung**: Name → Kennzeichen/ID; mit **separat** gespeicherter Zuordnungstabelle **umkehrbar** → bleibt **personenbezogen**.
- **Anonymisierung**: Personenbezug **endgültig** entfernt.
- Fallen: «ID statt E-Mail + Zuordnungstabelle = anonym» → **falsch**. «Backups = Datenschutz» → **falsch** (Sicherheit). «Sicherheit = Schutz» → **falsch**. «Kundennummer/IP nie personenbezogen» → **falsch**. «Kombination harmloser Daten unproblematisch» → **falsch**.

## 7 · JSON

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 7A Aufbau JSON
- **JavaScript Object Notation**; textbasiert, menschenlesbar, **sprachunabhängig**; Web-**APIs**, Datenaustausch, Konfiguration; `.json`, UTF-8.
- `{ }` = **Objekt** mit `"schlüssel": wert` (Doppelpunkt), Paare durch **Komma** getrennt.
- `[ ]` = **Array** (geordnete Liste).
- Werte: **String** `"Text"` · **Number** `21`, `4.5` (Punkt) · **Boolean** `true`/`false` (klein) · **null** · Objekt · Array.
- **Verschachtelung** beliebig tief. **Kein Datumstyp** → Datum als String `"2026-12-07"`.

```json
{
  "name": "Meier",
  "alter": 21,
  "lernender": true,
  "telefon": null,
  "module": ["M162", "M319"],
  "adresse": { "plz": "8005", "ort": "Zürich" }
}
```

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 7B Gültig oder ungültig
| ✗ ungültig | ✓ gültig |
|---|---|
| `{name: "Meier"}` (Schlüssel ohne "") | `{"name": "Meier"}` |
| `{'name': 'Meier'}` (einfache '') | leeres `{}` und `[]` |
| `[1, 2, ]` (Komma am Ende) | gemischte Typen `[1, "a", true, null]` |
| `// Kommentar` | Leerzeichen im Schlüssel `"Vor Name"` |
| `4,5` (Dezimalkomma) | `"18"` (String) neben `17` (Number) – gültig, aber Datenqualitätsproblem |
| `True` / `NULL` (gross) | `null` ≠ `"null"` |

- Kommas zwischen den Paaren sind **nötig** (nicht «zu viel»).
- `[ {…}, {…} ]` = **Array mit zwei Objekten** (nicht «Objekt mit Tupeln»).

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 7C JSON vs. CSV vs. XML
- **CSV** flach, keine Typen; **JSON** hierarchisch, Typen; **XML** hierarchisch, Tags (grösser).
- CSV → JSON: **Zeile = Objekt**, **Spaltenüberschrift = Schlüssel**, alles in einem Array.
- **JSON ↔ XML** einfach (automatisiert) **ohne Datenverlust** umwandelbar. JSON kompakter (keine schliessenden Tags).
- Verschachteltes JSON (Arrays in Objekten) passt **nicht direkt** in eine flache CSV-Tabelle.
- Gültig ≠ inhaltlich korrekt (Pflichtfelder/Prüfung → **JSON Schema**). Prüfen: **jsonlint.com**, formatieren: JSON-Formatter.
- Telefon/PLZ mit führender 0 → als **String**.

## 8 · Diagrammtypen

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 8A Diagrammtypen und Einsatz
| Diagramm | wofür | Regeln |
|---|---|---|
| **Linie** | **Zeitverlauf, Trend**, viele Punkte, mehrere Serien | Datenlücken → **XY-Diagramm** |
| **Säule** (vertikal) | **Kategorien vergleichen** (≤ 8) | gruppiert / gestapelt / 100 %; sortierbar, skalierbar |
| **Balken** (horizontal) | **viele Kategorien (≥ 8)**, **lange Namen**, **Rangliste sortiert** | = Säule, gleichwertig |
| **Kreis** (Kuchen, Torte) | **Anteile am Ganzen = 100 %** | **max. 5 Kategorien**, **1 Serie** (sonst mehrere Kreise), Kontrast, **kein 3D**, keine negativen Werte; ersetzt 100 %-Säulen |
| XY / Punkt / Streu | Zusammenhang zweier Zahlen, ungleiche Zeitabstände | |
| Fläche, Histogramm, Netz, Kombi | Menge über Zeit · Häufigkeitsverteilung · mehrere Merkmale · Säule + Linie | Zusatz |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 8B Säulen-Varianten
- **gruppiert** = mehrere **Serien direkt vergleichen** (z. B. Männer vs. Frauen pro Altersklasse).
- **gestapelt** = **Gesamtwerte** über Kategorien (z. B. Netto + Rabatt = Brutto).
- **100 % gestapelt** = **Proportionen / Anteile** (alle Säulen gleich hoch).

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 8C Welches Diagramm passt?
| Daten | Diagramm |
|---|---|
| Umsatz pro Monat, Parteistärke 1919–2019, Fallzahlen pro Tag | **Linie** |
| alle Parteien 2019, Umsatz pro Kategorie, 4 Filialen | **Säule** |
| 26 Kantone, 12 Filialen als Rangliste | **Balken sortiert** |
| Anteile 3 Produktgruppen, Zahlungsarten | **Kreis** |
| SP vs. SVP in 1919 und 2019 | **gruppierte Säule** |
| Rabatt pro Kategorie | **gestapelte Säule** |

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 8D Beschriftung und Täuschung
- Elemente: **Titel** (aussagekräftig), **Achsentitel mit Einheit**, Kategorien (Rubriken), Datenreihen (Serien), **Legende** (erklärt Farbe ↔ Serie; nötig bei mehreren Serien), Datenbeschriftungen, Quelle.
- Excel: **1 Serie** → Name wird automatisch **Titel**; **2 Serien** → kein Titel, Namen in **Legende**.
- Täuschung: **y-Achse nicht bei 0** (Unterschiede übertrieben, «Absicht oder Lüge?»), **3D** verzerrt, ungleiche Zeitabstände, Achsenskalierung.

## 9 · Datenqualität

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 9A Merkmale Datenqualität
| Merkmal | Bedeutung | Beispiel |
|---|---|---|
| **Vollständigkeit** | alle nötigen Daten da | PLZ / Menge fehlt |
| **Eindeutigkeit** | jedes Objekt **genau einmal** | «Hans Muster» = «H. Muster» |
| **Redundanz** | gleiche Info **mehrfach** | Kunde doppelt, Duplikate |
| **Widersprüchlichkeit** | abweichende Infos zum Gleichen | Bahnhofstrasse 10 vs. 12 |

- Kette: **Eindeutigkeit fehlt → Redundanz → Widerspruch → Vollständigkeit leidet**.
- Weitere: Korrektheit, Konsistenz/Einheitlichkeit, Aktualität, Plausibilität.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 9B Ursachen und Bereinigung
- Ursachen: **1 Feld für ganze Adresse**, Felder unterschiedlich verstanden («Kunde» = Firma oder Person?), **Quellen zusammenführen** (CRM + Shop), **optionale Felder**.
- Vermeiden: strukturierte Eingabemasken, klare Feldnamen, Richtlinien, Schulung, Pflichtfelder.
- Bereinigen: Dubletten zusammenführen, fehlende Werte ergänzen, Fehler korrigieren, Schreibweisen vereinheitlichen, Veraltetes löschen. **Langfristig Ursachen beheben**.
- Excel (Reiter Daten): Sortieren, **Filtern**, **Duplikate entfernen**, **Text in Spalten**, Ctrl+H, `GLÄTTEN`, Datenüberprüfung. SQL: `UPDATE … SET Ort='Zürich' WHERE Ort='Zuerich'`, `GROUP BY … HAVING COUNT(*)>1`.

## 10 · Praxis Excel

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 10A Import
- **Daten → Aus Text/CSV** → **Dateiursprung 65001 UTF-8**, **Trennzeichen** (Komma/Semikolon/Tab), Datentyperkennung «nicht erkennen» → **Laden in… → Rohdaten!A1**.
- «Column1…» oben → Abfrage → **Erste Zeile als Überschriften** → «Geänderter Typ» löschen.
- Assistent (Datei → Öffnen): Getrennt, UTF-8, Überschriften, Trennzeichen, **Textqualifizierer "** (wegen «CHF 7,00»).
- JSON: **Daten → Daten abrufen → Aus Datei → Aus JSON** → In Tabelle konvertieren → **erweitern** → Typen → Schliessen & laden.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 10B Bereinigen
1. Kopie als Werte in **Bereinigt** · Filter an.
2. **Duplikate entfernen** (alle Spalten).
3. **Kategorien** vereinheitlichen (Filter-Liste ansehen, Ctrl+H / von Hand, GLÄTTEN).
4. «CHF», Komma → Punkt; dann **Text in Spalten → Fertig stellen** (Text → Zahl).
5. **Ausreisser** (Zahlenfilter > 1000 → Faktor 100) korrigieren.
6. **Fehlender Preis** → vom gleichen Produkt. **Fehlende Menge** → herleiten (z. B. Rabatt 10 %) oder **nicht raten → Auswerten = Nein**.
7. Datum vereinheitlichen. Unplausible Testdaten begründet ausschliessen.
8. Spalten: **Brutto** `=WENN(K2="Ja";E2*F2;0)` · **Netto** `=WENN(K2="Ja";I2-G2;0)` · **Auswerten** Ja/Nein · **Bemerkung**. Gelb = angepasst, rot = ausgeschlossen.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 10C Auswertung und Diagramme
```
=SUMMEWENNS(Bereinigt!F:F;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")   Menge
=SUMMEWENNS(Bereinigt!I:I;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")   Brutto
=SUMMEWENNS(Bereinigt!G:G;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")   Rabatt
=SUMMEWENNS(Bereinigt!J:J;Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")   Netto
=ZÄHLENWENNS(Bereinigt!C:C;$A4;Bereinigt!K:K;"Ja")                 Anzahl
=WENN(RUNDEN(C7-D7-E7;2)=0;"OK";"Fehler")                          Kontrolle
```
- Diagramme: leeres Diagramm → **Daten auswählen** → Hinzufügen (Reihenname, Reihenwerte) → Horizontale Achsenbeschriftung bearbeiten → Diagrammentwurf → Element hinzufügen.
- ① **Säule** Umsatz/Kategorie ② **Kreis oder Balken** Menge/Kategorie ③ **gestapelte Säule** Netto + Rabatt.
- Blätter: **Rohdaten · Bereinigt · Auswertung · Diagramme · Datenqualität**. Ausführlich: `Spick/04_Praxis_Excel.md`.

[↑ Inhalt](#a--inhalt-nach-lernziel)

### 10D Datenqualität-Doku und Prompt-Log
- Tabelle: **Nr. · Problem · betroffene Datensätze · Qualitätsmerkmal · Massnahme/Entscheidung** + 2 Sätze zur Berechnung.
- KI erlaubt → **Prompt-Log**: Uhrzeit · Wofür · Prompt wörtlich · was übernommen/angepasst. Vorlage: `Spick/06_Prompt_Log_Vorlage.md`.
- Häufige Fehler: Kategorie = 0 → Name anders / Zahl als Text · #NAME? → Komma statt Semikolon · Summe zu hoch → Ausreisser/Duplikate · Ctrl+H ersetzt Überschrift mit → nur Daten markieren.

