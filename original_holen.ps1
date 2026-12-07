# ============================================================
#  original_holen.ps1
#  1) Laedt das Original-Repo M162 (Branch KES, nur LB1-Stoff)
#     1:1 von GitLab in diesen Ordner (gleiche Ordnerstruktur).
#  2) Baut ALLES_THEORIE.md neu: Spick + alle Original-Theorieseiten
#     in EINER Datei (fuer Ctrl+F).
#
#  Ausfuehren im Repo-Ordner:
#     powershell -ExecutionPolicy Bypass -File .\original_holen.ps1
#  Darf beliebig oft ausgefuehrt werden.
# ============================================================
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$root = $PSScriptRoot
$base = 'https://gitlab.com/ch-tbz-it/Stud/m162/-/raw/KES/'

$files = @(
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeI.md',
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeII.md',
    'Auswertungen_Excel/Aufträge/Auftrag_FragebogenAuswertung.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Import.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Import/Fragebogen.txt',
    'Auswertungen_Excel/Aufträge/Auftrag_Import/Mannschaft.txt',
    'Auswertungen_Excel/Aufträge/Auftrag_Import/Partei.txt',
    'Auswertungen_Excel/Aufträge/Auftrag_Konsumentenpreise.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Modulnoten.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Modulnoten/Auftrag_Modulnoten_Noten.txt',
    'Auswertungen_Excel/Diagramme-Erstellen.md',
    'Auswertungen_Excel/Diagrammtypen.md',
    'Auswertungen_Excel/Excel-txt-import.md',
    'Auswertungen_Excel/diagramme-probleme.md',
    'Daten_Formate/Aufträge/Aufgabe4_a.html',
    'Daten_Formate/Aufträge/Aufgabe4_b.html',
    'Daten_Formate/Aufträge/Auftrag_Datenstrukturen.md',
    'Daten_Formate/Aufträge/Auftrag_Datentypen.md',
    'Daten_Formate/Aufträge/Auftrag_Fragebogen.md',
    'Daten_Formate/Aufträge/Auftrag_JSON_Adressdaten.md',
    'Daten_Formate/Aufträge/Auftrag_JSON_Steckbrief.md',
    'Daten_Formate/Aufträge/Auftrag_OpenData.md',
    'Daten_Formate/Aufträge/Auftrag_Steckbrief.md',
    'Daten_Formate/Aufträge/Auftrag_Suchmaschinen.md',
    'Daten_Formate/Dateiformate.md',
    'Daten_Formate/Datenstrukturen.md',
    'Daten_Formate/Datentypen.md',
    'Daten_Formate/Json.md',
    'Daten_Formate/Merkmalstypen_Skalentypen.md',
    'Daten_Formate/OpenData.md',
    'Daten_Formate/StrukturierteDaten.md',
    'Daten_Formate/Zeichencodierung.md',
    'README.md',
    'Zusatz/Auftrag_OpenData.md',
    'Zusatz/Dateiformate.md',
    'Zusatz/OpenData.md',
    'Zusatz/Theorie_Datenqualität.md',
    'Zusatz/Theorie_DatensicherheitDatenschutz.md',
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeII_Quelle.xlsx',
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeI_Quelle.xlsx',
    'Auswertungen_Excel/Aufträge/Auftrag_Import/Auftrag_DiagrammeI_Quelle.xlsx',
    'Auswertungen_Excel/Aufträge/Auftrag_Modulnoten/Noten-struktur-resultat.png',
    'Auswertungen_Excel/Aufträge/Auftrag_Modulnoten/noten-struktur.png',
    'Auswertungen_Excel/Aufträge/Challenge Ryffel.png',
    'Auswertungen_Excel/Aufträge/Challenge Ryffel.xlsx',
    'Auswertungen_Excel/Aufträge/Linien-XY.xlsx',
    'Auswertungen_Excel/Aufträge/Säulen gestapelt 100.xlsx',
    'Auswertungen_Excel/Diagramme-Erstellen LE.xlsx',
    'Auswertungen_Excel/Diagramme-Erstellen.xlsx',
    'Auswertungen_Excel/ExampleCharts-Template.xlsx',
    'Auswertungen_Excel/x_res/Balkendiagramm.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_1.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_2.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_3.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_4.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_5.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_6.png',
    'Auswertungen_Excel/x_res/Diagrammerstellen_7.png',
    'Auswertungen_Excel/x_res/Liniendiagramm.png',
    'Auswertungen_Excel/x_res/SaulenBalkendiagramm.png',
    'Auswertungen_Excel/x_res/Saulendiagramm.png',
    'Auswertungen_Excel/x_res/absicht-oder-luege.png',
    'Auswertungen_Excel/x_res/bezeichnungen.png',
    'Auswertungen_Excel/x_res/diagramm.png',
    'Auswertungen_Excel/x_res/excel_import_txt_1.png',
    'Auswertungen_Excel/x_res/excel_import_txt_2.png',
    'Auswertungen_Excel/x_res/excel_import_txt_3.png',
    'Auswertungen_Excel/x_res/kuchendiagramm.png',
    'Daten_Formate/Aufträge/Verbraucherpreisindex-Quelle.xlsx',
    'Daten_Formate/Präsentationen/Merkmale_Skalen.pptx',
    'Daten_Formate/Präsentationen/Strukturierte_Unstrukturierte_Daten.pptx',
    'Daten_Formate/images/Datentypen.jpg',
    'Daten_Formate/images/HeapStack.png',
    'Daten_Formate/images/PfeilRechts.png',
    'Daten_Formate/images/Scharfes_S.png',
    'Daten_Formate/images/Skalenniveaus.jpg',
    'Daten_Formate/images/Smiley.png',
    'Daten_Formate/images/array-example.png',
    'Daten_Formate/images/asciibasic.gif',
    'Daten_Formate/images/graph.png',
    'Daten_Formate/images/hash.png',
    'Daten_Formate/images/heap.png',
    'Daten_Formate/images/priority.png',
    'Daten_Formate/images/queue.png',
    'Daten_Formate/images/stapelspeicher.png',
    'Daten_Formate/images/tree.png',
    'Daten_Formate/images/verkettete_liste_knoten.jpg',
    'm162-themen-uebersicht.png',
    'x_res/Buch.png',
    'x_res/Hinweis.png',
    'x_res/KI-Tutor.png',
    'x_res/UC.jpg',
    'x_res/m162_picto.jpg',
    'x_res/tbz_logo.png'
)

