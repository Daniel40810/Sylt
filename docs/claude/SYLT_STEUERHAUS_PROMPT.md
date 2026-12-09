# Sylt 2 — Planungsprompt: Umstieg auf den neuen Kern und das Steuerhaus

> **Zweck dieser Datei:** Aus ihr erstellt Claude das Werkbuch für den Umstieg von Sylt v1.0 auf den überarbeiteten Renderer und das Steuerhaus.
> Noch **kein Code, keine Skripte**. Zuerst wird geplant: Ausgangspunkt klären, Themen und Struktur festlegen, offene Fragen stellen. Programmiert wird erst, wenn Stufe U0 freigegeben ist.
>
> Stand: 09.12.2026 · NetBeans-Projekte `Sylt`, `Renderer`, `Steuerhaus`, Vorlage `HalligHooge` (alle unter `C:\Users\Dan40810\Documents\NetBeansProjects`) · Rohdaten jetzt `D:\Daten\Sylt`

---

## 1. Auftrag

Sylt v1.0 (28.10.2026) ist eine eigene Anwendung auf JOGL/OpenGL 4.3. Seit HalligHooge gibt es im Renderer einen Kern, auf dem Physik und Bild auf der Grafikkarte miteinander rechnen (Vulkan 1.3), und mit dem Steuerhaus einen Werkzeugkasten für Szenen-Apps. **Sylt soll eine Szenen-App werden:** Manifest, Szenendatei und wenige Zeilen Java, das Bild aus `com.dan.lauf`, Fenster und Bedienung aus dem Steuerhaus.

Zwei Wünsche zur Bedienung gehören fest dazu:

1. **Das Menü ist wegklappbar** – die Menüleiste oben und das Bedienfeld.
2. **Das HUD ist beim Start abgeschaltet** und bei Bedarf anwählbar – bei jedem Start aus, die Auswahl der Teile bleibt gemerkt.

Detailtreue und Physik bleiben der Maßstab. Was v1.0 zeigt (Brandung, Flugsand, Kliff und Abbruch, Türme, Wetter, Leben, Klang, Regie, Chronik), soll am Ende auch die neue Fassung zeigen; was der neue Kern dazu bringt (Zu Fuß, Atlas, Gezeitenkalender, Sonden, Video 4K, Vergleich), kommt hinzu.

## 2. Entscheidungen vom 09.12.2026

| Nr. | Entscheidung |
|---|---|
| E1 | **Weg 2 in Stufen:** Sylt ganz auf den neuen Kern, Stufe für Stufe. Kein Zwischenschritt „Steuerhaus-Hülle um das alte GL-Bild“. |
| E2 | **Menü:** Menüleiste **und** Bedienfeld wegklappbar. |
| E3 | **HUD:** bei **jedem** Start aus; die Auswahl der Teile bleibt gemerkt. |
| E4 | Ordner `Renderer`, `Steuerhaus`, `HalligHooge` und `D:\Daten\Sylt` sind für die Arbeit freigegeben. |

## 3. Ausgangslage (geprüft am 09.12.2026)

### 3.1 Sylt v1.0

| Bereich | Stand |
|---|---|
| Bild | JOGL, OpenGL 4.3; `com.dan.sylt.gl` (Renderer, SceneView, Meer, Kliff, BrandungGl, SandGl, Wetter, Unwetter, HudOverlay …) |
| Fenster | `app.SyltApp` (331 Zeilen), `ui.ControlPanel` (1 424 Zeilen, Bedienfeld rechts), eigenes Startbild; **keine Menüleiste** |
| HUD | `gl.HudOverlay`, Taste H: kurz, voll, aus; im Foto mit drin. F11: nur die Szene |
| Element-Pakete aus `Renderer.jar` | `surf`, `sky`, `fracture`, `cloud`, `cliff`, `soundscape`, `ocean`, `dune`, `mudflat`, `flock`, `beacon`, `ground`, `seal`, `wind`, `weather`, `rain`, `lightning`, `fog`, `tide`, dazu `store` (Datenseite) |
| `lib/Renderer.jar` | vom 28.10.2026, 6,8 MB. Die heutige `Renderer/dist/Renderer.jar` (07.12.2026) hat 84 MB |
| Verträglichkeit | Alle 75 Klassen, die Sylt aus dem Renderer importiert, gibt es im heutigen Jar noch. **Geprüft sind nur die Namen, nicht die Signaturen** – ein Bau gegen das neue Jar steht aus (U0) |
| Daten | `daten/` in eigenen Formaten: `gelaende/hoehe.r16`, `kern.r16`, `fern.r16`, `kern/luftbild.rgbi`, `klasse.u8`, `bauten/bauten.bin`, `kliff/band20.*`, `kante.csv`; Prüfsummen in `daten/INHALT.txt` |
| Regie | vier Regiebücher in `scene/regie/` (`abend`, `sturmflut`, `jahr`, `welle`), neun Ansichten und Vorlagen in `camera/Ansichten.java` (Szenenkoordinaten, nicht UTM) |
| Datenbank | Schema SYLT (25 Tabellen, 12 Sichten), `data/` über `com.dan.store`; offener Punkt aus 19b: Schreibfehler der Chronik im Dauerlauf mit Datenbank |

