# Sylt Werkbuch 2 — Umstieg auf den neuen Kern und das Steuerhaus

**Stand: 09.12.2026, Entwurf 13: U2a abgenommen (18:01), F25 A entschieden und gebaut; U2b freigegeben und begonnen mit Befund, Zuschnitt und den Fragen F26–F31. Für U2b ist noch nichts gebaut** (Abschnitt 9, U2).

- **F25 A:** Der Ausweich über Geofabrik schreibt Flächen mit Löchern jetzt als Multipolygon, mit echten Nummern und dem Datum des Auszugs. Nachlauf `tools\lauf_U2a2.cmd` (ohne Netz, rund 4 min) steht aus.
- **Befund U2b:** Der neue Kern kennt das Land nur als Hallig: acht Klassen (Watt, Sand, Fenne, Salzwiese, Deich, Warft, Wasser, Deckwerk), Gras nach diesen Klassen, sechs Gehölzarten der Hallig. Düne, Heide, Kliff und Geest fehlen.
- **Vorschlag:** Klassen von Sylt per Rezept in den Kern (Hooge bleibt bei acht); U2b = Klassen, Luftbild, Häuser, Gestalt, Gehölz; Brandungskanten nach U5, Zonen nach U4.

**Entwurf 12 (09.12.2026):** Lauf U2a (17:32–17:49) ausgewertet. Gelände, Bauwerke, Rauheit und die Gitterkette G0–G3 sind gebacken; alle 13 Prüfsteine von `U2Profile` halten. U2a stand zur Abnahme, mit zwei Abweichungen (Abschnitt 9, U2).

- **Gelände:** Kante und Fuß des Kliffs stimmen an allen 3 074 Stellen auf den Zentimeter mit v1.0; Wasserlinie −28 / −35 / +32 m, Tiefe und Naht in den Grenzen.
- **Abweichung 1:** `U2Profile` startete auf dem Ryzen nicht (das `java` im Pfad hat keinen Übersetzer). Geprüft hat Claude auf Kopien der gebackenen Kacheln; der Lauf nimmt künftig die übersetzte Klasse.
- **Abweichung 2:** OpenStreetMap kam nicht vom Overpass-Dienst (HTTP 502 an allen drei Adressen), sondern aus dem Auszug von Geofabrik über GDAL. Dieser Ausweich im Kartenwerkzeug stammt nicht von Claude. Für U2a gleichwertig; vor U2b ist eine Schwäche zu beheben (Löcher in Flächen werden gefüllt).

**Entwurf 11 (09.12.2026):** Lauf U2a (16:24–16:30) brach in Schritt 1 ab – der Overpass-Dienst lieferte OpenStreetMap viermal nur zum Teil. Gebacken ist nichts. Das Kartenwerkzeug holt die Szene jetzt in neun Teilen; `tools\lauf_U2a.cmd` war noch einmal zu starten (Abschnitt 9, U2).

- **Ursache:** `IncompleteRead` bei `overpass-api.de`, vier Versuche in 5,5 Minuten; angekommen sind je rund 3 MB. Hooges Szene (34 MB) ging am 11.11. in einem Stück; Sylt mit Westerland ist größer.
- **Berichtigt (nur Sylts Kopie):** `osm_szene` holt Gebiete `sylt_*` in 3 × 3 Teilen, gepackt, mit zweitem Server und Prüfung jeder Antwort; fertige Teile bleiben liegen, ein neuer Start setzt fort.
- **Nicht geprüft:** ob die echten Dienste jetzt liefern – von Claudes Umgebung und vom Arbeitsordner aus sind sie nicht erreichbar.

**Entwurf 10 (09.12.2026):** F19–F24 entschieden (alle A); U2a gebaut – Rezept, Kartenwerkzeug, Prüfprogramm, zwei Läufe. Gebacken ist noch nichts: der Lauf `tools\lauf_U2a.cmd` auf dem Ryzen stand aus (Abschnitt 9, U2).

- **Neu in Sylt:** `gebiet/Sylt.rezept`, `tools/kartenmaterial/kartenmaterial.py` (Kopie mit `sylt_szene`, `sylt_kern`), `tools/U2Profile.java`, `tools/lauf_U2a.cmd`, `tools/lauf_U2_era5.cmd`.
- **Bei Claude geprüft:** Die Aufbereitung liest das Rezept (74 Schlüssel), die Kette schachtelt (Verhältnisse 5, 10, 10). `U2Profile` lief gegen Hooges Stufe 10 m über Sylt: Wasserlinie und Tiefe treffen v1.0.
- **Nicht geprüft:** der Abruf bei OpenStreetMap und beim Climate Data Store, das Backen selbst, die Stufe 1 m von Sylt – also auch die Grenzen an Kante und Fuß.

**Entwurf 9 (09.12.2026):** U1 abgenommen (16:07); U2 freigegeben und begonnen mit Befund und Vorschlag zum Zuschnitt; F19–F24 gestellt.

- **Befund U2:** Für G0 bis G2 und den Grund liegt alles in `D:\Daten\HalligHooge`, für das Land in `D:\Daten\Sylt`. Es fehlen OpenStreetMap für Sylt, ein Wettermonat für den Sommerabend und die Blätter der DTK5.
- **Vorschlag:** G3 14 × 17 km um den Weststrand (700 × 850 Zellen), G4 2 × 2 km am hohen Kliff, G0 bis G2 mit Hooges Zahlen neu gebacken.
- **Risiko:** Das Kliff liegt nur 5 km vom Nordrand von Hooges G2.

**Entwurf 8 (09.12.2026):** Nachlauf U1b ausgewertet, alle Prüfsteine von U1 halten; U1 stand zur Abnahme (Abschnitt 9, U1).

- **Es hält (Ryzen, im laufenden Bild):** mit HUD an 6 Kacheln im Bild, mit `einblendung.start = aus` beim ersten und beim zweiten Start 0; die Auswahl Uhr und Kompass bleibt; die Menüprobe (neun Schritte) zweimal im laufenden Bild; 55,5, 54,6 und 54,4 Bilder/s.
- **Als Nächstes (braucht die Freigabe):** Abnahme U1; dann U2 (Gebiet). U2 beginnt mit dem Zuschnitt von G3 und G4 als Vorschlag mit Zahlen, bevor gebacken wird.

**Entwurf 7 (09.12.2026):** Lauf U1 ausgewertet, Sichtprüfung bestanden („passt“). Ein Nachweis fehlte noch: HUD aus im laufenden Bild (Abschnitt 9, U1).

- **Es hält (Ryzen):** Bau von Renderer, Steuerhaus, HalligHooge und Abbild; `SoundscapeCheck` „Alles in Ordnung.“; `SteuerhausCheck` 103 Prüfsteine, darunter U1-1, U1-2, Befehl auf F10 und die Importregel; in der App zweimal Prüfstein U1-3 (neun Schritte) und dreimal Prüfstein 6 mit den neuen Namen: erster Start mit Probe-Manifest Menüleiste zu und Hauptschalter aus, zweiter Start wieder aus mit der Auswahl Uhr und Kompass. Sylt: `ant pruefung` 267 von 268, übrig nur die Uwe-Düne.
- **Fehler von Claude im Lauf:** Die drei Proben liefen 20 s, das Szenario braucht aber rund 28 s bis zum ersten Bild. Gemessen wurde also ohne Bild („kein Szenario, 0 Bilder/s“, Exit 2). Die Zustände stimmen, aber „keine Kachel im Bild“ ist damit nicht nachgewiesen, und die Menüprobe lief ohne laufendes Bild.
- **Sichtprüfung durch Daniel (15:59):** F10, Griff, Alt, F11 und Neustart in HalligHooge: passt.

**Entwurf 6 (09.12.2026):** U1 gebaut und in Claudes Umgebung geprüft; der Lauf auf dem Ryzen und die Sichtprüfung standen aus.

- **Gebaut (Steuerhaus):** `ui/Hauptfenster.java` (Menüleiste klappt, Alt), neu `ui/Menuegriff.java`, `buehne/Szenenapp.java` (Befehl auf F10, `einblendung.start`, `einblendung.umfang`, `--menueprobe`, neue Namen für `--erwarte`), `buehne/Einblendungen.java` (`sondenAn`), `demo/SteuerhausCheck.java` (Teil 6a2), README. **Renderer:** `soundscape/demo/SoundscapeCheck.java` (die Küste zählt 9).
- **Es hält (bei Claude, mit javac 21 und einem virtuellen Bildschirm):** Steuerhaus übersetzt gegen das Renderer.jar vom 07.12.; 19 Schritte im Fenster mit echten Tastendrücken (F10, Alt, Alt+K, Alt gehalten, Griff, Kinoblick, Merken); die vier neuen Prüfsteine ohne Fenster; Importregel 0 Verstöße in 136 Dateien; `SoundscapeCheck` „Alles in Ordnung.“
- **Nicht geprüft:** alles mit der Vulkan-Fläche – ob die Leinwand das Klappen verträgt, ob Alt bei Fokus auf der Leinwand ankommt, die Einblendungen im Bild. Das macht der Lauf U1 in HalligHooge.
- **Abweichung vom Plan:** neuer Schlüssel `einblendung.umfang` (Abschnitt 5.2), damit Hooge ohne neue Schlüssel wirklich unverändert bleibt.

**Entwurf 5 (09.12.2026):** U0 abgenommen (15:18), mit zwei bekannten Abweichungen in `ant pruefung`; U1 freigegeben. Entschieden dazu: `SoundscapeCheck` im Renderer wird mit dem Bau zu U1 berichtigt. Commits macht Daniel selbst; der Stand von U0 liegt als `d8dc0e7` (09.12., 15:14) auf `main`.

**Entwurf 4 (09.12.2026):** Nachlauf U0b ausgewertet; U0 stand zur Abnahme (Abschnitt 9, U0).

- **Es hält:** Das Jar vom 07.12. ändert an v1.0 weder das Bild noch das Tempo. Vier Bildpaare mit altem und neuem Jar gleichen sich bis auf 2 von 255 Stufen; Bilder/s 70 gegen 69, 48 gegen 46, 43 gegen 44. `ant startdaten` hat die Startdaten erneuert; die Prüfung des Klangs nach Namen hält.
- **Es hält nicht:** `ant pruefung` endet mit 2 Fehlern von 268. Beide liegen nicht an U0: (1) „Uwe-Düne: Brandung fern“ fällt seit den Änderungen an der Nahbrandung vom 29.10. durch, auch mit dem alten Jar; (2) `SoundscapeCheck` im Renderer erwartet 7 Klänge der Küste, seit HalligHooge S10d sind es 9.
- **Entschieden:** `lib/*` ist aus dem Git-Index von Sylt genommen (wie in HalligHooge); noch nicht committet.
- **Als Nächstes (braucht die Freigabe):** Abnahme U0 mit den zwei Abweichungen; ob Claude `SoundscapeCheck` im Renderer mit U1 berichtigt.

**Entwurf 3 (09.12.2026):** Lauf U0 ausgewertet. v1.0 baut, startet ohne Fenster und zeichnet mit dem heutigen Jar; `ant pruefung` fiel durch, zwei Ursachen sind gefunden und behoben; ein Nachlauf (`tools\lauf_U0b.cmd`) steht aus** (Abschnitt 9, U0).

- **Es hält:** Bau (7 s), CoreCheck (125 Prüfsteine), GpuCheck (38 Prüfsteine, Radeon, Vulkan 1.4.315), zehn Bilder aus v1.0, drei Starts von HalligHooge.
- **Durchgefallen:** `ant pruefung` (Exit 1). Ursache 1: `Soundscape.PARTS` hat 18 statt 16 Teile, die Prüfung las „Ereignisse“ an fester Stelle 14 – behoben in `test/…/Pruefung.java` (nach Namen). Ursache 2: Die Pakete haben 41 Presetwerte mehr (997 statt 956), `db/sql/04_startdaten.sql` ist veraltet – `ant startdaten` im Nachlauf.
- **Offen:** ob die Prüfung danach ganz durchläuft; warum im Bild der Sturmflut das helle Band der Brandung am Horizont fehlt (Jar oder Stufe); ob das neue Jar v1.0 langsamer macht. Alles drei klärt der Nachlauf, der altes und neues Jar unter gleichen Bedingungen vergleicht.
- **Neuer Befund zur Leistung:** HalligHooge hält mit Seegang rund 27 bis 33 Bilder/s im Fenster 1115 × 702; v1.0 hält auf Mittel in Full HD 38 bis 72 (Abschnitt 10).

