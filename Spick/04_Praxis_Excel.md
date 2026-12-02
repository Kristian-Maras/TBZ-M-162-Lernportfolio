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