### 3.2 Renderer (Stand 07.12.2026)

Schichten, nur nach unten: `com.dan.core` (nur `java.*`) → `core.gpu` (Vulkan über LWJGL 3.4.3) → `physics.<m>` und `render.<m>` (sprechen nur über Felder des Katalogs) → `com.dan.lauf` (Lauf, Archiv, Bühne) ; daneben `com.dan.aufbereitung` (backt aus Kartenmaterial ein Gebiet). `check-packages` prüft Importe, Shaderpfade und Feldnamen.

- `physics`: `aeolian antrieb atmos auftrieb boussinesq gang gespann gischt hydro scheibe sediment swash tide vegetation waves`
- `render`: `air analysis bau bewuchs brandung frame gespann overlay reference schwimmer seegang terrain water wellenstudio wetter`
- Die Element-Pakete (`surf`, `dune`, `cliff`, `fracture`, `beacon`, `flock` …) liegen weiter daneben: Kern in reinem Java, Bild im Ordner `gl/` mit JOGL. Sie behalten ihren Paketvertrag, bis sie umgebaut werden.
- Vorbilder für den Umbau: `physics.gischt` ist `spray.Parcel`, Zeile für Zeile in die Schicht geholt; `render.bewuchs.baum` ist aus `forest` kopiert.

### 3.3 Steuerhaus (Stand 06.12.2026)

- Kern, `regie`, `analyse` kennen nur `java.*`; `thema` und `ui` kennen FStyle; **nur `buehne` kennt `com.dan.lauf`** (`Szenenapp` 3 725 Zeilen). Kein Paket kennt ein Projekt. `SteuerhausCheck` prüft die Importregel.
- Docks: links Katalog (F4), rechts Bedienfeld (F2), unten Zeitleiste (F3) – **alle schon wegklappbar** (Griff klicken) und in den Einstellungen gemerkt. F11: nur das Bild.
- **Menüleiste** (`ui.Menueleiste`, aus dem Register der Befehle gebaut): verschwindet heute nur mit F11, zusammen mit allem anderen.
- **Einblendungen** (`buehne.Einblendungen`): Uhr und Pegel, Kompass, Maßstab, Minikarte, Ortsnamen, Farblegende. Hauptschalter F6 (`einblendung.alle`, Vorgabe **an**), Teile je Arbeitsbereich unter „Ansicht › Einblendungen“ (Vorgabe Betrachten: Uhr und Kompass). Wer einen Teil anwählt, schaltet den Hauptschalter ein.
- Einstellungen je App in `%USERPROFILE%\.steuerhaus\<Titel>\einstellungen.properties`.
- Belegte Funktionstasten: F1, F2, F3, F4, F6, F9, F11. Frei: F5, F7, F8, F10, F12.

### 3.4 HalligHooge als Vorlage