**Entwurf 2 (09.12.2026):** U0 freigegeben, erster Teil getan; der Lauf auf dem Ryzen stand aus.

- **Gebaut:** `lib/` und Klassenpfad von Sylt (Renderer.jar vom 07.12., Steuerhaus.jar, LWJGL), Ant-Ziel `jars`, `tools/lauf_U0.cmd`.
- **Es hält:** Sylt klassisch übersetzt gegen das heutige `Renderer.jar` ohne einen Fehler; `check-packages` meldet alle 26 Packages; die Quellen des Steuerhauses übersetzen gegen dasselbe Jar.
- **Offen:** alles, was auf dem Ryzen laufen muss – Start von v1.0, `ant pruefung`, CoreCheck, GpuCheck, Vergleichsbilder, Ausgangswerte von HalligHooge. Das macht `tools\lauf_U0.cmd` (rund 20 min).
- **Neuer Befund:** Dem neuen Himmel fehlen Sterne, Milchstraße, Planeten und Regenbogen; neue Bildmodule werden in `lauf.Buehne` von Hand eingereiht; Git verfolgt `lib/` in Sylt, das neue Jar hat 84 MB (Abschnitt 11).

**Entwurf 1 (09.12.2026):** Werkbuch angelegt aus `SYLT_STEUERHAUS_PROMPT.md`. Die Fragen F1–F18 sind entschieden (alle A).

- **Entschieden heute:** Weg 2 in Stufen (E1), Menüleiste und Bedienfeld wegklappbar (E2), HUD bei jedem Start aus (E3), F1–F18 alle A.
- **Geprüft heute:** Ausgangslage der vier Projekte, Bestandsaufnahme nach READMEs und Klassenlisten (Abschnitt 4), Vorlage HalligHooge.
- **Nicht geprüft (Entwurf 1):** kein Bau, kein Lauf, kein Bild. Alles, was in Abschnitt 4 „zu prüfen“ heißt, klärt U0.

Das Werkbuch von v1.0 (Artefakt „Sylt Werkbuch“) bleibt, wie es ist. Dieses hier beginnt neu und zählt die Stufen U0 bis U12.

---

## 1. Auftrag und Leitidee

Sylt v1.0 ist eine eigene Anwendung auf JOGL/OpenGL 4.3. **Sylt 2 ist eine Szenen-App:** ein Manifest, eine Szenendatei und eine Hauptklasse mit einem Aufruf. Das Bild und die Physik kommen aus `com.dan.lauf` im Renderer (Vulkan 1.3), Fenster und Bedienung aus dem Steuerhaus.

Leitidee: **Sylt bringt dem neuen Kern das Kliff.** Brandung, Seegang, Tide, Flugsand, Wetter, Häuser und Bewuchs gibt es dort schon; was fehlt, ist die steile Wand aus Lockergestein, die unterspült wird und abbricht, dazu die Leuchtfeuer und das Leben am Strand. Diese Module entstehen im Renderer und stehen danach jeder Szenen-App offen.

Am Ende zeigt Sylt 2 alles, was v1.0 zeigt, und dazu, was der Kern mitbringt: Zu Fuß, Startseite und Atlas, Gezeitenkalender, Sonden, Video und Standbild 4K, Vergleich.

## 2. Entscheidungen

### 2.1 Vor dem Werkbuch (09.12.2026)

| Nr. | Entscheidung |
|---|---|
| E1 | Weg 2 in Stufen: ganz auf den neuen Kern. Keine Steuerhaus-Hülle um das alte GL-Bild. |
| E2 | Menüleiste **und** Bedienfeld sind wegklappbar. |
| E3 | Das HUD ist bei **jedem** Start aus; die Auswahl der Teile bleibt gemerkt. |
| E4 | Freigegeben: `Sylt`, `Renderer`, `Steuerhaus`, `HalligHooge`, `D:\Daten\Sylt`. |

### 2.2 Fragen F1–F18 (09.12.2026: alle A)

| Nr. | Frage | Entschieden |
|---|---|---|
| F1 | Form des Werkbuchs | diese Datei, `docs/claude/SYLT_WERKBUCH_2.md` |
| F2 | Verbleib von v1.0 | bleibt als „Sylt klassisch“ (`SyltApp`, eigenes Ant-Ziel) bis zur Abnahme von v2.0 |
| F3 | Taste der Menüleiste | F10 |
| F4 | Eingeklappte Leiste | schmaler Griff; Alt blendet sie vorübergehend ein |
| F5 | Erster Start von Sylt | Menüleiste offen, Arbeitsbereich „Betrachten“ |
| F6 | Umfang von „HUD aus“ | alle Einblendungen samt Ortsnamen, Sondenmarken und Ortstafeln; Hinweise und Untertitel im Kino bleiben |
| F7 | Zeile in der Titelleiste (Zeit, Pegel) | bleibt immer |
| F8 | Gitterkette | G0–G2 wie Hooge, neues G3 um den Weststrand, G4 über dem Kern |
| F9 | Ort der gebackenen Daten | `${daten}` wie in Hooge, einstellbar unter „Datei › Ort der Daten“ |
| F10 | Ort der neuen Module | im Renderer |
| F11 | Kliff im Bild | eigenes Netz für die Wand über dem Höhenfeld |
| F12 | Szenarien | Sommerabend, Sturmflut Xaver 5.12.2013, live; dazu Gewitter und Seenebel als Wetter über dem ruhigen Lauf |
| F13 | Brandung | phasenaufgelöst im Fenster am Blick, draußen spektral |
| F14 | Zu Fuß | ja, mit Treppe und Bohlenweg als Wegen |
| F15 | Schiffe und Tonnen vor Sylt | nein |
| F16 | Thema | Nautik |
| F17 | Datenbank | Schema SYLT bleibt, Tabellen werden ergänzt |
| F18 | Rückfluss | Hooge bekommt Menü und HUD, das Kliff-Modul nicht |

### 2.3 Von Claude gesetzt (änderbar, bis die Stufe beginnt)

| Was | Gesetzt [G] |
|---|---|
| Neue Hauptklasse | `com.dan.sylt.Sylt`; v1.0 bleibt `com.dan.sylt.app.SyltApp` |
| Szenen-Dateien | `src/szenen/Sylt.steuerhaus`, `Sylt.szenen`; Rezept `gebiet/Sylt.rezept` |
| Läufe auf dem Ryzen | `tools/lauf_U<n>.cmd`, Ergebnis nach `docs/status/` (Abschnitt 8, Regel 8) |
| Jars holen | neues Ant-Ziel `jars` (nur Sylt); das Ziel `renderer` bleibt, wie es ist, weil es auch nach Lighthouse und Thunder kopiert |
| Fassung | v2.0 mit U12; Zwischenstände 2.0-U<n> im Manifest (`app.version`) |

## 3. Ausgangslage (geprüft am 09.12.2026)

Ausführlich im Prompt, Abschnitt 3. Hier, was den Plan trägt:

| Projekt | Stand |
|---|---|
| **Sylt v1.0** (28.10.2026) | JOGL; `SyltApp`, `ControlPanel` (1 424 Zeilen), keine Menüleiste; HUD über Taste H; `run.jvmargs=-Xmx6g`; `lib/Renderer.jar` vom 28.10. (6,8 MB); Daten in eigenen Formaten unter `daten/` |
| **Renderer** (07.12.2026) | Schichten `core` → `core.gpu` → `physics`/`render` → `lauf`, daneben `aufbereitung`; `dist/Renderer.jar` 84 MB; Element-Pakete liegen weiter daneben (Kern Java, Bild JOGL) |
| **Steuerhaus** (06.12.2026) | nur `buehne` kennt `com.dan.lauf`; Docks klappen (F2, F3, F4); Menüleiste verschwindet nur mit F11; Einblendungen ab Werk an |
| **HalligHooge** | eine Hauptklasse, `Hooge.steuerhaus`, `Hooge.szenen` (654 Zeilen), `gebiet/Hooge.rezept` (170 Zeilen), Gebiet 2,8 GB; `run.jvmargs=-Xmx12g --enable-native-access=ALL-UNNAMED -Dorg.lwjgl.system.stackSize=256`; `tools\bauen.cmd` baut Renderer, Steuerhaus, App in dieser Reihenfolge |
| **Rohdaten** | `D:\Daten\Sylt`: DGM1 (369), DOP20 (258), bDOM (258), LOD2 (108 ZIPs). `D:\Daten\HalligHooge` (TrilaWatt, EMODnet, GEBCO, EOT20, ERA5, EasyGSH) ist **noch nicht freigegeben** |

Alle 75 Klassen, die v1.0 aus dem Renderer importiert, gibt es im heutigen Jar noch – geprüft nach Namen, nicht nach Signaturen.

## 4. Bestandsaufnahme

**Beleg** heißt: woran der Stand heute festgemacht ist. „README“ ist noch kein Nachweis am Bild; den liefert U0.

| Sylt v1.0 | Im neuen Kern | Stand | Beleg |
|---|---|---|---|
| Gelände, Luftbild, Klassen | `aufbereitung` (Schritte `gelaende`, `luftbild`, `rauheit`), `render.terrain` | da; Gebiet neu backen | README; `Dgm1` liest die Kacheln aus SH als XYZ |
| Himmel, Sonne, Mond | `render.air`, `core.astro` | da | README |
| Sterne, Milchstraße, Planeten, Regenbogen, grünes Leuchten | nur im Element-Paket `sky` | **fehlt** (U0) | README von `render.air`, Abschnitt Grenzen: „Kein Milchstraßenbild, keine Sterne und Planeten, keine Halos und Regenbögen“ |
| Wolken, Regen, Gewitter, Nebel | `render.wetter` (Wolken, Nebel unter 1 km, Vorhänge, Blitze, Niederschlag), `lauf.Wetterlage` | da; **Seerauch fehlt** (U0: im Renderer kein Treffer; die Lage steht nur in Sylts `wiring.Wetterregie`) | README, Suche |
| See und Seegang | `physics.waves`, `render.seegang`, `render.water` | da | README |
| Brandung, Auflauf, Gischt | `physics.boussinesq`, `physics.swash`, `physics.gischt`, `render.brandung`, `lauf.Auflauf` (Rechteck am Blick, 64 m quer, 128 m längs, Zellen 0,25 m; sucht die Wasserlinie bis 300 m vor dem Auge) | da; **am offenen Sandstrand zu prüfen**. U0: Die Brecherform im Kern ist `surf.BreakerShape` aus Sylt Phase 6, unverändert. Der Auflauf reicht nicht bis zum Riff 500 m vor dem Strand; die Brecher dort sind Sache von U5 | README von `render.brandung`, Konstanten in `Auflauf` |
| Pegel, Windstau, Sturmflut | `physics.tide`, `hydro`, `antrieb`; Szenario „xaver“ gibt es in Hooge | da; Läufe neu | `Hooge.szenen` |
| Flugsand | `physics.aeolian` (Prozessor, Takt 300 s) | Physik da; **Bild fehlt** | README |
| Häuser, Gehölz, Halme | Schritte `gebaeude`, `gehoelz`; `render.bau` (Backstein und Reet), `render.bewuchs` | da; Ortsbild Kampen und Strandhafer zu prüfen | README |
| Kliff: Schichten, Grasnarbe, Hohlkehle, Abbruch | Kerne von `cliff`, `fracture` (Java) | **fehlt** | keine Schicht `physics`/`render` dazu |
| Leuchtturm, Quermarkenfeuer | Kern von `beacon`; `lauf.Lichter` nur für Schiffe und Tonnen | **fehlt** | Kommentar von `Lichter` |
| Möwen, Sanderlinge, Seehund, Galloways, Strandkörbe | Kerne von `flock`, `seal`, `herd`, `beachchair` | **fehlt** | keine Schicht dazu |
| Klang | Steuerhaus `ton` (Klang, Ereignisklang), `lauf.Uferton`, `soundscape` | Grundlage da | Klassenliste |
| Regie, Kino, Fahrten | Steuerhaus `regie`, Kino auf `com.dan.kino` | da; vier Bücher umschreiben | README Steuerhaus |
| Startseite, Atlas | Steuerhaus `atlas`, `tafel` | da; Texte und Karte für Sylt neu | `Hooge.steuerhaus` |
| Datenbank, Chronik | `com.dan.store`; Steuerhaus `chronik`, `messung` | da; Chronik der Abbrüche anpassen | Klassenliste |
| Bedienfeld, HUD, Startbild | Steuerhaus | da, plus Abschnitt 5 | README Steuerhaus |

