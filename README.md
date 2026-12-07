# TBZ-M-162-Lernportfolio

Lernportfolio, Spick und Nachschlagewerk für **M162 Daten analysieren und modellieren – LB1**.
Kopie der LB1-Unterlagen aus dem TBZ-Repo [ch-tbz-it/Stud/m162](https://gitlab.com/ch-tbz-it/Stud/m162) (Branch KES), plus eigener Spick.

> ## 👉 [**00_SPICK.md – hier starten**](00_SPICK.md)
> Inhaltsverzeichnis nach Lernziel, Stichwort A–Z und Fragetyp, kurze Abschnitte zu allen 8 Lernzielen + Praxis.

## Schnellzugriff in der Prüfung

| Ich suche … | Datei |
|---|---|
| **schnelle Antwort (zuerst hier!)** | [`Spick/00_KURZSPICK.md`](Spick/00_KURZSPICK.md) |
| **irgendein Stichwort (Ctrl+F)** | [`ALLES_THEORIE.md`](ALLES_THEORIE.md) – alles in einer Datei |
| Theorie zusammengefasst, nach Lernzielen | [`Spick/01_Theorie_Spick.md`](Spick/01_Theorie_Spick.md) |
| eine Prüfungsfrage mit Antwort | [`Spick/02_Fragen_und_Antworten.md`](Spick/02_Fragen_und_Antworten.md) |
| Lösung zu einem Auftrag | [`Spick/03_Auftraege_Loesungen.md`](Spick/03_Auftraege_Loesungen.md) |
| Praxisteil Excel Schritt für Schritt | [`Spick/04_Praxis_Excel.md`](Spick/04_Praxis_Excel.md) |
| Prompt-Log für den Praxisteil | [`Spick/06_Prompt_Log_Vorlage.md`](Spick/06_Prompt_Log_Vorlage.md) |
| 10 Probeprüfungen mit Lösungen | [`Spick/05_Probepruefungen.md`](Spick/05_Probepruefungen.md) |
| Übungsdaten und Musterlösungen | [`Spick/Uebungen/`](Spick/Uebungen/) |
| Original-README des TBZ-Repos | [`README_Original.md`](README_Original.md) |

## LB1 – 07.12.2026, 13:25 Uhr

- **20 Min Theorie**: 8 Fragen, K-Prim (0 Fehler = 1 P., 1 Fehler = ½ P.). Vorgehen: Stichwort aus der Aussage → `00_KURZSPICK.md` oder Ctrl+F in `ALLES_THEORIE.md`.
- **75 Min Praxis**: CSV/JSON importieren → bereinigen → pro Kategorie auswerten → 3 Diagramme → Datenqualität dokumentieren. Anleitung: `04_Praxis_Excel.md`. KI nur mit **Prompt-Log** (`06_Prompt_Log_Vorlage.md`).
- Moodle mit Safe Exam Browser, Login vorname.nachname.tbz + Intranet-Passwort.

## Lernziele LB1

**Theorie-Teil**
- Strukturierte und unstrukturierte Daten → [Spick §1](Spick/01_Theorie_Spick.md#1-strukturierte-und-unstrukturierte-daten) · [Original](Daten_Formate/StrukturierteDaten.md)
- Merkmalstypen und Skalentypen → [Spick §3](Spick/01_Theorie_Spick.md#3-merkmalstypen-und-skalentypen) · [Original](Daten_Formate/Merkmalstypen_Skalentypen.md)
- Datentypen → [Spick §4](Spick/01_Theorie_Spick.md#4-datentypen) · [Original](Daten_Formate/Datentypen.md)
- Datenstrukturen → [Spick §5](Spick/01_Theorie_Spick.md#5-datenstrukturen) · [Original](Daten_Formate/Datenstrukturen.md)
- Zeichencodierung → [Spick §6](Spick/01_Theorie_Spick.md#6-zeichencodierung) · [Original](Daten_Formate/Zeichencodierung.md)
- Datensicherheit vs. Datenschutz, Profilbildung → [Spick §7](Spick/01_Theorie_Spick.md#7-datensicherheit-und-datenschutz-profilbildung) · [Original](Zusatz/Theorie_DatensicherheitDatenschutz.md)
- JSON → [Spick §8](Spick/01_Theorie_Spick.md#8-json) · [Original](Daten_Formate/Json.md)
- Diagrammtypen (Arten und Einsatzgebiete) → [Spick §9](Spick/01_Theorie_Spick.md#9-diagrammtypen-arten-und-einsatzgebiete) · [Original](Auswertungen_Excel/Diagrammtypen.md)

**Praxis-Teil**
- Import von Daten (CSV oder JSON) ins Excel → [Spick Praxis](Spick/04_Praxis_Excel.md#1-rohdaten-importieren) · [Original](Auswertungen_Excel/Excel-txt-import.md)
- Bereinigung der importierten Daten (Datenqualität) → [Spick Praxis](Spick/04_Praxis_Excel.md#2-bereinigen-blatt-bereinigt) · [Original](Zusatz/Theorie_Datenqualität.md)
- Erstellen von Diagrammen (Auswertung mit Excel) → [Spick Praxis](Spick/04_Praxis_Excel.md#5-diagramme-blatt-diagramme) · [Original](Auswertungen_Excel/Diagramme-Erstellen.md)

## Ordnerstruktur

```
ALLES_THEORIE.md          alles in einer Datei (Ctrl+F)
Spick/                    eigener Spick, Fragen & Antworten, Lösungen, Praxis, Übungen
Daten_Formate/            Original: Theorie Daten und Formate + Aufträge + Bilder
Auswertungen_Excel/       Original: Excel-Import, Diagramme + Aufträge + Bilder
Zusatz/                   Original: Datenqualität, Datensicherheit/Datenschutz, Open Data
x_res/                    Original: Logos und Bilder
original_holen.ps1        lädt die Originaldateien von GitLab und baut ALLES_THEORIE.md
```

## Original-Dateien laden / aktualisieren

Im Repo-Ordner in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\original_holen.ps1
git add -A
git commit -m "M162 LB1: Original-Unterlagen und Spick"
git push
```