| Datei | Inhalt |
|---|---|
| `src/com/dan/hallighooge/HalligHooge.java` | die ganze App: `Szenenapp.starten(MANIFEST, args)` |
| `src/szenen/Hooge.steuerhaus` | Manifest: Titel, Logo, Thema, Quellen, Katalog, Regiebücher, Vorschau, Zu Fuß |
| `src/szenen/Hooge.szenen` | 654 Zeilen: Ort der Daten, Gebiet, Pegel, Ansichten (UTM, Höhe `boden`/`nhn`), Szenarien (Archiv oder live, Wetter, Schwimmer) |
| `gebiet/Hooge.rezept` | 170 Zeilen: Quellen, Gitterkette G0–G4, Naht, Bauwerke, Rauheit, Pegel, Lizenzen |
| `daten/gebiet/` | das gebackene Gebiet, 2,8 GB (`G0`–`G3`, `gelaende`, `luftbild`, `bau`, `brandung`, `sediment`, `tide`, `wind`, `vegetation` …) |
| `docs/claude/HALLIGHOOGE_WERKBUCH.md` | das Werkbuch als Datei im Projekt |

Start: `java --enable-native-access=ALL-UNNAMED -Xmx12g -jar dist\HalligHooge.jar`. Bauen der drei Projekte zusammen: `tools\bauen.cmd` in HalligHooge.

**Wichtig für Sylt:** Hooges Gitter G2 reicht von O 428 000 bis 502 000 und N 6 011 000 bis 6 097 000 und schließt List ein. Das Rote Kliff (O 455–458 km, N 6 088–6 092 km) liegt also **innerhalb** von Hooges G0, G1 und G2. Die Rohdaten dazu (TrilaWatt, EMODnet, GEBCO, EOT20, ERA5, EasyGSH) liegen laut Rezept unter `D:\Daten\HalligHooge` – dieser Ordner ist noch nicht freigegeben.

### 3.5 Rohdaten `D:\Daten\Sylt`

Umgezogen von `C:\Daten\Sylt`. Vorhanden: `DGM1/` (369 Einträge, XYZ, 1 m), `DOP20/` (258, RGBI), `bDOM/` (258), `LOD2/` (108 ZIPs und die Übersicht). Die Aufbereitung des Renderers liest DGM1 Schleswig-Holstein, GeoTIFF, CityGML und OSM selbst. Der BAW-Zuschnitt aus v1.0 liegt in `Sylt/templates/rasters_BAW/`.

Die Regel aus v1.0 bleibt: **Die App liest nie Rohdaten**, nur das gebackene Gebiet und die Archive der Läufe.

## 4. Bestandsaufnahme: Was Sylt braucht und was da ist

Grundlage: READMEs und Klassenlisten der Module, **keine Probeläufe**. Im Werkbuch je Zeile nachzuprüfen.

| Sylt v1.0 | Im neuen Kern | Stand |
|---|---|---|
| Gelände, Luftbild, Klassen | `aufbereitung`, `render.terrain` | da; Gebiet neu backen |
| Himmel, Sonne, Mond, Sterne | `render.air`, `core.astro` | da; Sterne und Milchstraße zu prüfen |
| Wolken, Regen, Gewitter | `render.wetter`, `lauf.Wetterlage` | da; Nebel und Seerauch zu prüfen |
| See und Seegang | `physics.waves`, `render.seegang`, `render.water` | da |
| Brandung, Auflauf, Gischt | `physics.boussinesq`, `physics.swash`, `physics.gischt`, `render.brandung`, `lauf.Auflauf` | da, aber für Watt, Böschungen und das Wellenstudio gebaut; offener Sandstrand mit Riff und Rinne zu prüfen |
| Pegel, Windstau, Sturmflut | `physics.tide`, `hydro`, `antrieb` | da; Läufe für das Kliff neu rechnen |
| Flugsand | `physics.aeolian` (nur Prozessor) | Physik da; Bild (Körner, Rippel, Kammfahnen) fehlt |
| Häuser aus LOD2, Bewuchs, Strandhafer | `render.bau`, `render.bewuchs`, `physics.vegetation` | da; Ortsbild Kampen und Strandhafer zu prüfen |
| Kliff: Schichten, Grasnarbe, Hohlkehle, Abbruch | – (Kerne von `cliff`, `fracture` in reinem Java) | **fehlt**: Bildmodul und Kopplung an den Lauf |
| Kampener Leuchtturm, Quermarkenfeuer | nur Lichter für Schiffe und Tonnen (`lauf.Lichter`) | **fehlt**: Turm, Kennung, Strahl im Dunst (Kern von `beacon`) |
| Möwen, Sanderlinge, Seehund, Galloways, Strandkörbe | – (Kerne von `flock`, `seal`, `herd`, `beachchair`) | **fehlt** |
| Klang | Steuerhaus `ton`, `lauf.Uferton`, `soundscape` | Grundlage da; Brandungslinie und Abbruch zu prüfen |
| Regie, Kino, Fahrten | Steuerhaus `regie`, Kino auf `com.dan.kino` | da; vier Regiebücher umschreiben, Ansichten nach UTM |
| Datenbank, Chronik | `com.dan.store`; Steuerhaus `chronik`, `messung` | da; Chronik der Abbrüche anpassen |
| Bedienfeld, HUD, Startbild | Steuerhaus | da, plus die zwei Wünsche (Abschnitt 5) |