## 5. Bedienung: Menü und HUD

Beides entsteht **im Projekt Steuerhaus** (Stufe U1). HalligHooge ändert sich nicht, solange sein Manifest die neuen Schlüssel nicht setzt.

### 5.1 Menüleiste wegklappbar

| Punkt | Festlegung |
|---|---|
| Befehl | `ansicht.menue`, „Ansicht › Menüleiste“, Schalter, Taste **F10**; steht in der Befehlspalette (Strg+K) |
| Eingeklappt | ein schmaler Griff am oberen Rand, gemalt wie bei den Docks (10 px hoch, Pfeil nach unten); Klick klappt auf. Offen ist kein Griff zu sehen: Weg klappt die Leiste über F10 oder Ansicht › Menüleiste |
| Alt | allein und kürzer als 0,7 s getippt [G]: blendet die eingeklappte Leiste ein und wählt ihr erstes Menü; noch einmal Alt, Esc oder ein Klick daneben klappt sie wieder zu. Alt mit einer zweiten Taste und AltGr zählen nicht |
| Merken | Einstellungen `menue.offen` |
| Vorgabe | Manifest `menue.start` mit `offen` oder `zu` (ohne Schlüssel: offen). Sylt: `offen` (F5) |
| F11 | unverändert; danach gilt wieder der Zustand von vorher |
| Popups | bleiben schwergewichtig (über der Vulkan-Fläche) |

Das Bedienfeld (F2), der Katalog (F4) und die Zeitleiste (F3) klappen schon. U1 prüft nur, dass ihr Zustand F11 und einen Wechsel des Arbeitsbereichs übersteht.

### 5.2 HUD beim Start aus

| Punkt | Festlegung |
|---|---|
| Schlüssel | Manifest `einblendung.start` mit `aus`, `an` oder `gemerkt` (ohne Schlüssel: `gemerkt`, wie heute). Sylt: `aus` |
| Wirkung von `aus` | Der Hauptschalter (F6, `einblendung.alle`) steht bei jedem Start auf aus, gleich was zuletzt galt |
| Auswahl | Die Teile je Arbeitsbereich (`einblendung.<bereich>`) bleiben gemerkt |
| Anwählen | F6 zeigt die gemerkte Auswahl; ein Teil unter „Ansicht › Einblendungen“ schaltet ihn und den Hauptschalter ein |
| Umfang (F6) | Uhr und Pegel, Kompass, Maßstab, Minikarte, Ortsnamen, Farblegende; mit `einblendung.umfang = alles` (Sylt setzt es) auch Sondenmarken und Ortstafeln. Ohne den Schlüssel bleiben die Marken der Sonden wie seit W5 immer zu sehen – so ändert sich Hooge nicht |
| Bleibt immer | Hinweise, Untertitel und Titel im Kino, die Zeile in der Titelleiste (F7) |
| Regie | Regiebücher schalten ihre Einblendungen weiter selbst |
| Technik | Bilder/s, GPU- und CPU-Zeit stehen im Paneel der Leistung, nicht im Bild |

## 6. Gebiet und Daten

- **Rezept** `gebiet/Sylt.rezept` nach dem Muster von Hooge. Rohdaten: `D:\Daten\Sylt` für Land, Luftbild, Häuser und Gehölz; für Grund, Tide, Wetter und Seegang die Quellen von Hooge.
- **Gitterkette (F8):** G0 (Schelf), G1 (Deutsche Bucht) und G2 (200 m, bis List) wie Hooge. Ob sie kopiert oder neu gebacken werden, entscheidet U2 nach einer Messung. Neu: **G3** um den Weststrand (Vorschlag [G]: 20 m Zellen, Feinpixel 1 m über dem Land) und **G4** über dem Kern von v1.0 (2,3 × 3,6 km; Vorschlag [G]: 2 m Zellen).
- **Schritte der Aufbereitung**, die Sylt braucht: `gelaende`, `rauheit`, `grob`, `backen`, `vorgabe`, `eot20`, `pegel`, `antrieb`, `wind`, `luftbild`, `seegang`, `luft`, `sediment`, `gebaeude`, `gehoelz`, `zonen`, `brandung`. `bauwerke` und `schliessen` (Deiche, Siele) nur, wenn G3 welche schneidet.
- **Pegel:** Bezugspegel der Szene vor dem Kliff; zum Vergleich Hörnum (PEGELONLINE 9570050, steht schon in Hooges Rezept) und, wenn vorhanden, Westerland und List.
- **Ort der Daten (F9):** `daten = …` in `Sylt.szenen`, `gebiet = ${daten}\gebiet`, Archive der Läufe daneben. Die App liest nie Rohdaten.
- **Was aus v1.0 weiterlebt:** `daten/kliff/band20.*` und `kante.csv` (Schichten und Kante des Kliffs) als Eingang für das Kliff-Modul; der BAW-Zuschnitt in `templates/rasters_BAW/` als Vergleich für den Grund.
- **Quellen:** `docs/QUELLEN.md` wird fortgeschrieben; die Wortlaute der Lizenzen stehen als `quelle.N` im Manifest.

## 7. Module, die neu entstehen

Alle im Renderer (F10), nach der Schichtregel, mit README, `…Check` ohne Fenster und Attest in `docs/status/`. Die Namen sind Vorschläge [G].

| Modul | Schicht | Woher der Kern | Aufgabe |
|---|---|---|---|
| `render.kliff` | render | `cliff` | die Wand als eigenes Netz über dem Höhenfeld (F11): Geschiebelehm und Kaolinsand in Schichten je Ort, Grasnarbe, Findlinge, Nässe; Naht zum Gelände oben und unten |
| `physics.kliff` | physics | `fracture`, v1.0 `Kliffabbruch` | Hohlkehle aus Wasserstand und Brandung am Fuß, Standsicherheit nach Mohr-Coulomb, Abbruch, Sturzkegel, Sandbilanz; schreibt Felder, die Gelände und Sediment lesen |
| `render.flugsand` | render | `dune` | das Bild zu `physics.aeolian`: Fahnen über den Kämmen, Körner am Boden, Windrippel |
| `render.feuer` | render | `beacon` | Türme, Kennung (Kampen Iso WR 7s), Sektoren, Strahl im Dunst; liest das Wetter |
| `render.leben` | render | `flock`, `seal`, `herd`, `beachchair` | Möwen im Hangaufwind, Sanderlinge am Schwall, Seehund, Galloways, Strandkörbe |

| Erweiterung `render.air` | render | `sky` | Sterne, Milchstraße, Planeten, Regenbogen, grünes Leuchten (Befund U0) |

**Einhängen (U0 nachgelesen):** Die Folge der Bildteile steht fest in `lauf.Buehne.bildteile()`; es gibt keine Stelle, an der eine App eigene Teile anmeldet. Jeder Teil ist dort nur drin, wenn das Gebiet seine Daten hat (`if (haeuser != null)`, `if (brandung != null)` …). Neue Module folgen diesem Muster: Die Aufbereitung legt ihre Daten ins Gebiet, die Bühne reiht den Teil ein, wenn sie da sind. Hooge hat die Daten nicht und bleibt, wie es ist. Die alten Element-Pakete bleiben unverändert stehen.

## 8. Regeln

1. Neue Module im Renderer; Schichtregel und `check-packages` gelten.
2. Kerne der Element-Pakete werden in die Schichten geholt, nicht neu erfunden; das alte Paket bleibt stehen (Lighthouse, Thunder und Sylt klassisch hängen daran).
3. Das Steuerhaus bleibt allgemein. Was nur Sylt braucht, steht im Manifest, in der Szenendatei oder im Projekt Sylt.
4. HalligHooge ist die Gegenprobe: Nach jeder Änderung an Renderer oder Steuerhaus laufen `SteuerhausCheck` und ein Start von HalligHooge.
5. Sylt klassisch bleibt lauffähig bis zur Abnahme von v2.0 (F2).
6. Selbst prüfen statt behaupten. Befunde sind **belegt**, **gemessen** oder **gestaltet [G]**.
7. Leistung von Anfang an messen: Ryzen 7 7735HS, Radeon 680M, 64 GB. Messlatte ist v1.0: „Mittel“, Full HD, 60 Bilder/s.
8. **Bauen und Laufen geschieht auf dem Ryzen.** Claudes Arbeitsumgebung hat keinen Übersetzer für Java 21 und keine Grafikkarte. Je Stufe gibt es ein `tools/lauf_U<n>.cmd`, das baut, prüft und nach `docs/status/` schreibt; Daniel startet es (oder gibt Claude den Bildschirm dafür frei).
9. Die App liest nie Rohdaten.
10. Nichts committen oder pushen, ohne dass Daniel es sagt.
11. Nach jeder Stufe: Werkbuch fortschreiben, Statusbild `docs/status/Status_U<n>.png`, Stände von `Renderer.jar` und `Steuerhaus.jar` in Abschnitt 12.

## 9. Stufenplan

### U0 — Bestand und Bau (Sylt; ohne neue Funktion)

**Lieferumfang**
1. `lib/` und Klassenpfad von Sylt: `Renderer.jar` vom Tag, `Steuerhaus.jar`, `lwjgl/` wie in HalligHooge. Ant-Ziel `jars` holt beide Jars.
2. Sylt klassisch gegen das heutige Jar bauen und starten; nur ändern, was eine Signatur verlangt, und jede Änderung hier nennen.
3. `CoreCheck` und `GpuCheck` auf dem Ryzen; HalligHooge starten und Bilder/s in drei Ansichten als Ausgangswert messen.
4. Abschnitt 4 Zeile für Zeile nachprüfen: die Checks und Demos der Module laufen lassen, je Zeile ein Beleg (Attest oder Bild). Besonders: Auflauf und Brecher auf einem Querprofil des Weststrands (Riff und Rinne aus der BAW), Sterne, Seerauch, das Einhängen eines Bildmoduls in `lauf`.
5. Vergleichsbilder aus v1.0: die neun Ansichten in Full HD, Stufe Mittel, ohne HUD, als Maßstab für U3 bis U10.

**Abnahme:** Sylt klassisch startet wie am 28.10.; `ant pruefung` endet mit „ERGEBNIS: alles in Ordnung“; Abschnitt 4 hat in jeder Zeile einen Beleg; `Status_U0.png`.

**Stand U0, 09.12.2026 (erster Teil, ohne den Ryzen)**