$ok = 0; $fail = @()
foreach ($f in $files) {
    $target = $f
    if ($f -eq 'README.md') { $target = 'README_Original.md' }
    $dest = Join-Path $root ($target -replace '/', '\')
    $dir  = Split-Path $dest -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    $url = $base + (($f -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/')
    try {
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
        $ok++
        Write-Host "OK    $target"
    } catch {
        $fail += $f
        Write-Host "FEHLER $f" -ForegroundColor Red
    }
}
Write-Host ""
Write-Host "$ok von $($files.Count) Dateien geladen." -ForegroundColor Green
if ($fail.Count -gt 0) { Write-Host "Nicht geladen: $($fail -join ', ')" -ForegroundColor Red }

# ---------- ALLES_THEORIE.md zusammenbauen ----------
$utf8 = New-Object System.Text.UTF8Encoding($false)
$spick = @('00_SPICK.md','Spick\00_KURZSPICK.md','Spick\01_Theorie_Spick.md','Spick\02_Fragen_und_Antworten.md','Spick\03_Auftraege_Loesungen.md','Spick\04_Praxis_Excel.md','Spick\05_Probepruefungen.md')
$theorie = @(
    'Daten_Formate/StrukturierteDaten.md',
    'Daten_Formate/Dateiformate.md',
    'Daten_Formate/Merkmalstypen_Skalentypen.md',
    'Daten_Formate/Datentypen.md',
    'Daten_Formate/Datenstrukturen.md',
    'Daten_Formate/Zeichencodierung.md',
    'Zusatz/Theorie_DatensicherheitDatenschutz.md',
    'Daten_Formate/Json.md',
    'Daten_Formate/OpenData.md',
    'Zusatz/Theorie_Datenqualität.md',
    'Auswertungen_Excel/Excel-txt-import.md',
    'Auswertungen_Excel/Diagrammtypen.md',
    'Auswertungen_Excel/Diagramme-Erstellen.md',
    'Auswertungen_Excel/diagramme-probleme.md'
)
$auftraege = @(
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeI.md',
    'Auswertungen_Excel/Aufträge/Auftrag_DiagrammeII.md',
    'Auswertungen_Excel/Aufträge/Auftrag_FragebogenAuswertung.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Import.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Konsumentenpreise.md',
    'Auswertungen_Excel/Aufträge/Auftrag_Modulnoten.md',
    'Daten_Formate/Aufträge/Auftrag_Datenstrukturen.md',
    'Daten_Formate/Aufträge/Auftrag_Datentypen.md',
    'Daten_Formate/Aufträge/Auftrag_Fragebogen.md',
    'Daten_Formate/Aufträge/Auftrag_JSON_Adressdaten.md',
    'Daten_Formate/Aufträge/Auftrag_JSON_Steckbrief.md',
    'Daten_Formate/Aufträge/Auftrag_OpenData.md',
    'Daten_Formate/Aufträge/Auftrag_Steckbrief.md',
    'Daten_Formate/Aufträge/Auftrag_Suchmaschinen.md'
)
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('# M162 LB1 - ALLES IN EINER DATEI (Ctrl+F)')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('> Teil A: Spick (Zusammenfassung, Fragen und Antworten, Loesungen, Praxis). Teil B: alle Original-Theorieseiten aus dem GitLab-Repo. Teil C: alle Original-Auftraege.')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('# TEIL A - SPICK')
foreach ($s in $spick) {
    $p = Join-Path $root $s
    if (Test-Path $p) { [void]$sb.AppendLine(''); [void]$sb.AppendLine('---'); [void]$sb.AppendLine(''); [void]$sb.AppendLine([IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)) }
}
[void]$sb.AppendLine(''); [void]$sb.AppendLine('# TEIL B - ORIGINAL-THEORIE (GitLab m162, Branch KES)')
foreach ($t in $theorie) {
    $p = Join-Path $root ($t -replace '/', '\')
    if (Test-Path $p) { [void]$sb.AppendLine(''); [void]$sb.AppendLine('---'); [void]$sb.AppendLine(''); [void]$sb.AppendLine("<!-- Quelle: $t -->"); [void]$sb.AppendLine([IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)) }
}
[void]$sb.AppendLine(''); [void]$sb.AppendLine('# TEIL C - ORIGINAL-AUFTRAEGE')
foreach ($t in $auftraege) {
    $p = Join-Path $root ($t -replace '/', '\')
    if (Test-Path $p) { [void]$sb.AppendLine(''); [void]$sb.AppendLine('---'); [void]$sb.AppendLine(''); [void]$sb.AppendLine("<!-- Quelle: $t -->"); [void]$sb.AppendLine([IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)) }
}
[IO.File]::WriteAllText((Join-Path $root 'ALLES_THEORIE.md'), $sb.ToString(), $utf8)
Write-Host "ALLES_THEORIE.md neu erstellt." -ForegroundColor Green