## 5. Die zwei Wünsche, genau gefasst

Beide entstehen **im Projekt Steuerhaus**, damit HalligHooge sie auch hat. HalligHooge darf sich dabei nicht ändern, solange sein Manifest nichts Neues setzt.

### 5.1 Menü wegklappbar

- Neuer Befehl „Ansicht › Menüleiste“ als Schalter mit eigener Taste (Frage F3). Er steht auch in der Befehlspalette (Strg+K), damit er ohne Leiste erreichbar bleibt.
- Eingeklappt bleibt ein schmaler Griff wie bei den Docks; ein Klick klappt auf (Frage F4).
- Der Zustand steht in den Einstellungen (`menue.offen`), die Vorgabe für den ersten Start im Manifest (`menue.start = offen | zu`).
- F11 bleibt, wie es ist, und stellt danach den Zustand von vorher wieder her.
- Das Bedienfeld (F2), der Katalog (F4) und die Zeitleiste (F3) klappen schon. Zu prüfen ist nur, ob sich ihr Zustand nach F11 und nach einem Wechsel des Arbeitsbereichs richtig wiederfindet.
- Popups der Leiste bleiben schwergewichtig (über der Vulkan-Fläche).

### 5.2 HUD beim Start aus

- Neuer Schlüssel im Manifest: `einblendung.start = aus | an | gemerkt` (Vorgabe `gemerkt`: wie heute). Sylt setzt `aus`.
- Mit `aus` steht der Hauptschalter (F6) bei **jedem** Start auf aus, gleich was zuletzt galt. Die Auswahl der Teile je Arbeitsbereich bleibt gemerkt.
- Anwählen: F6 schaltet die gemerkte Auswahl ein; ein Teil unter „Ansicht › Einblendungen“ schaltet ihn und den Hauptschalter ein (das tut der Code schon).
- Regiebücher schalten ihre Einblendungen weiter selbst (`einblendung alle|aus|<teile>`).
- Das technische HUD aus v1.0 (Bilder/s, GPU- und CPU-Zeit) kommt nicht ins Bild, sondern ins Paneel der Leistung (`buehne.LeistungPaneel`).
- Umfang von „aus“: Frage F6.

## 6. Regeln für den Bau

1. **Neue Module entstehen im Renderer**, wie `surf` und `dune` im Oktober (Frage F10). Schichtregel und `check-packages` gelten; jedes Modul hat README, einen `…Check` ohne Fenster und ein Attest in `docs/status/`.
2. **Kerne der Element-Pakete werden in die Schichten geholt**, nicht neu erfunden (`fracture`, `cliff`, `beacon`, `flock` …). Das alte Paket bleibt unverändert stehen: Lighthouse, Thunder und Sylt v1.0 hängen daran.
3. **Steuerhaus bleibt allgemein:** Kein Paket kennt ein Projekt. Was nur Sylt braucht, steht im Manifest, in der Szenendatei oder im Projekt Sylt.
4. **HalligHooge ist die Gegenprobe:** Nach jeder Änderung an Renderer oder Steuerhaus laufen `SteuerhausCheck` und ein Start von HalligHooge.
5. **v1.0 bleibt lauffähig**, bis die neue Fassung abgenommen ist (Frage F2).
6. **Selbst prüfen statt behaupten**, Befunde **belegt**, **gemessen** oder **gestaltet [G]**, Statusbild je Stufe – wie bisher.
7. **Leistung von Anfang an messen:** Ryzen 7 7735HS, Radeon 680M, 64 GB. v1.0 hielt auf „Mittel“ 60 Bilder/s in Full HD; das ist die Messlatte.