| Nr. | Was | Ergebnis |
|---|---|---|
| 1 | `lib/Renderer.jar` ersetzt durch `Renderer/dist/Renderer.jar` (07.12., 84 475 941 Bytes, MD5 `7ec2aa85…`); das Jar von v1.0 liegt als `_transfer/Renderer_v1.0_2026-10-28.jar` (MD5 `e9f40735…`) | getan |
| 1 | `lib/Steuerhaus.jar` (06.12., MD5 `11f133ae…`), `lib/lwjgl/` (17 Dateien aus HalligHooge), 11 neue Verweise und Einträge im Klassenpfad (`nbproject/project.properties`), Ziel `jars` in `build.xml` | getan |
| 2 | Sylt klassisch, 98 Quelldateien, mit javac 21 gegen das Jar vom 28.10. und gegen das vom 07.12. übersetzt | beide ohne Fehler, je 189 Klassen. **Keine Zeile in Sylt geändert** |
| 2 | `tools/JarPruefung.java` gegen das Jar vom 07.12. | „alle 26 gebrauchten Packages in Renderer.jar“ |
| – | Gegenprobe der Paarung: die 135 Quelldateien des Steuerhauses gegen das Renderer.jar vom 07.12. | ohne Fehler, 366 Klassen wie in `Steuerhaus.jar` |
| 4 | Sterne, Seerauch, Auflauf, Einhängen eines Bildmoduls am Code nachgelesen | in Abschnitt 4 und 7 eingetragen |
| 2–5 | Start von v1.0, `ant pruefung`, CoreCheck, GpuCheck, zehn Vergleichsbilder, drei Starts von HalligHooge | **offen: `tools\lauf_U0.cmd`** |

Übersetzt hat Claude in der eigenen Arbeitsumgebung (javac 21.0.13, ohne Ant). Das ersetzt nicht den Bau in NetBeans; es zeigt nur, dass keine Signatur gebrochen ist.

**Lauf U0 auf dem Ryzen, 09.12.2026, 12:55 bis 13:06**

| Schritt | Ergebnis |
|---|---|
| 1 Sylt klassisch bauen | BUILD SUCCESSFUL in 7 s, `check-packages` darin |
| 2 `ant pruefung` | **Exit 1** nach 6 min 26 s; wegen `-q` ohne Ausgabe (Fehler im Skript von Claude) |
| 3 CoreCheck | 125 Prüfsteine, „Alles in Ordnung.“ |
| 4 GpuCheck | 38 Prüfsteine, „Alles in Ordnung.“; AMD Radeon(TM) Graphics, Vulkan 1.4.315, Treiber 26.11.2 |
| 5 Bilder aus v1.0 | zehn PNG `U0_v10_*.png`, alle Exit 0. „Am Kliff“ gleicht dem Vorschaubild vom Oktober; in der Sturmflut fehlt das helle Band der Brandung am Horizont (Vorschaubild: Stufe Hoch, 2 Bilder; hier Mittel, 120 Bilder) |
| 6 HalligHooge | drei Starts, Bühne offen nach rund 3 s; Exit 2 bei `seegang` und `xaver`, weil die Probe selbst 30 Bilder/s verlangt |

Bilder/s von v1.0 mit dem Jar vom 07.12. (Tempo, Full HD, Mittel = 1498 × 842, ohne HUD):

| Ansicht | Bilder/s | Grafikkarte | Ansicht | Bilder/s | Grafikkarte |
|---|---|---|---|---|---|
| Am Kliff | 59 | 10,0 ms | Kampener Leuchtturm | 72 | 7,5 ms |
| Treppe | 49 | 12,0 ms | Uwe-Düne | 42 | 15,0 ms |
| Kliffkante | 38 | 15,6 ms | Bohlenweg | 44 | 14,2 ms |
| Spülsaum | 56 | 11,2 ms | Vogelauge | 68 | 10,4 ms |
| Quermarkenfeuer | 48 | 12,9 ms | Sturmflut (Am Kliff) | 34 | 20,8 ms |

Bilder/s von HalligHooge (Fenster 1115 × 702, Mittel der zweiten Hälfte von 30 s): ruhiger Tag 58,5 · Sturmflut mit Seegang 28,9 · Xaver 19,9 (darin der Anlauf mit 5 Bildern/s; danach 27).

**Ursachen für `ant pruefung`, von Claude nachgestellt** (dieselbe Prüfung in der eigenen Arbeitsumgebung gegen beide Jars):

| Prüfung | Jar 28.10. | Jar 07.12. | Ursache | Abhilfe |
|---|---|---|---|---|
| „einzelne Wellen am Ohr …, Ereignisse“ | 61 dB, ok | −76 dB, FEHLER | `Soundscape.PARTS` hat seit HalligHooge 18 Teile; neu vor „Ereignisse“: „Tuch und Takelage“, „Schritte“. Die Prüfung las Stelle 14. Der Klang selbst ist unverändert | `Pruefung.java` liest die Teile nach Namen (eine Stelle; die App selbst und `Hoerproben` lesen schon nach Namen) |
| „04_startdaten.sql ist aktuell“ | 956 = 956, ok | soll 997, steht 956, FEHLER | die Pakete haben 41 Presetwerte mehr | `ant startdaten` im Nachlauf; die alte Datei nach `_transfer/04_startdaten_v1.0.sql` |
| „Uwe-Düne: Brandung fern …“ | FEHLER | FEHLER | nur in Claudes Umgebung (am Strand 56 statt 60 dB wie im Oktober auf dem Ryzen); liegt nicht am Jar | Nachlauf zeigt, ob sie auf dem Ryzen hält |

Die Nachstellung brach mit dem Jar vom 07.12. nach 297 von rund 330 Zeilen ab (Speicher der Umgebung); die Prüfklassen der Pakete und Regel 2.4 hat sie nicht mehr erreicht.

**Geändert seit dem 28.10. in den Paketen, die v1.0 benutzt** (Vergleich der beiden Jars, ohne `demo`): `sky` (5 Dateien), `fracture` (5), `cloud` (13), `cliff` (5), `soundscape` (7, dazu 9 neue), `ocean` (7), `beacon` (4), `weather` (9, dazu 38 neue), `rain` (3), `fog` (10), `kino` (3). Unverändert: `store`, `surf`, `dune`, `mudflat`, `flock`, `ground`, `seal`, `wind`, `lightning`, `tide`, `spray`, `reed`, `season`, `weathering`, `wetglass`. „v1.0 verhält sich wie am 28.10.“ ist also nicht selbstverständlich und wird im Nachlauf am Bild geprüft.

**Nachlauf `tools\lauf_U0b.cmd`** (rund 12 min, kein Fenster): bauen, `ant startdaten`, `ant pruefung` mit voller Ausgabe; dann v1.0 einmal mit dem Jar vom 28.10. und einmal mit dem vom 07.12., sonst alles gleich: Sturmflut wie das Vorschaubild (Hoch, 2 Bilder) und Tempo auf Mittel für Am Kliff, Kliffkante und die Sturmflut. Ausgaben `docs/status/Status_U0b_*.txt`, `U0b_*.png`.

**Nachlauf U0b auf dem Ryzen, 09.12.2026, 14:53 bis 15:02**

| Schritt | Ergebnis |
|---|---|
| 1 bauen | in Ordnung. Der Hinweis von javac zu `ControlPanel.java` („nicht geprüfte oder unsichere Vorgänge“) ist kein Fehler und hat mit der Prüfung nichts zu tun |
| 2 `ant startdaten` | `db/sql/04_startdaten.sql` neu; die Fassung von v1.0 liegt in `_transfer/04_startdaten_v1.0.sql` |
| 3 `ant pruefung` | 268 Prüfungen in 423 s, **2 Fehler** (unten). Die beiden Ursachen aus dem Lauf U0 sind weg |
| 4 altes gegen neues Jar | acht Läufe, alle Exit 0 |

Die zwei Fehler:

| Prüfung | Befund | Ursache | Vorschlag |
|---|---|---|---|
| „Uwe-Düne: Brandung fern 54 dB (am Strand 56 dB)“ | verlangt fern mindestens 4 dB leiser als am Strand; es sind 2 dB | nicht das Jar: fällt in Claudes Umgebung auch mit dem Jar vom 28.10. durch, mit denselben Zahlen. Die letzte Prüfung „alles in Ordnung“ ist vom 28.10., 16:05; am 29.10. kamen vier Änderungen an der Nahbrandung („auf der Uwe-Düne voll da“, Stück 640 statt 320 m). Am Strand waren es damals 60 dB, heute 56 | als bekannte Abweichung von Sylt klassisch führen; die Schwelle nicht anfassen. Sylt 2 rechnet den Klang neu (U10) |
| `com.dan.soundscape.demo.SoundscapeCheck` | zwei Zeilen: „7 Klänge der Küste …“, „9 Klänge der Bucht …; die Küste zählt weiter 7“ | die Prüfklasse im Renderer zählt `Kind.coast()` und erwartet 7; seit S10d gehören `KLATSCHEN` und `GLUCKSEN` dazu, es sind 9. Die Pegel selbst stimmen (größte Abweichung −0,7 und −1,4 dB wie zuvor). Mit dem Jar vom 28.10. läuft dieselbe Klasse durch | im Renderer berichtigen (`SoundscapeCheck.java`, zwei Stellen: 9 statt 7), mit dem Bau zu U1 |

Altes gegen neues Jar (v1.0, dieselben Klassen, derselbe Lauf, nur `Renderer.jar` getauscht):

| Bild | Jar 28.10. | Jar 07.12. | größter Unterschied im Bild |
|---|---|---|---|
| Sturmflut, Hoch, 2 Bilder (wie das Vorschaubild) | – | – | 2 von 255 |
| Am Kliff, Mittel | 70 Bilder/s | 69 | 1 von 255 |
| Kliffkante, Mittel | 48 | 46 | 1 von 255 |
| Sturmflut, Mittel | 43 | 44 | 1 von 255 |

- **Das neue Jar ändert v1.0 nicht**, weder im Bild noch im Tempo.
- **Das Band der Brandung in der Sturmflut:** Das Bild von heute weicht vom Vorschaubild aus dem Oktober ab (10 % der Bildpunkte um mehr als 2 Stufen), mit dem alten Jar genauso wie mit dem neuen. Die Ursache liegt also in Sylt selbst; das Vorschaubild ist vom 28.10., die Änderungen an der Nahbrandung sind vom 29.10.
- **Die Messwerte schwanken von Lauf zu Lauf:** Im Lauf U0 (gleich nach 6 min Prüfung) waren es mit demselben Jar 59, 38 und 34 Bilder/s. Vergleiche gelten deshalb nur innerhalb eines Laufs.

**Git und `lib/` (entschieden 09.12.: ja):** `.gitignore` wie in HalligHooge (`/lib/*`, außer `nblibraries.properties` und `CopyLibs/`); die zehn Jars sind mit `git rm --cached` aus dem Index genommen und liegen weiter auf der Platte. Die README nennt, woher sie kommen. **Nicht committet.**

`tools\lauf_U0.cmd` baut nur Sylt (`clean jar`). Renderer, Steuerhaus und HalligHooge laufen aus ihrem `dist`, wie sie sind; CoreCheck und GpuCheck laufen mit `--ohne-attest`, HalligHooge mit eigener Einstellungsdatei. Ausgaben: `docs/status/Status_U0_*.txt`, `U0_v10_<Ansicht>.png` (neun Ansichten am Sommerabend, dazu die Sturmflut; Full HD, Mittel, ohne HUD).

### U1 — Menü und HUD (Steuerhaus)

**Lieferumfang:** Abschnitt 5 ganz; README des Steuerhauses; `SteuerhausCheck` um vier Prüfsteine erweitert.

**Prüfsteine**
1. Ohne neue Schlüssel verhält sich HalligHooge wie zuvor (Einstellungen vorher und nachher gleich, Einblendungen wie gemerkt).
2. Mit `einblendung.start = aus`: nach dem Start keine Kachel im Bild; nach F6 die gemerkte Auswahl; nach einem zweiten Start wieder keine, die Auswahl unverändert.
3. Menüleiste zu: jeder Befehl geht über Taste und Palette; F10 und der Griff klappen auf; Alt blendet ein; F11 hin und zurück stellt den Zustand her.
4. Die Importregel hält.

**Abnahme:** die vier Prüfsteine; Sichtprüfung in HalligHooge mit einem Probe-Manifest; `Status_U1.png`.

**Stand U1, 09.12.2026 (gebaut, bei Claude geprüft)**