## 7. Stufenplan — Entwurf (im Werkbuch verfeinern)

| Stufe | Wo | Inhalt | Abnahme |
|---|---|---|---|
| **U0** Bestand und Bau | Sylt | v1.0 gegen das heutige `Renderer.jar` bauen und starten; `lib/` um `Steuerhaus.jar` und LWJGL ergänzen; `GpuCheck` auf dem Ryzen; die Tabelle aus Abschnitt 4 Zeile für Zeile nachprüfen | v1.0 läuft wie zuvor; Tabelle mit Belegen |
| **U1** Menü und HUD | Steuerhaus | Abschnitt 5 | in HalligHooge zu sehen; HalligHooge ohne neuen Schlüssel unverändert |
| **U2** Gebiet | Sylt, Aufbereitung | `Sylt.rezept`; Gitterkette (Frage F8); Land aus DGM1, Grund aus TrilaWatt, Luftbild, Häuser, Gehölz, Kanten der Brandung | Prüfbilder; Querprofile gegen die aus v1.0 |
| **U3** Gerüst | Sylt | `Sylt.steuerhaus`, `Sylt.szenen`, neue Hauptklasse; die neun Ansichten in UTM; Gelände, Wasser, Himmel im Steuerhaus | erstes Bild; Vergleich mit v1.0 je Ansicht |
| **U4** Läufe | Sylt | Szenarien (Frage F12): Sommerabend, Sturmflut Xaver, live; Tide, Flachwasser, Seegang ins Archiv | Pegel gegen Messung; Windstau Xaver |
| **U5** Brandung und Strand | Renderer, Sylt | Brecher über Riff und Rinne, Auflauf, nasser Sand, Spülsaum, Gischt | gegen v1.0 und die Profile der BAW; Bilder/s |
| **U6** Sand | Renderer, Sylt | Flugsand im Lauf, Bild dazu (Fahnen, Rippel), Strandhafer | Sandsturm-Ansicht; Bilanz |
| **U7** Kliff I | Renderer | Bildmodul für das Kliff: Schichten, Grasnarbe, Findlinge; steile Wand über dem Höhenfeld | Ansichten „Am Kliff“, „Kliffkante“ |
| **U8** Kliff II | Renderer, Sylt | Hohlkehle und Abbruch am Lauf: Sandbilanz, Sturzkegel, Chronik | Regiebuch „Die Sturmflut“ |
| **U9** Türme, Bauten, Leben | Renderer, Sylt | Leuchtfeuer, Ortsbild, Treppe, Strandkörbe, Möwen, Sanderlinge, Seehund, Galloways | Nacht am Leuchtturm |
| **U10** Wetter und Klang | Sylt | neun Wetterlagen, Nebel, Gewitter; Brandungslinie, Wind, Abbruch | Hörproben |
| **U11** Regie, Atlas, Datenbank | Sylt | vier Regiebücher, Lesezeichen, Startseite und Atlas, Schema SYLT, Chronik; der Schreibfehler aus 19b | Dauerlauf mit Datenbank |
| **U12** Schliff | Sylt | README, Abbild (`tools/abbild.cmd`), Vorschauvideo, Dauerlauf; Verbleib von v1.0 | v2.0 |

U1 steht früh, weil es klein ist und sich sofort in HalligHooge zeigen lässt.

## 8. Fragen-Kandidaten für das Werkbuch

Nummeriert, je mit A/B(/C) und einer Zeile Begründung. **A ist immer die echte Empfehlung.**