| Prüfstein | Wo geprüft | Ergebnis |
|---|---|---|
| U1-1 ohne neue Schlüssel wie zuvor | `SteuerhausCheck` 6a2, ohne Fenster | hält bei Claude; in der App: Lauf U1, Schritt 4 |
| U1-2 `einblendung.start = aus` | `SteuerhausCheck` 6a2 (erster Start aus, gespeichert an, zweiter Start aus, Teile bleiben) | hält bei Claude; in der App: Lauf U1, Schritte 5 und 6 |
| U1-3 Menüleiste klappt | 19 Schritte im Fenster unter einem virtuellen Bildschirm, mit echten Tastendrücken | hält bei Claude; in der App mit Vulkan-Fläche: `--menueprobe`, Lauf U1, Schritte 4 und 6 |
| U1-4 Importregel | `SteuerhausCheck.importregel` über die Quellen | 0 Verstöße in 136 Dateien, 40 351 Zeilen |
| `SoundscapeCheck` (Renderer) | die berichtigte Klasse vor dem Jar vom 07.12. | „Alles in Ordnung.“ |

**Lauf `tools\lauf_U1.cmd`** (rund 25 min): 0 HalligHooge schließen; 1 `bauen.cmd` von HalligHooge (Renderer, Steuerhaus, HalligHooge, Abbild); 2 `SoundscapeCheck`; 3 `SteuerhausCheck`; 4 HalligHooge wie bisher mit Menüprobe; 5 Probe-Manifest (Hooge mit `einblendung.start = aus`, `einblendung.umfang = alles`, `menue.start = zu`), erster Start; 6 zweiter Start, nachdem die Einstellungen „HUD an, Uhr und Kompass“ tragen; 7 Sylt mit den neuen Jars bauen und prüfen (erwartet: 1 Fehler, Uwe-Düne). Das Probe-Manifest liegt nur während des Laufs in `HalligHooge\src\szenen` und wird danach gelöscht.

**Lauf U1 auf dem Ryzen, 09.12.2026, 15:32 bis 15:44**

| Schritt | Ergebnis |
|---|---|
| 1 `bauen.cmd` | in Ordnung, 2 min 40 s; neues Abbild `HalligHooge.exe` |
| 2 `SoundscapeCheck` | „Alles in Ordnung.“ |
| 3 `SteuerhausCheck` | 103 Prüfsteine, „Alles in Ordnung.“; U1-1, U1-2, Befehl auf F10 ok; Importregel 0 Verstöße in 136 Dateien |
| 4 Hooge wie bisher | U1-3 ok (neun Schritte, danach offen wie vorher); Prüfstein 6 ok: `menue=true`, `einblendung.alle=true`, alle sechs Teile wirksam. **Prüfstein 4 fehlt: kein Bild in 20 s** |
| 5 Probe-Manifest, erster Start | Prüfstein 6 ok: `menue=false`, `einblendung.alle=false`, nichts wirksam. Prüfstein 4 wie oben |
| 6 zweiter Start | U1-3 ok (danach eingeklappt wie vorher); Prüfstein 6 ok: `einblendung.alle=false`, Auswahl `uhr+kompass` geblieben. Prüfstein 4 wie oben |
| 7 Sylt | Bau in Ordnung; `ant pruefung`: 1 Fehler (Uwe-Düne). `SoundscapeCheck` läuft in Sylt wieder durch |

Exit 2 in den Schritten 4 bis 6 kommt allein aus Prüfstein 4 (Bilder/s): Im Lauf U0 kam das erste Bild des Szenarios nach 28 bis 30 s, die Proben hier liefen nur 20 s. Das ist ein Fehler im Skript, kein Befund am Steuerhaus.

**Nachlauf `tools\lauf_U1b.cmd`** (rund 4 min, baut nichts): dieselben drei Starts mit 60 s. Neu in der Erwartung: `kacheln=0` in den Schritten 5 und 6 (keine Kachel im letzten Bild); Schritt 4 nennt zum Vergleich die Zahl der Kacheln mit HUD an. Die Menüprobe läuft dann im laufenden Bild.

**Nachlauf U1b auf dem Ryzen, 09.12.2026, 16:02 bis 16:05** (drei Starts zu 60 s, alle Exit 0)

| Schritt | Bild | Bilder/s | Einblendungen | Menüprobe | Prüfstein 6 |
|---|---|---|---|---|---|
| 4 Hooge wie bisher | 1115 × 702 | 55,5 | alle sechs Teile wirksam, **6 Kacheln** im Bild | ok, danach offen | ok: `menue=true`, `einblendung.alle=true` |
| 5 Probe-Manifest, erster Start | 1115 × 725 | 54,6 | nichts wirksam, **0 Kacheln** | – | ok: `menue=false`, `einblendung.alle=false`, `kacheln=0` |
| 6 zweiter Start nach „HUD an, Uhr und Kompass“ | 1115 × 725 | 54,4 | nichts wirksam, **0 Kacheln** | ok, danach eingeklappt | ok: wie 5, dazu `einblendung.teile=uhr+kompass` |

Mit eingeklappter Menüleiste ist das Bild 23 Bildpunkte höher (725 statt 702). Die Bilder/s liegen bei allen drei Starts gleich; im Lauf U0 waren es mit dem alten Steuerhaus 58,5 (anderer Lauf, also nur der Größenordnung nach vergleichbar).

**Sichtprüfung durch Daniel** (in HalligHooge nach dem Lauf; 09.12., 15:59: **passt**): F10 klappt die Menüleiste weg und auf; der Griff unter der Titelleiste klappt auf; Alt blendet kurz ein; F11 hin und zurück; nach einem Neustart steht sie wie zuletzt.

### U2 — Gebiet (Sylt, Aufbereitung)

**Braucht:** Freigabe von `D:\Daten\HalligHooge` (seit 09.12. erteilt).

**Befund U2, 09.12.2026 (gelesen, nichts gebacken)**

Was ein Rezept braucht, zeigt `HalligHooge/gebiet/Hooge.rezept` (170 Zeilen); Pfade gelten relativ zu `daten` oder absolut.

| Quelle | Wofür | Wo | Stand für Sylt |
|---|---|---|---|
| GEBCO 2025, EMODnet | Tiefe für G0, G1 und die Stufe 100 m | `D:\Daten\HalligHooge\bathymetrie` | da |
| TrilaWatt 2021, 10 m | Grund in G2 (428–502 × 6 011–6 097 km) | ebenda | da; deckt Sylt (v1.0 las dieselbe Küste der BAW bis N 6 113 km) |
| EOT20, EasyGSH-Kennwerte | Tide am Rand, Vorgabe M2 | `…\gezeiten` | da |
| PEGELONLINE | Pegel zum Vergleich | `…\gezeiten\pegelonline` | da: `LIST_AUF_SYLT`, `HÖRNUM`. Westerland fehlt dort |
| ERA5 (Wind, Schub, Seegang, Luft) | Antrieb | `…\wetter\era5_cds*` | da für 10/2026 und 12/2013 (Xaver). **Kein Sommermonat** |
| Wind des DWD | Vergleich | `…\wetter\dwd_wind` | da; Station List (03032) steht schon in Hooges Rezept |
| EasyGSH-Sedimentologie 2016 | Korn am Anfang | `…\sediment` | da |
| DGM1 2024, 1 m | Land | `D:\Daten\Sylt\DGM1` | da: 225 Kacheln von 2024, 144 von 2005 (See); im Vorschlag für G3 84 und 26 |
| DOP20, bDOM | Luftbild, Gehölz | `D:\Daten\Sylt\DOP20`, `bDOM` | da: je 258 Kacheln, im Vorschlag für G3 je 94 |
| LoD2 | Häuser | `D:\Daten\Sylt\LOD2` | da: 108 ZIPs; `aufbereitung.CityGml` liest ZIPs |
| OpenStreetMap, Szene | Bauwerke, Rauheit, Gestalt, Ortsnamen | `…\vektor\osm_szene` | **fehlt**: Hooges Datei reicht nur bis N 6 057 km |
| DTK5 | Klassen der Rauheit | `…\karten\dtk5` | **fehlt**; bei Hooge von Hand geladen (Blätter 2 × 2 km) |

- Das Kartenwerkzeug `HalligHooge/tools/kartenmaterial/kartenmaterial.py` kennt nur Hooges Gebiete (fest im Code).
- Die acht Klassen der Rauheit heißen Watt, Sand, Fenne, Salzwiese, Deich, Warft und Bebauung, Wasser, Deckwerk. Düne, Heide und Kliff gibt es nicht; v1.0 führt eigene Klassen in `daten/kern/klasse.u8`. Wie Sylts Klassen in den neuen Kern kommen, ist in U2b zu klären.
- Hooges Live-Lauf rechnet `G0 | G1 | G2 G3` mit G3 als Fenster von 500 × 400 Zellen. G4 kommt in der App nicht vor.
- `g4.zellen` ist eine Zahl: G4 ist quadratisch.

**Vorschlag zum Zuschnitt** (UTM 32, m; noch nicht gebacken)

| Gitter | Gebiet | Zelle | Zellen | Bemerkung |
|---|---|---|---|---|
| G0 | 15° W bis 13° O, 43° bis 64° N | 1/12° × 1/18° | wie Hooge | Schelf: Tide, Wetter |
| G1 | 6,0° bis 9,1° O, 53,2° bis 55,8° N | 1 000 m | wie Hooge | Deutsche Bucht |
| G2 | 428 000–502 000 × 6 011 000–6 097 000 | 200 m | 370 × 430 | wie Hooge (F8 A) |
| **G3** | **448 000–462 000 × 6 080 000–6 097 000** | 20 m, Feinpixel 1 m | **700 × 850 = 595 000** | 14 × 17 km: Westerland bis List-Süd, 8 km See vor dem Kliff, im Osten das Watt. Hooge: 1 200 × 1 600 |
| **G4** | **455 600–457 600 × 6 088 800–6 090 800** | 2 m | **1 000 × 1 000** | 2 × 2 km am hohen Kliff bei Kampen; Größe wie bei Hooge |

- Die Ecken von G3 liegen auf Zellgrenzen von G2, die von G4 auf Zellgrenzen von G3.
- Das Kliff reicht nach `kante.csv` von N 6 087 775 bis 6 091 723 (3,9 km). G4 deckt davon die mittleren 2 km. Der Auflauf rechnet ohnehin in einem eigenen Fenster am Blick (0,25 m).
- **Risiko Nordrand:** G3 endet im Norden am Rand von G2 (N 6 097 000), 5 km nördlich des Kliffs; G2 schneidet dort Sylt bei List. Ob Pegel und Strom am Kliff darunter leiden, zeigt U4 am Pegel List. Abhilfe wäre ein eigenes G2 weiter nach Norden (weicht von F8 A ab; der Grund der BAW endet bei N 6 113 km).

**Teilstufen** (Vorschlag): **U2a** Rezept, Quellen holen, G0 bis G4, Grund und Land, Prüfbilder und Querprofile · **U2b** Klassen, Luftbild, Häuser, Gehölz, Kanten der Brandung · **U2c** Tide, Pegel, Antrieb, Wind, Seegang, Luft, Sediment.

**Von Claude gesetzt (änderbar):** Ziel des Backens `D:\Daten\Sylt\gebiet`; die Rohdaten bleiben, wo sie sind (das Rezept nennt beide Ordner). `Sylt\daten\` von v1.0 bleibt unberührt.

**Fragen F19–F24** (A ist die Empfehlung) — **09.12.2026: alle A**

- **F19 G0 bis G2:** A neu backen mit Hooges Zahlen (gleiches Ergebnis, eigenes Protokoll, nichts hängt an Hooges Ordner) · B aus Hooges Gebiet kopieren.
- **F20 G3:** A wie oben, 14 × 17 km · B kleiner, 450 000–460 000 × 6 084 000–6 095 000 (10 × 11 km, 500 × 550 Zellen) · C eigenes G2 weiter nördlich und G3 darin mittig (gegen das Risiko am Nordrand; mehr Arbeit, weicht von F8 ab).
- **F21 G4:** A 1 000² am hohen Kliff, wie oben · B 2 000² über das ganze Kliff (viermal so viele Zellen).
- **F22 Sommerabend:** A ERA5 für 07/2026 laden (vier Abrufe mit deinem Konto beim Climate Data Store); der Sommerabend ist dann ein eigener Lauf am 20.07.2026 · B kein Sommermonat: ein ruhiger Tag aus 10/2026, der Sommer fehlt.
- **F23 Kartenwerkzeug:** A eigene Kopie unter `Sylt/tools/kartenmaterial` mit den Gebieten von Sylt; Hooges Werkzeug bleibt, wie es ist · B Hooges Werkzeug um die Gebiete erweitern.
- **F24 DTK5:** A ohne DTK5: Klassen aus OpenStreetMap, DOP20 und `klasse.u8` von v1.0 · B die Blätter der DTK5 für Sylt von Hand laden wie bei Hooge.

**U2a, 09.12.2026 (gebaut, Lauf offen)**

| Datei in Sylt | Inhalt |
|---|---|
| `gebiet/Sylt.rezept` | 74 Schlüssel für `gelaende, bauwerke, rauheit, grob, schliessen, backen`. `daten = D:\Daten`, Pfade mit `Sylt\…` und `HalligHooge\…`; `ziel = D:\Daten\Sylt\gebiet`. Ohne `rauheit.dtk5` (F24 A). Die Schlüssel für Tide, Wetter, Häuser und Luftbild folgen mit U2b und U2c |
| `tools/kartenmaterial/kartenmaterial.py` | Kopie von Hooges Werkzeug (Stand 24.11.2026), dazu die Gebiete `sylt_szene` (= G3) und `sylt_kern` (= G4); sonst unverändert. Immer mit `--ziel D:\Daten\Sylt` |
| `tools/U2Profile.java` | Prüfprogramm ohne Fenster: Stapel, Kante und Fuß gegen `kante.csv`, drei Querprofile gegen v1.0, Naht vor dem Kliff, Bild von G3. Läuft direkt aus der Quelldatei gegen `Renderer.jar` |
| `tools/lauf_U2a.cmd` | 1 OpenStreetMap laden · 2 Aufbereitung · 3 `U2Profile`. Ausgaben `docs/status/Status_U2a_*.txt`, `Status_U2a.png` |
| `tools/lauf_U2_era5.cmd` | vier Abrufe ERA5 für 07/2026 nach `D:\Daten\Sylt\wetter` (F22 A); unabhängig von U2a, gebraucht ab U2c |

Prüfsteine von `U2Profile`; die Grenzen standen fest, bevor gemessen wurde.

| Prüfstein | Grenze [G] | Probe bei Claude (nur Hooges Stufe 10 m über Sylt) |
|---|---|---|
| Stufen 1 m, 10 m, 100 m vorhanden | alle drei | nur 10 m (Probe) |
| Höhen an Ecken und Mitte von G3 | endlich, −60 … 80 m | −13,99 · 1,57 · −14,88 · 3,34 · −10,46 |
| Kante: Stufe 1 m gegen `h_kante` (3 074 Stellen) | ≥ 99 % innerhalb 0,05 m | mit 10 m sinnlos (3,8 %); zeigt erst der Lauf |
| Fuß: Stufe 1 m gegen `h_fuss` | ≥ 99 % innerhalb 0,05 m | ebenso |
| Wasserlinie bei N 6 088 000 / 6 089 500 / 6 091 000 | ± 150 m gegen v1.0 | −28 / −32 / +32 m |
| Tiefe 8 km davor | ± 1,5 m gegen v1.0 | −14,28 / −13,74 / −14,09 m (v1.0 −13,2 / −13,3 / −13,7) |
| Naht: größter Sprung je Meter vor dem Fuß | ≤ 0,5 m | 0,24 / 0,07 / 0,24 m |

- Die Tiefen kommen im Lauf aus derselben Datei wie in der Probe; sie bleiben also bei diesen Werten. Am ersten Profil liegt TrilaWatt 2021 1,1 m tiefer als die Küstenhöhen in v1.0.
- Die Grenze an Kante und Fuß ist streng (gleiche Quelle, DGM1 2024). Hält sie nicht, liegt es an der Naht (Saum um den Füllwert) oder an der Abfrage; dann wird gemessen und begründet, nicht die Grenze verschoben.
- `GebietCheck` und `StatusBild` des Renderers schreiben nach `Renderer/docs/status` und prüfen Hooges Zahlen; sie gehören nicht zur Abnahme von Sylt.
- Sonden im Rezept: `zu.SyltOst` (Marsch östlich von Westerland) und `offen.Strand` (vor dem Kliff); die Aufbereitung meldet sie nur.

**Lauf U2a, 09.12.2026 16:24–16:30: Abbruch in Schritt 1**

- `kartenmaterial.py laden --quellen osm_szene --gebiet sylt_szene` meldete nach vier Versuchen `IncompleteRead(157022 bytes read)`; `osm_szene.json` fehlte, der Lauf hielt vor der Aufbereitung an. Nichts gebacken, nichts beschädigt; in `D:\Daten\Sylt\vektor\osm_szene` liegt ein Rest `osm_szene.json.part` (3 MB), den der nächste Lauf überschreibt.
- Das Werkzeug endet auch bei Fehlern mit Exit 0; der Lauf prüft darum die Datei.
- **Berichtigung in `Sylt/tools/kartenmaterial/kartenmaterial.py`** (Abschnitt „OpenStreetMap in Teilen“; Hooges Werkzeug und Hooges Gebiete unberührt):
  - Gebiete `sylt_*`: neun Abfragen (3 × 3 Teile desselben Rechtecks), nacheinander, per POST und gepackt (gzip).
  - Je Teil zwei Server der Reihe nach (`overpass-api.de`, `overpass.private.coffee`), bis zu drei Runden mit 15 s und 45 s Pause.
  - Jede Antwort wird ganz gelesen und geprüft: vollständiges JSON mit `elements`, keine Abbruchmeldung des Servers (`remark: runtime error …`). Das prüfte das Werkzeug bisher nicht.
  - Fertige Teile bleiben als `osm_szene.json.teilNN.part` liegen; ein neuer Start holt nur die fehlenden.
  - Am Ende eine Datei wie aus einer Abfrage: jedes Objekt einmal, Knoten vor Wegen vor Relationen, nach Nummer; der Kopf (Stand der Daten) vom ersten Teil.
- **Bei Claude geprüft** gegen zwei nachgestellte Server: Abbruch mitten in der Antwort, HTTP 429 und 504, Abbruchmeldung im JSON, Fortsetzen nach Ausfall beider Server; `Osm.lies` der Aufbereitung liest die vereinte Datei wie die einzelne (gleiche Zahl an Punkten, Wegen, Flächen, gleicher Stand).
- **Nachlauf:** `tools\lauf_U2a.cmd` unverändert noch einmal starten.

**Zweiter Lauf U2a, 09.12.2026 17:32–17:49**

| Schritt | Ergebnis |
|---|---|
| 1 OpenStreetMap (15 min) | Overpass: Teil 1 da, Teil 2 an allen drei Adressen gescheitert (HTTP 502, leere Antwort), drei Runden. Danach der Ausweich: Auszug Schleswig-Holstein von Geofabrik (160 MB, nach sechs Wiederaufnahmen geladen), mit `ogr2ogr` auf G3 geschnitten: `osm_szene.json`, 13 MB, 26 566 Objekte |
| 2 Aufbereitung (127,5 s, Exit 0) | Grund: TrilaWatt entpackt (1 849 MB), Stufe 10 m 8 × 9 Kacheln. Land: 84 Kacheln DGM1 gelesen, 81 geschrieben; 25 Flächen des Füllwerts (32,2 Mio. Pixel) entfernt; Saum 663 904 Pixel, größte Verschiebung im Saum 4,89 m. Bauwerke: 21 Linien, 14,4 km, 854 Kanten, 1 Siel. Kette G1 · G2 · G3 · G4 mit 5, 10, 10. Packungen: G0 30 MB, G1 14 MB, G2 38 MB, G3 141 MB; G4 nur zur Probe. Sonden: `zu.SyltOst` geschlossen, `offen.Strand` offen |
| 3 `U2Profile` (Exit 1) | nicht gestartet: `Module jdk.compiler not in boot Layer` – das `java` im Pfad ist eine Laufzeit ohne Übersetzer und kann keine Quelldatei starten |

**`U2Profile` bei Claude** auf Kopien der gebackenen Kacheln (1 m: alle 81; 10 m: sechs über G3; 100 m: alle neun), `docs/status/Status_U2a_3b.txt`, Bild `Status_U2a.png`:

| Prüfstein | Grenze [G] | Ergebnis |
|---|---|---|
| Stufen | 1 m, 10 m, 100 m | alle drei |
| Höhen an Ecken und Mitte von G3 | endlich, −60 … 80 m | −13,99 · 1,48 · −14,88 · 3,49 · −10,46 m |
| Kante gegen `h_kante`, 3 074 Stellen | ≥ 99 % innerhalb 0,05 m | 100,00 %, größte Abweichung 0,00 m |
| Fuß gegen `h_fuss` | ≥ 99 % innerhalb 0,05 m | 100,00 %, größte Abweichung 0,00 m |
| Wasserlinie N 6 088 000 / 6 089 500 / 6 091 000 | ± 150 m | −28 / −35 / +32 m |
| Tiefe 8 km davor | ± 1,5 m | −14,28 / −13,74 / −14,09 m (v1.0 −13,2 / −13,3 / −13,7) |
| Naht, größter Sprung je Meter | ≤ 0,5 m | 0,32 / 0,15 / 0,24 m |

- Höchster Punkt bis 400 m landwärts: 19,11 m (N 6 088 000), 29,28 m (N 6 089 500), 12,84 m (N 6 091 000); v1.0 nennt +17 bis +21 m und +23 bis +32 m. Höchste Kante 38,77 m, im Stapel 38,77 m.
- **13 Prüfsteine, alles in Ordnung.**

**Befunde aus dem Lauf**

- **Rauheit ohne DTK5:** Fläche je Klasse (1 m): Watt 14,06 · Sand 2,22 · Fenne 0 · Salzwiese 41,42 · Deich 0,22 · Warft und Bebauung 10,37 · Wasser 12,70 · Deckwerk 0,01 km². Geest, Dünen und Heide laufen also als „Salzwiese“ (n = 0,035). Das ist der bekannte Mangel; die Klassen von Sylt sind Sache von U2b.
- **Bauwerke:** Unter den 21 Linien sind Wälle auf dem Kliff (way/1456028342–345 bei O 456 870, N 6 088 700, Krone 21 m) und acht „niedrige Stellen ohne Siel“ bei Wenningstedt und Westerland. Für das Wasser ohne Belang, solange der Pegel darunter bleibt; in U4 ansehen.
- **Saum:** größte Verschiebung 4,89 m zwischen DGM1 2024 und TrilaWatt 2021. Wo, ist nicht gemessen; vor dem Kliff bleibt der Sprung je Meter unter 0,32 m.
- **Platz:** `D:\Daten\Sylt\gebiet` 3,96 GB, davon 1,85 GB das entpackte TrilaWatt in `quellen`; dazu 160 MB Geofabrik.

**Abweichung 1: `U2Profile` auf dem Ryzen.** `java <Datei>.java` braucht das Modul `jdk.compiler`. Berichtigt: `tools/klassen/U2Profile.class` (bei Claude mit `javac --release 21` aus `tools/U2Profile.java` übersetzt), `lauf_U2a.cmd` startet die Klasse. Auf dem Ryzen noch nicht gelaufen.

**Abweichung 2: OpenStreetMap aus Geofabrik statt Overpass.** Sylts Kopie des Kartenwerkzeugs trägt seit 17:31 einen Ausweich (`osm_aus_pbf`, `_osm_aus_geojson`, dritte Adresse `lz4.overpass-api.de`), der nicht von Claude stammt. Gelesen und an der Datei geprüft:

- Was gleich bleibt: Punkte mit Tags, Linien, Flächen mit allen Tags (auch aus `other_tags`); die 21 Deichlinien (6 `dyke`, 6 `embankment`, 9 `embankment=yes`) sind da; die Aufbereitung liest die Datei ohne offene Ringe.
- Was anders ist: (a) Jeder Ring einer Fläche wird ein eigener Weg mit denselben Tags; **Löcher werden so zu gefüllten Flächen**. In der Datei 162 solche Ringe, zusammen 310 km², fast alles Grenzen von Nationalpark und Schutzgebieten; an Klassen des Bodens 0,5 km² (Siedlung 0,24, Feuchtgebiet 0,09, Heide 0,09, Wasser 0,04). (b) 13 691 Objekte tragen erfundene negative Nummern; die Namen im Protokoll (`way/…`) stimmen dort nicht mit OSM. (c) Der Stand der Daten fehlt („Geofabrik PBF“ ohne Datum).
- Für U2a ohne Folgen (Deiche sind Linien; die Klassen werden in U2b neu gemacht). **Vor U2b** entweder Overpass noch einmal versuchen oder den Ausweich so ändern, dass Flächen mit Löchern als Multipolygon in die Datei kommen (Frage F25).
- Das Netz war am 09.12. durchweg unruhig: auch der Auszug von Geofabrik brauchte sechs Wiederaufnahmen.

**U2a abgenommen (09.12.2026 18:01). F25: A.**

**F25 A gebaut, 09.12.2026** (`Sylt/tools/kartenmaterial/kartenmaterial.py`)

- `_osm_aus_geojson`: Punkte als `node`, Linien als `way`; Flächen aus einem geschlossenen Weg als `way` mit dessen Nummer (`osm_way_id`), Flächen aus einer Relation als `relation` mit ihren Ringen als Gliedern – der Leser der Aufbereitung füllt gerade-ungerade, Löcher bleiben Löcher. Sortiert wie bei Overpass.
- `_pbf_stand`: Stand des Auszugs aus dem Kopf der PBF-Datei; steht als `timestamp_osm_base` in der Datei.
- `_osm_tags`: Das Muster für `other_tags` verlangte zwei Backslashes statt einem; Werte mit Anführungszeichen gingen verloren. Berichtigt.
- Die Schicht `multilinestrings` (Routen) entfällt: Solche Relationen liest der Renderer auch aus Overpass nicht.
- Neuer Befehl `osm-pbf`: schneidet `osm_szene.json` ohne Overpass neu aus dem Auszug und ersetzt die Datei.
- **Bei Claude geprüft** mit GDAL 3.12 am Auszug vom Ryzen (Stand 2026-12-08T21:21:32Z), Gebiet `sylt_szene`: 6 533 Punkte, 15 781 Wege, 97 Relationen mit 161 Löchern, keine erfundene Nummer. `Osm.lies`: 6 528 Punkte, 10 165 Flächen, davon 97 aus Relationen und 72 mit mehreren Ringen, keine offenen Ringe; die Summen der Ringflächen je Art sind dieselben wie in der alten Datei. Auf dem Ryzen läuft `ogr2ogr` statt der Bibliothek: das zeigt der Nachlauf.
- **Nachlauf `tools\lauf_U2a2.cmd`:** 1 `osm-pbf` · 2 Aufbereitung wie U2a · 3 `U2Profile` aus `tools\klassen` (prüft zugleich die Berichtigung zu Abweichung 1). Erwartet: 21 Deichlinien und 854 Kanten wie bisher, Flächen je Klasse um wenige Hundertstel km² anders, 13 Prüfsteine.

**Befund U2b, 09.12.2026 (gelesen, nichts gebaut)**

Was die Schritte der Aufbereitung für das Land tun und was Sylt davon tragen kann:

| Schritt | Was er macht | Braucht | Für Sylt |
|---|---|---|---|
| `rauheit` | acht Klassen zu 1 m und 10 m, fest in `Rauheit` (Watt, Sand, Fenne, Salzwiese, Deich, Warft und Bebauung, Wasser, Deckwerk); Grünland im Deichring = Fenne, sonst Salzwiese | OSM, Bauwerke, DTK5 (wenn da) | **Düne, Heide, Kliff, Geest fehlen.** Im Lauf U2a wurden 41 km² Land zu „Salzwiese“ |
| `luftbild` | Albedo je Klasse und Struktur zu 1 m aus DOP20, geeicht gegen Sentinel-2 über „beständigen“ Klassen (fest: Fenne, Salzwiese, Deich) | `rauheit/1m`, DOP20 RGBI, eine Szene Sentinel-2 | DOP20: 94 Kacheln in G3 (je 100 MB). Sentinel-2: Hooges Kachel 32UMF reicht bis N 6 100 km und deckt G3; die Szene vom 01.05.2026 hat die Bänder B02–B04. Die Eichklassen müssen die neuen Klassen kennen |
| `gebaeude` | Häuser aus LoD2 als Körper; Regel „Reet, außer flach“, Farbe des Dachs aus dem DOP20 | `luftbild`, LoD2, OSM | LoD2: 108 ZIPs. v1.0 führte 15 162 Häuser (545 287 Dreiecke) von Westerland bis Kampen; OSM nennt in G3 7 935 Gebäude. Hooge hat eine Größenordnung weniger – Last im Bild ungemessen |
| `gestalt` | Karte zu 0,5 m: Gras nach Klasse, Wasser in Gräben, Wegbeläge, Brücken; Körper (Lahnung, Buhne, Anleger) | `rauheit/1m`, OSM | Wege und Brücken braucht Sylt (Zu Fuß, Treppe, Bohlenweg). Kacheln entstehen nur, wo Fenne, Salzwiese, Deich, Warft oder Deckwerk liegt – das muss für die neuen Klassen gelten |
| `gehoelz` | Kronen aus bDOM − DGM1 und NDVI; Art nach Regel aus sechs Arten der Hallig (Esche, Schwarzerle, Eberesche, Salweide, Holunder, Hundsrose) | `gebaeude`, `gestalt`, bDOM, DOP20 | bDOM: 94 Kacheln in G3. Kiefer, Birke, Kartoffelrose gibt es weder in der Regel noch im Bild (`render.bewuchs`) |
| `brandung` | Kanten der Brandung: Böschungen mit Fuß unter `brandung.fuss_max`; Art aus der Gestalt (Deckwerk, Warft, Deich) | `gestalt` | Kliff- und Dünenfuß sind dort keine Art. Gehört sachlich zu U5 (Brandung und Strand) und U7 (Kliff) |
| `zonen` | Zonen der Salzwiese aus der Überflutung eines Laufs | einen Lauf über Spring und Nipp | erst nach U4; Salzwiese liegt nur an der Wattseite |

- **Wer die Klassen liest:** `core.gitter.Gebiet` (Manning-n aus `klassen.txt`) und `core.szene.Boden` (Albedo je Klasse) lesen die Liste aus der Datei und sind nicht auf acht festgelegt. Fest verdrahtet sind `Rauheit` (Namen, Zuweisung), `Luftbild` (Eichklassen), `Korn` (welche Klassen Land sind), `Gestaltkarte` und was Gras zeichnet (`physics.vegetation`, `render.bewuchs`, `core.szene.Zonen`).
- **Was v1.0 hat:** `daten/kern/klasse.u8`, 4 096² zu 1 m, 13 Arten (See, Watt, Strand, nasser Sand, Kliff, Düne, Heide, Gebüsch, Wiese, Siedlung, Weg, Strandhafer, Dach), aus DOP20, NDVI, bDOM, Höhe, Neigung und Abstand zur Wasserlinie. Anteile im Kern: See 32 %, Heide 22 %, Wiese 11 %, Düne und Gebüsch je 5 %.
- **Was OSM hat** (Auszug vom 08.12.; ganze Flächen, die G3 berühren, nicht auf G3 beschnitten – die Zahlen sind obere Grenzen): Heide 23,5 km² (73 Flächen), Feuchtgebiet und Watt 229 km², Wiese 13,7, Siedlung 9,8, Strand 3,0, Wasser 3,5, Sand 0,9, Wald 1,0, Gebüsch 0,6 km², 7 935 Gebäude.
- **Bewuchs:** Heide und Dünengras als Halme oder Sträucher stehen in keiner Stufe; U6 nennt nur den Strandhafer. Vorschlag: U6 nimmt die Heide dazu; bis dahin tragen Albedo und Struktur aus dem Luftbild das Bild.

**Zuschnitt U2b** (Vorschlag, gilt mit den Antworten)

- **U2b1 Klassen (Renderer, Sylt):** `Rauheit` nimmt weitere Klassen aus dem Rezept an; Zuweisung für Sylt; `Luftbild`, `Korn`, `Gestaltkarte` lernen die Liste. Prüfstein: Hooges Gebiet backt Byte für Byte wie vorher (`klassen.txt`, `rauheit/`); Sylt: Fläche je Klasse, Klassenbild neben dem Luftbild, Kliff als Band an `kante.csv`.
- **U2b2 Luftbild, Häuser, Gestalt, Gehölz (Sylt):** Rezept ergänzen, Lauf, Prüfbilder; Häuser gegen `bauten.bin` von v1.0 (Zahl und Lage).
- Nicht in U2b: `brandung` (U5), `zonen` (nach U4), Bewuchs von Heide und Düne (U6).

**Fragen F26–F31** (A ist die Empfehlung)

- **F26 Klassen im Kern:** A fünf weitere Klassen per Rezept – 9 Düne, 10 Heide, 11 Kliff, 12 Wiese (Geest), 13 Gehölz –, Hooge bleibt bei acht · B Sylt auf die acht abbilden (Düne → Sand, Heide und Wiese → Salzwiese): kein Eingriff in den Renderer, aber Heide sieht aus und rechnet wie Salzwiese.
- **F27 Woher die Klassen** (F24 A gilt): A in ganz G3 aus OpenStreetMap, darüber im Kern von v1.0 `klasse.u8` zu 1 m, das Kliff als Band zwischen Fuß und Kante aus `kante.csv` · B nur OpenStreetMap und `kante.csv` · C die Klassifikation von v1.0 (DOP20, NDVI, bDOM, Neigung) in die Aufbereitung übernehmen und über ganz G3 rechnen: einheitlich, deutlich mehr Arbeit.
- **F28 Häuser, Gebiet:** A zuerst der Norden, 455 000–459 000 × 6 086 000–6 093 000 (Wenningstedt-Nord und Kampen); die Zahl und die Last im Bild misst der Lauf, Westerland kommt dazu, wenn das Tempo hält · B gleich ganz G3 wie v1.0 (15 162 Häuser).
- **F29 Dächer:** A `gebaeude.ausnahmen = farbe`: Reet als Regel, nach der Farbe rote Dächer als Ziegel, flache flach · B alles Reet wie Hooge.
- **F30 Gehölz:** A Kronen aus bDOM und NDVI im Gebiet der Häuser; die Art vorerst aus den sechs vorhandenen nach der Höhe (Platzhalter), Kiefer und Kartoffelrose kommen mit dem Bewuchs in U6 · B Kiefer und Kartoffelrose jetzt in Kern und Bild · C kein Gehölz in U2b.
- **F31 Zuschnitt:** A wie oben (Brandungskanten nach U5, Zonen nach U4, Heide als Bewuchs nach U6) · B alle Schritte aus Abschnitt 6 schon in U2b.

**Lieferumfang:** `gebiet/Sylt.rezept`; das gebackene Gebiet unter `${daten}\gebiet`; Prüfbilder; `docs/QUELLEN.md`.

**Abnahme:** Querprofile bei N 6 088 000, 6 089 500 und 6 091 000 gegen die Werte aus v1.0 (Wasserlinie bei O ≈ 456 000, 456 650, 457 200; Oberkante NHN +17 bis +21 m und +23 bis +32 m; 8 km vor der Küste −13,2 bis −13,7 m); Kante des Kliffs gegen `kante.csv`; Häuser gegen `bauten.bin` (Zahl und Lage); die App startet mit umbenanntem `D:\Daten`.

### U3 — Gerüst (Sylt)

**Lieferumfang:** `Sylt.steuerhaus` (Titel, Unterzeile, Thema Nautik, Arbeitsbereich Betrachten, `menue.start = offen`, `einblendung.start = aus`, Quellen, Katalog), `Sylt.szenen` (Pegel, die neun Ansichten in UTM, ein erstes Szenario), Hauptklasse `com.dan.sylt.Sylt`, Ant-Ziel `klassisch` für v1.0, `Sylt.bat` auf die neue Hauptklasse.

**Abnahme:** Gelände, Wasser und Himmel im Steuerhaus; je Ansicht ein Bild neben dem aus U0; Bilder/s; beide Wünsche in Sylt zu sehen.

### U4 bis U12 — Umriss

| Stufe | Wo | Lieferumfang | Abnahme |
|---|---|---|---|
| **U4** Läufe | Sylt | Szenarien Sommerabend, Xaver, live (F12); Tide, Flachwasser, Seegang ins Archiv | Pegel gegen Messung; Windstau Xaver über 3 m; Rechenzeit |
| **U5** Brandung und Strand | Renderer, Sylt | Brecher über Riff und Rinne, Auflauf, nasser Sand, Spülsaum, Gischt (F13) | gegen v1.0 und die Profile der BAW; 60 Bilder/s auf Mittel |
| **U6** Sand | Renderer, Sylt | `physics.aeolian` im Lauf, `render.flugsand`, Strandhafer | Ansicht „Sandsturm am Strand“; Massenbilanz |
| **U7** Kliff I | Renderer | `render.kliff` | „Am Kliff“ und „Kliffkante“ neben v1.0; Nähte ohne Spalt |
| **U8** Kliff II | Renderer, Sylt | `physics.kliff` am Lauf, Sturzkegel, Chronik des Abbruchs | Regiebuch „Die Sturmflut“; Sandbilanz geschlossen |
| **U9** Türme, Bauten, Leben | Renderer, Sylt | `render.feuer`, Ortsbild, Treppe und Bohlenweg (auch als Wege für Zu Fuß, F14), `render.leben` | Nacht am Leuchtturm; Kennung gestoppt |
| **U10** Wetter und Klang | Sylt | neun Wetterlagen, Gewitter, Seenebel; Brandungslinie, Wind an der Kante, Abbruch | Hörproben neben denen aus v1.0 |
| **U11** Regie, Atlas, Datenbank | Sylt | vier Regiebücher, Lesezeichen, Startseite und Atlas, Schema SYLT ergänzt (F17), der Schreibfehler der Chronik aus 19b | Dauerlauf mit Datenbank ohne Fehler |
| **U12** Schliff | Sylt | README, Abbild (`tools/abbild.cmd`), Vorschauvideo, Dauerlauf, Verbleib von Sylt klassisch | v2.0 |

Jede Stufe ab U4 bekommt vor ihrem Beginn hier einen eigenen Abschnitt mit Lieferumfang, Prüfsteinen und den Fragen, die sie braucht.

## 10. Leistung und Risiken

| Risiko | Was dagegen steht |
|---|---|
| Brandung an offener Küste: höhere Wellen, längerer Strand als im Watt; Rechenzeit des Fensters auf der Radeon 680M | U0 misst auf einem Profil des Weststrands, bevor U5 geplant wird |
| Kliff im Höhenfeld: Überhang und Kehle gehen in der Clipmap nicht | eigenes Netz (F11); Prüfstein „Nähte ohne Spalt“ in U7 |
| Speicher: Hooge läuft mit 12 GB Halde bei 2,8 GB Gebiet | U2 misst das Gebiet von Sylt; G4 notfalls kleiner |
| **Leistung (Befund U0):** Hooge hält mit Seegang 27 bis 33 Bilder/s schon im kleinen Fenster (1115 × 702); v1.0 hält auf Mittel in Full HD je nach Ansicht und Lauf 38 bis 72, in der Sturmflut 34 bis 44. Die Messlatte aus Regel 7 („60 Bilder/s“) hält v1.0 selbst nicht in jeder Ansicht, und der neue Kern liegt mit Seegang deutlich darunter | Messlatte in U3 neu fassen, wenn Sylt im neuen Kern das erste Bild hat: gemessen je Ansicht gegen die Tabelle in U0; vorher keine Zusage |
| Signaturen im neuen Jar | U0 baut v1.0 als Erstes |
| Renderer und Steuerhaus ändern sich mit | Regel 4; `tools\bauen.cmd` von Hooge als Gegenprobe |
| Rohdaten von Hooge fehlen | Freigabe vor U2; U0 und U1 brauchen sie nicht |
| Zwei Fassungen nebeneinander (klassisch und neu) | getrennte Hauptklassen und Ant-Ziele; gemeinsame `lib/` |

## 11. Offene Punkte

- **F26–F31 beantworten** (Abschnitt 9, U2); danach baut Claude U2b1.
- **Nachlauf `tools\lauf_U2a2.cmd`** starten (F25 A; ohne Netz, rund 4 min).
- **U6** um den Bewuchs von Heide und Düne erweitern (Vorschlag aus dem Befund U2b), wenn die Stufe beginnt.
- Erledigt: Lauf U2a (zweiter Lauf 17:32–17:49), ausgewertet.
- **ERA5 für 07/2026** laden (`tools\lauf_U2_era5.cmd`); eilt nicht, gebraucht ab U2c.
- **Netz:** OpenStreetMap und ERA5 lädt das Kartenwerkzeug auf dem Ryzen; Claudes Umgebung kommt an diese Dienste nicht.
- **Nicht committet:** die Änderungen in Steuerhaus (sechs Dateien) und Renderer (eine Datei), in Sylt die Läufe U1 und U1b, ihre Statusdateien, die Dateien von U2a (`gebiet/`, `tools/kartenmaterial/`, `tools/U2Profile.java`, `tools/klassen/`, `tools/lauf_U2a.cmd`, `lauf_U2a2.cmd`, `lauf_U2_era5.cmd`), ihre Statusdateien und das Werkbuch.
- **Bekannte Abweichung von Sylt klassisch** (mit U0 abgenommen): „Uwe-Düne: Brandung fern“ in `ant pruefung`. `SoundscapeCheck` ist seit dem Lauf U1 erledigt.
- **Commits macht Daniel selbst** (entschieden 09.12.). Claude committet und pusht nichts.
- **Datenbank:** `ant startdaten` schreibt nur die Datei `db/sql/04_startdaten.sql` neu. Ein bestehendes Schema SYLT behält die 956 alten Presetwerte, bis die Startdaten dort neu eingespielt werden; das ist Sache von U11.
- **Rückweg zu v1.0:** `_transfer/Renderer_v1.0_2026-10-28.jar` nach `lib/Renderer.jar` kopieren und `_transfer/04_startdaten_v1.0.sql` nach `db/sql/04_startdaten.sql`.
- **`D:\Daten\HalligHooge`** freigeben, spätestens vor U2.
- Die Festlegungen in 2.3 gelten, wenn nichts anderes kommt.
- Ein zweiter Fragenblock (ab F19) kommt mit U4: Zuschnitt der Läufe, Brandung, Kliff.

## 12. Fortschritt

| Datum | Stufe | Stand | Renderer.jar | Steuerhaus.jar |
|---|---|---|---|---|
| 09.12.2026 | – | Prompt und Werkbuch angelegt; F1–F18 alle A | 07.12.2026, 84 MB | 06.12.2026, 3,1 MB |
| 09.12.2026 | U0 | freigegeben; `lib/`, Klassenpfad, Ziel `jars`, `lauf_U0.cmd`; v1.0 übersetzt gegen das heutige Jar ohne Fehler; Lauf auf dem Ryzen offen | 07.12.2026, MD5 `7ec2aa85…` | 06.12.2026, MD5 `11f133ae…` |
| 09.12.2026 | U0 | Lauf U0 (12:55–13:06): Bau, CoreCheck, GpuCheck, zehn Bilder, HalligHooge in Ordnung; `ant pruefung` Exit 1, zwei Ursachen behoben (`Pruefung.java`, `ant startdaten` im Nachlauf); Nachlauf `lauf_U0b.cmd` offen | unverändert | unverändert |
| 09.12.2026 | U0 | Nachlauf U0b (14:53–15:02): `ant pruefung` 266 von 268, zwei bekannte Abweichungen (Uwe-Düne seit 29.10.; `SoundscapeCheck` im Renderer); altes und neues Jar geben dasselbe Bild und dasselbe Tempo; `lib/*` aus dem Git-Index. **Zur Abnahme** | unverändert | unverändert |
| 09.12.2026 | U0 | **abgenommen** (15:18) mit zwei bekannten Abweichungen; Stand von Daniel committet (`d8dc0e7`); U1 freigegeben | unverändert | unverändert |
| 09.12.2026 | U1 | gebaut: Menüleiste wegklappbar (F10, Griff, Alt), `einblendung.start`, `einblendung.umfang`, `SoundscapeCheck` berichtigt; bei Claude geprüft (Fenster 19 Schritte, 4 Prüfsteine, Importregel); Lauf U1 und Sichtprüfung offen | wird im Lauf neu gebaut | wird im Lauf neu gebaut |
| 09.12.2026 | U1 | Lauf U1 (15:32–15:44): Bau, `SoundscapeCheck`, `SteuerhausCheck` (103), U1-3 und Prüfstein 6 in der App in Ordnung; Proben zu kurz (kein Bild), Nachlauf U1b offen. Sichtprüfung: passt | 09.12.2026, 84 475 967 Bytes, MD5 `536abb85…` | 09.12.2026, 3 145 605 Bytes, MD5 `bd52fac4…` |
| 09.12.2026 | U1 | Nachlauf U1b (16:02–16:05): drei Starts Exit 0; HUD an 6 Kacheln, HUD aus 0; Menüprobe im laufenden Bild zweimal ok. **Zur Abnahme** | unverändert | unverändert |
| 09.12.2026 | U1 | **abgenommen** (16:07) | 09.12.2026, MD5 `536abb85…` | 09.12.2026, MD5 `bd52fac4…` |
| 09.12.2026 | U2 | freigegeben; Befund zu den Quellen und Vorschlag zum Zuschnitt (G3 700 × 850, G4 1 000²); Fragen F19–F24 offen; nichts gebacken | unverändert | unverändert |
| 09.12.2026 | U2a | F19–F24 alle A; Rezept, Kartenwerkzeug (Kopie), `U2Profile`, `lauf_U2a.cmd`, `lauf_U2_era5.cmd`; Rezept und Kette bei Claude gelesen, Profile gegen Hooges Stufe 10 m geprobt; Lauf auf dem Ryzen offen | unverändert | unverändert |
| 09.12.2026 | U2a | Lauf U2a (16:24–16:30): Abbruch in Schritt 1, Overpass lieferte viermal nur zum Teil; nichts gebacken. Kartenwerkzeug (Sylts Kopie) holt die Szene jetzt in 3 × 3 Teilen mit zweitem Server; Nachlauf offen | unverändert | unverändert |
| 09.12.2026 | U2a | zweiter Lauf (17:32–17:49): OSM über Geofabrik/GDAL statt Overpass (Ausweich nicht von Claude); Aufbereitung Exit 0 in 127,5 s, G0–G3 gebacken; `U2Profile` startete auf dem Ryzen nicht, bei Claude auf Kopien 13 von 13 Prüfsteinen. **Zur Abnahme** | 09.12.2026, MD5 `536abb85…` | unverändert |
| 09.12.2026 | U2a | **abgenommen** (18:01); F25 A gebaut (Löcher als Multipolygon, Datum des Auszugs, Befehl `osm-pbf`), Nachlauf `lauf_U2a2.cmd` offen | unverändert | unverändert |
| 09.12.2026 | U2b | freigegeben; Befund (der Kern kennt nur die acht Klassen der Hallig), Zuschnitt U2b1/U2b2, Fragen F26–F31 offen; nichts gebaut | unverändert | unverändert |