- **F1 Werkbuch:** A Datei `docs/claude/SYLT_WERKBUCH_2.md` (wie HalligHooge) · B das Artefakt „Sylt Werkbuch“ fortschreiben.
- **F2 v1.0:** A bleibt als „Sylt klassisch“ (`SyltApp`, eigenes Ant-Ziel) bis zur Abnahme von v2.0 · B wird in U3 entfernt.
- **F3 Taste der Menüleiste:** A F10 (unter Windows die Taste der Menüleiste) · B F8.
- **F4 Eingeklappte Leiste:** A schmaler Griff, Alt blendet sie vorübergehend ein · B ganz weg, nur Taste und Palette.
- **F5 Erster Start von Sylt:** A Menüleiste offen, Arbeitsbereich „Betrachten“ · B Menüleiste zu.
- **F6 Umfang von „HUD aus“:** A alle Einblendungen samt Ortsnamen, Sondenmarken und Ortstafeln; Hinweise und Untertitel im Kino bleiben · B nur die Tafeln am Rand.
- **F7 Zeile in der Titelleiste** (Zeit, Pegel): A bleibt immer · B folgt dem HUD.
- **F8 Gitterkette:** A G0–G2 wie Hooge (decken Sylt), neues G3 um den Weststrand, G4 über dem Kern · B eigenes Gebiet von Grund auf.
- **F9 Ort der gebackenen Daten:** A `${daten}` wie in Hooge, einstellbar unter „Datei › Ort der Daten“ · B alles im Projekt.
- **F10 Ort der neuen Module:** A im Renderer · B im Projekt Sylt.
- **F11 Kliff im Bild:** A eigenes Netz für die Wand über dem Höhenfeld (Überhang und Hohlkehle gehen im Höhenfeld nicht) · B nur Höhenfeld.
- **F12 Szenarien:** A Sommerabend, Sturmflut Xaver 5.12.2013, live, dazu Gewitter und Seenebel als Wetter über dem ruhigen Lauf · B nur Sommerabend und Xaver.
- **F13 Brandung:** A phasenaufgelöst im Fenster am Blick (wie `lauf.Auflauf`), draußen spektral · B überall spektral.
- **F14 Zu Fuß:** A ja, mit Treppe und Bohlenweg als Wegen · B aus.
- **F15 Schiffe und Tonnen vor Sylt:** A nein · B ein Kutter und ein Seezeichen.
- **F16 Thema:** A Nautik · B Labor.
- **F17 Datenbank:** A Schema SYLT bleibt, Tabellen werden ergänzt · B neues Schema.
- **F18 Rückfluss:** A Hooge bekommt das Kliff-Modul nicht, aber Menü und HUD · B weiterer Rückfluss.

## 9. Risiken

- **Brandung an offener Küste:** größere Wellen und ein längerer Strand als im Watt; Rechenzeit des Boussinesq-Fensters auf der Radeon 680M.
- **Kliff im Höhenfeld:** `render.terrain` ist eine Clipmap über dem Kachelstapel; eine Wand mit Kehle braucht ein eigenes Netz und saubere Nähte zum Gelände.
- **Speicher:** HalligHooge startet mit `-Xmx12g`; das Gebiet hat dort 2,8 GB.
- **Signaturen:** Der Bau von v1.0 gegen das heutige Jar ist nicht geprüft.
- **Rohdaten von Hooge:** `D:\Daten\HalligHooge` wird für G0–G2 gebraucht und ist noch nicht freigegeben.
- **Zwei Projekte ändern sich mit:** Jede Stufe im Renderer oder Steuerhaus kann HalligHooge treffen (Regel 4).

## 10. Arbeitsanweisung an Claude

1. **Sichten:** Sylt (README, `gl/`, `scene/`, `camera/Ansichten.java`, `scene/regie/`, `data/`), Renderer (READMEs von `core`, `lauf`, `aufbereitung` und aller Module aus Abschnitt 4), Steuerhaus (`src/com/dan/steuerhaus/README.md`, `ui/`, `buehne/Szenenapp.java`, `buehne/Einblendungen.java`), HalligHooge (Manifest, Szenendatei, Rezept, Werkbuch Teil B und die Teile zu Seegang und Wetter).
2. Das **Werkbuch** anlegen (Form nach F1): Auftrag, Ausgangslage, Bestandsaufnahme mit Belegen, die zwei Wünsche, Regeln, Stufenplan mit Lieferumfang und Abnahme, Risiken, **nummerierte Fragen** (A = Empfehlung), Fortschritt.
3. **Keinen Code und keine Skripte schreiben**, bevor die Fragen beantwortet sind und U0 freigegeben ist.
4. Nach jeder Stufe das Werkbuch fortschreiben, ein Statusbild ablegen und die Stände von `Renderer.jar` und `Steuerhaus.jar` notieren.
5. Die App liest nie Rohdaten. Wer eine neue Rohdatei braucht, ergänzt sie im Rezept und im Quellennachweis.
6. Nichts committen oder pushen, ohne dass Daniel es sagt.
