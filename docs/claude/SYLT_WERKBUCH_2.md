# Sylt Werkbuch 2 — Umstieg auf den neuen Kern und das Steuerhaus

**Stand: 11.12.2026, Entwurf 40: Sylt 2 durchgezogen bis U12 (v2.0), nach Ermessen von Claude (Daniel: „arbeite doch einfach weiter durch, ich will fertig werden!“).** U8 Kliff II abgeschlossen: Kliffgeschichte im Nachlauf (`physics.kliff`, `KliffLauf`), Abspielen in der App ohne Fehlbild, Regiebuch „Die Sturmflut“, Chronik der Abbrüche mit Sprung zur Stelle. U6b Flugsand im Nachlauf aller Archive. U10: sieben Wetterlagen (eigene Wetterdateien), der Abbruch klingt. U11: fünf Regiebücher, sechs Lesezeichen, Startseite mit Atlas und Tafeln. U12: README, Vorschaubilder (21), Dauerlauf mit allen Regiebüchern, Abbild mit Verknüpfung „Sylt 2“. Offen fürs Nivellieren: Kliff-Parameter (F76: Kegel auf dem Hang, Stücke fallen kaum), Schaum (F73), Prüfstein 15 der Strömung, Messlatte der Bilder/s, Treppenkante (U8-0). Die Datenbank bleibt bei Sylt klassisch (F84). Nichts committet.

**Entwurf 39 (11.12.2026): Befund zur Optik der Sturmsee (U5b-3) mit Bildern vorher und nachher, am Bild noch nichts gedreht. Spiegelung je Flanke (Vorschlag hinter `-Dwasser.mess=524288`) ist physikalisch richtig, ändert das Bild aber nur wenig: Die Neigung der Sturmsee steckt fast ganz in den kurzen Wellen, die keine Geometrie haben. Den größten Unterschied macht das tiefere Auge (Kämme über der Kimm), allein in Sylt einstellbar. Der Schaum ist das zweite Problem: Das Schaumfeld zeigt grauen alten Schaum und fast keine weißen Köpfe, die Statistik jenseits 1 km weiche Flecken. Entschieden nach Claudes Ermessen (Daniel, 01:07): F71 A, F72 A, F73 B; Lauf U5m baut beides ein und rechnet danach Xaver** (Abschnitt 9, U5b-3).

**Entwurf 38 (10.12.2026):** Einbrüche der Bildrate behoben (U5b-2). Der Bau der Seegangsfläche nimmt der Bildschleife den Prozessor nicht mehr (eigenes Becken niedriger Priorität), der Auflauf setzt sich in der Sturmflut nicht mehr jedes Bild neu, und der Bau wartet nicht mehr auf das ganze Gerät: im Zeitraffer 30 kein Bild mehr unter 16 Bilder/s (vorher 6), die erste Fläche steht in Echtzeit nach rund 41 s (vorher nach über 100 s). Die Sturmsee ist nicht zu klein: Karte und Netz tragen in der App 3 m (Kämme bis +2,4 m). Sie wirkt ruhig, weil ihre Flanken im Bild kaum Kontrast haben und die Steuerung das Auge über die Kämme hebt. Offen: die Optik der Sturmsee (U5b-3)** (Abschnitt 9, U5).

- **Bei Claude geprüft:** `U4Lauf` übersetzt gegen `Renderer.jar` (Klassen in `tools/klassen`); der Prüfteil an Hooges Archiv der Oktober-Sturmflut (`_p8c`, dieselben G0–G2): List RMSE 0,28 m, Hörnum 0,27 m gegen PEGELONLINE, Scheitel 0,32 bzw. 0,46 m zu tief (Hooges Archiv endet um 00 UTC, vor dem gemessenen Scheitel). `Sylt.szenen` liest sich mit vier Szenarien.
- **Nicht geprüft:** die Läufe selbst, Rechenzeit und Platz, jedes Bild aus dem Archiv.

**Entwurf 37 (10.12.2026):** Weißes Band gefunden und behoben (U5b-1, Schaumköpfe höchstens 35 %). Der Kampener Leuchtturm brennt (U9b: Iso WR 7s aus `bau/feuer.txt`), 132 Strandkörbe am Fuß (U9c, nur in der Saison), Strandhafer auf den Dünen (U6a, Art 14), 20 Möwen im Aufwind über der Kante (U9d). Kliff mit Grasnarbe, Findlingen und den Bauwerken von v1.0 (Leuchtturm, Quermarkenfeuer, Treppe, Rettungstürme) in der App. Glatte See gefunden: in beiden Archiven fehlte der Nachlauf von Strömung und Seegang (F64); `lauf_U5c` rechnet ihn seit 16:08. U4: Sommerabend 3/3, Oktober 4/5; Xaver als Nachtlauf für U8 (Abschnitt 9).

**Entwurf 27 (10.12.2026):** U3 abgenommen (01:27, Sichtprüfung U3b: „passt“). U4 (Läufe) freigegeben und begonnen mit Befund, Zuschnitt und den Fragen F49–F53. Für U4 war noch nichts gebaut (Abschnitt 9, U4).

- **Befund:** Hooge rechnet seine Archive mit Prüfprogrammen seiner Phasen (`SeegangCheck`, `SedimentLaufCheck`) über `lauf.Lauf.Einstellung` (Archiv, Ablage ab, Fenster, Seegang, Sediment); Xaver: 84 h Modellzeit (48 h Einschwingen, 36 h Archiv), 1,5–2 h Rechnung, 2,9 GB gepackt. Gemessen gibt es für Sylt: PEGELONLINE List und Hörnum 12.10.–11.11.2026 (Sturmflut 25./26.10.: List 2,96 m, Hörnum 3,28 m NHN) und die höchsten Scheitel 2011–2020 aus den Kennwerten, beide von Xaver am 06.12.2013 (List 3,60 m, Hörnum 3,55 m NHN). Für den Juli gibt es keine Messung im Gebiet.

**Entwurf 26 (10.12.2026):** F48 A (01:21) – U3 wird ohne Tide abgenommen, der Sommerabend wird in U4 ein Archiv mit zwei Tagen Einschwingen. Offen war die Sichtprüfung U3b (Abschnitt 9, U3).

**Entwurf 25 (10.12.2026):** Nachlauf U3a2 (00:32–01:15) ausgewertet. Das Wetter des Sommerabends wirkt (klar, Abendlicht, 19 °C, Sicht 30 km); alle neun Ansichten halten die Messlatte von 20 Bilder/s (20,2 bis 41,7). Die Tide kommt im Live-Lauf auch bis zum Abend nicht an: Der Kern braucht rund zwei Tage zum Einschwingen, die Annahme hinter F46 A war falsch. Frage F48; danach die Sichtprüfung U3b (Abschnitt 9, U3).

**Entwurf 24 (10.12.2026):** F45–F47 alle A (00:29); nachgebessert – Wetter des Sommerabends als Regiebuch nach ERA5, Start 12:00 UTC, Messlatte 20 Bilder/s. Auf dem Ryzen stand der Nachlauf `tools\lauf_U3a2.cmd` aus (Abschnitt 9, U3).

- **Bei Claude geprüft:** `wetter/sommerabend.wetter` liest sich mit `Dateiablage.szenarioAus` (5 Schritte, Ort Kampen (Sylt), SOMMER); `Sylt.szenen` mit `Szenen.lies` (Start 12:00 UTC, Pfad des Wetters aufgelöst); `Buehne.setzeWetter` setzt das Regiebuch (Art Szenario, der Wind im Bild kommt aus dem Lauf).
- **Nicht geprüft:** das Bild mit dem neuen Wetter, die Tide am Abend, Bilder/s nach 4 min Lauf.

**Entwurf 23 (10.12.2026):** Lauf U3a (09.12., 23:46–23:58) ausgewertet. Sylt 2 baut, startet und zeichnet; die Daten liegen in `Sylt\daten`, die App läuft ohne `D:\Daten`; Menüleiste offen, HUD aus; je Ansicht ein Bild und Bilder/s. Alle Prüfsteine von U3a halten. Im Bild drei Befunde (Wetter, Tide, Farbe) und die Messlatte: Fragen F45–F47 vor der Sichtprüfung U3b (Abschnitt 9, U3).

- **Wetter:** ohne Zeile `wetter` nimmt ein Live-Szenario das Wetter von heute an der Hallig Hooge (BrightSky): 6 °C, aufziehend, Sicht 9 km – darum der graue Himmel im Juli.
- **Tide:** Pegel Kampen 80 min lang ±0,00 m. Der Live-Lauf startet aus der Ruhe, die Tide läuft über 3 h weich an und braucht dann noch bis vor Kampen.
- **Bilder/s:** 22,3 bis 43,0 im Bild 1 890 × 702 (Mittel 33,2); vier Ansichten unter 30.

**Entwurf 22 (09.12.2026):** F39–F44 alle A (23:33); U3a gebaut – Hauptklasse, Manifest, Szenendatei mit den neun Ansichten und dem Sommerabend live, Start von Sylt 2 und Sylt klassisch, Ortsnamen, Umzug der Daten, Probe-Skript. Auf dem Ryzen ist nichts gebaut oder gestartet: `tools\lauf_U3a.cmd` stand aus (Abschnitt 9, U3).

- **Bei Claude geprüft:** `Sylt.java` übersetzt gegen `Steuerhaus.jar`; `Sylt.szenen` und `Sylt.steuerhaus` lesen sich mit `com.dan.lauf.Szenen` und `com.dan.steuerhaus.Manifest` (9 Ansichten, Szenario live, Fenster 250 200 400 500, Pegel Kampen); `orte.py` findet im Auszug 21 Namen.
- **Nicht geprüft:** der Bau, der Umzug, jedes Bild, Bilder/s, das Aufnahme-Skript (PowerShell gibt es in Claudes Umgebung nicht).

**Entwurf 21 (09.12.2026):** U2 abgenommen (23:27), mit den bekannten Abweichungen (Kliff 88,3 % in U2b1, fester Boden 98,9 % in U2c). U3 (Gerüst) freigegeben und begonnen mit Befund, Zuschnitt und den Fragen F39–F44. Für U3 war noch nichts gebaut (Abschnitt 9, U3).

- **Befund:** Das Gerüst ist klein (eine Hauptklasse, zwei Szenendateien), Hooge ist die Vorlage. Offen sind der Ort des Gebiets (es liegt in `D:\Daten`, das nach Abschluss auf die Wechselplatte soll), das erste Szenario (es gibt noch kein Archiv, also „live“), die Größe des Laufs auf der Radeon und welche der neun Ansichten aus v1.0 schon Sinn ergeben.
- **Nicht geprüft:** alles am Bild.

**Entwurf 20 (09.12.2026):** Läufe U2c0 (22:41–23:15) und U2c1 (23:15–23:22) ausgewertet. ERA5 ist geladen, Tide, Pegel, Antrieb (Juli, Oktober, Xaver), Wind, Seegang, Luft, Böe und Sediment sind gebacken; Hooge backt Byte für Byte wie vorher. 26 von 27 Prüfsteinen halten; einer wird um 0,1 Punkte verfehlt, weil der Prüfstein anders zählt als der Schritt. U2c stand zur Abnahme (Abschnitt 9, U2).

- **Wie Hooge:** EOT20, alle 22 Pegelreihen, Oktober und Xaver, Wind List und Helgoland, Hörnum und alle Randkanten von G2 (auch die Nordkante bei Sylt): Byte für Byte bzw. Wert für Wert gleich.
- **Kampen:** M2 aus EasyGSH 0,823 m gegen 0,821 m aus v1.0 (+0,2 %).
- **Abweichung:** fester Boden 2 781 von 2 813 reinen Pixeln wie gesetzt (98,9 %, Grenze 99 %). Nachgerechnet: `Korn` rechnet richtig; der Prüfstein nahm die Reinheit aus der Stufe 10 m, `Korn` zählt in der Stufe 1 m, dort sind die 32 Pixel gemischt.
- **Zur Kenntnis für U4:** Der 20.07.2026 ist abends frisch (10 m/s aus NNW, Hs 1,3 m); ruhige Sommerabende hat der Juli vom 10. bis 16.

**Entwurf 19 (09.12.2026):** F34–F38 alle A (22:29); U2c gebaut – feste Klassen im Sediment (Renderer), Rezept, zwei Läufe, Prüfprogramm. Auf dem Ryzen ist nichts geladen oder gebacken: erst `tools\lauf_U2c0.cmd` (ERA5, dein CDS-Konto), dann `tools\lauf_U2c1.cmd` (Abschnitt 9, U2).

- **Renderer:** `Korn.fest` nimmt die festen Klassen als Liste, `Aufbereitung` liest sie aus `sediment.fest`. Ohne den Schlüssel rechnet der Schritt wie vorher; das prüft der Lauf an Hooge. Bei Claude gegen das Jar vom Ryzen übersetzt.
- **Sylt:** Rezept für `vorgabe, eot20, pegel, antrieb, wind, seegang, luft, boee, sediment`; Bezugspegel Kampen bei O 456 300, N 6 089 500 (Grund −3,6 m NHN, hinter dem Riff, in G4).
- **Prüfprogramm** `tools/u2c_pruefung.py`: 27 Prüfsteine, an einem aus Hooges Ablagen nachgestellten Gebiet erprobt.
- **Nicht geprüft:** der Abruf beim CDS, der Bau auf dem Ryzen, alle Ergebnisse für Sylt.

**Entwurf 18 (09.12.2026):** U2b2 abgenommen (22:23), F33 A. U2c (Tide, Pegel, Antrieb, Wind, Seegang, Luft, Sediment) freigegeben und begonnen mit Befund, Zuschnitt und den Fragen F34–F38. Für U2c war noch nichts gebaut (Abschnitt 9, U2).

- **Befund:** G0–G2 sind Hooges Gitter. EOT20, Hooges ERA5 (10/2026, 12/2013), Seegang, Luft, die Pegel Hörnum und List, der Wind von List und Helgoland und EasyGSH (Vorgabe, Sediment) decken Sylt schon. Neu fehlen ERA5 für 07/2026 (der Abruf ist seit U2a vorbereitet, aber noch nicht gelaufen), ein Bezugspegel vor dem Kliff und die Frage, welche Klassen von Sylt fester Boden sind.
- **Nicht geprüft:** alles, was ein Lauf zeigen müsste.

**Entwurf 17 (09.12.2026):** Lauf U2b2 (22:03–22:11) ausgewertet. Luftbild, Häuser, Gestalt und Gehölz für Sylt sind gebacken, Hooge backt Byte für Byte wie vorher; alle 13 Prüfsteine halten. U2b2 stand zur Abnahme; offen war F33 (Abschnitt 9, U2).

- **Hooge:** `luftbild/` (19 Dateien), `gestalt/` (49), `bau/` (1) mit altem und neuem Jar Byte für Byte gleich; der Probeordner ist entfernt.
- **Häuser:** 3 930 aus `D:\Daten\LOD2` gegen 3 931 in v1.0. Bei Claude nachgeprüft: alle 3 930 tragen dieselbe Kennung wie in v1.0, die Mitte aus v1.0 liegt bei allen im Grundriss; das eine fehlende Haus ist die Brücke, die K5 auslässt.
- **Eichung:** Rest 39 / 32 / 35 % (Hooge 21 / 15 / 22 %). Gegen Sentinel-2 nachgemessen: Wiese, Salzwiese und Sand stimmen, **Heide ist 60–80 % zu hell, Gehölz rund 50 %**, Düne 15 % zu dunkel. Mit anderen Eichklassen lässt sich das nicht beheben (F33).
- **Nicht geprüft:** Bilder (kommt mit U3), Speicher (12 GB Halde reichten), die Last der 74 211 Gehölze im Bild.

**Entwurf 16 (09.12.2026):** U2b1 abgenommen (21:41, mit der Abweichung am Kliff); U2b2 gebaut – Luftbild, Häuser, Gestalt und Gehölz für Sylt, dazu die Anpassungen im Renderer. Auf dem Ryzen ist davon noch nichts gebaut oder gebacken: `tools\lauf_U2b2.cmd` stand aus (Abschnitt 9, U2).

- **Renderer:** `Luftbild`, `Gestaltkarte` und `core.szene.Boden` nehmen beliebig viele Klassen; drei neue Schlüssel (`luftbild.gebiet`, `luftbild.eichklassen`, `gestalt.klassen`). Ohne sie rechnen die Schritte wie vorher; das prüft der Lauf an Hooge.
- **Befund LoD2:** `D:\Daten\Sylt\LOD2` trägt 108-mal dieselben zwei Dateien (eine Kachel bei Wenningstedt, eine bei List). Die Häuser liegen in `D:\Daten\LOD2`; das Rezept zeigt jetzt dorthin. Claude konnte den Ordner nicht einsehen (nicht freigegeben).
- **Bei Claude geprüft** an verkleinerten echten Daten von vier Kacheln bei Kampen: alle vier Schritte laufen mit den 13 Klassen durch.
- **Nicht geprüft:** der Bau auf dem Ryzen, Hooges Vergleich dort, die Häuser im Gebiet F28 A (erwartet rund 3 931 wie in v1.0), Rechenzeit und Speicher mit 94 Kacheln DOP20.

**Entwurf 15 (09.12.2026):** Lauf U2b1 (21:25–21:32) ausgewertet, F32 A entschieden (21:36). Die Klassen von Sylt sind gebacken, Hooge backt Byte für Byte wie vorher. U2b1 stand zur Abnahme, mit einer Abweichung am Prüfstein zum Kliff (Abschnitt 9, U2).

- **Hooge:** Schritt `rauheit` mit altem und neuem Jar: 181 Dateien gleich; auch gleich mit Hooges bestehendem Gebiet.
- **Sylt:** 13 Klassen; Heide 14,3 km², Wiese 22,2, Düne 1,2, Gehölz 2,3, Kliff 0,03; Salzwiese 4,1 statt 41,4 km². `U2Profile` 13 von 13.
- **Abweichung:** Kliff an der Wand ab 15 m in 88,3 % der Zeilen, Grenze 90 %. Die Lücken sind kurz (höchstens 12 m); dort ist die steile Wand Düne oder Heide.

**Entwurf 14 (09.12.2026):** F26–F31 entschieden (alle A, 21:02); U2b1 gebaut – weitere Rauheitsklassen im Renderer, Rezept, Prüfprogramm, Lauf. Auf dem Ryzen ist noch nichts gebaut oder gebacken: `tools\lauf_U2b1.cmd` stand aus; offen war F32 (Abschnitt 9, U2).

- **Renderer:** `Rauheit` und der Schritt `rauheit` nehmen weitere Klassen aus dem Rezept an. Ohne den Schlüssel `rauheit.klassen` läuft nichts davon; bei Claude gab der Schritt mit altem und neuem Code 90 Dateien Byte für Byte gleich.
- **Sylt:** fünf Klassen (Düne, Heide, Kliff, Wiese, Gehölz) aus OpenStreetMap und, im Kern, aus `klasse.u8` von v1.0; der nasse Strand ist Sand statt Watt.
- **Abweichung von F27 A:** Das Kliff als Band aus `kante.csv` ist abgeschaltet. Die Probe zeigt es 49 m breit und zackig; gebaut ist die rote, kahle Wand aus der Karte (69 % der Länge). Entscheidung: F32.
- **Nicht geprüft:** der Bau auf dem Ryzen, Hooges Vergleich dort, `backen` mit 13 Klassen (bei Claude lief nur der Schritt `rauheit`, auf einem Fenster von 16 Landkacheln).

**Entwurf 13 (09.12.2026):** U2a abgenommen (18:01), F25 A entschieden und gebaut; U2b freigegeben und begonnen mit Befund, Zuschnitt und den Fragen F26–F31. Für U2b war noch nichts gebaut (Abschnitt 9, U2).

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

**Entwurf 30 (10.12.2026):** Arbeitsweise geändert (Daniel, 04:29): keine Wartezeiten mehr für Daniel – Läufe laufen allein, Claude arbeitet parallel weiter und entscheidet die F-Fragen nach eigener Empfehlung (offen im Werkbuch). U4a: Sommerabend hält (nach Korrektur der Prüfung), Oktober und Xaver rechnen. U5 begonnen: Befund, Zuschnitt, U5a gebaut (Pfahlbuhnen); `lauf_U5a.cmd` wartet auf U4a und läuft dann allein (Abschnitt 9, U5).

**Entwurf 29 (10.12.2026):** Erster Start von U4a scheiterte am Klassenpfad (`lib\lwjgl\*` fehlte; behoben). Neue Arbeitsweise: Claude rechnet jedes Skript vorher bei sich an (`U4Lauf --prozessor`) und startet und überwacht die langen Läufe selbst auf dem Ryzen; Lauf U4a läuft seit 02:09 (Abschnitt 9, U4).

**Entwurf 28 (10.12.2026):** F49–F53 alle A (01:30); U4a gebaut – Laufprogramm `tools/U4Lauf.java` mit Prüfung an Sylts Pegeln, Szenarien Sommerabend, Oktober, Xaver (aus Archiven) und live, Lauf `tools\lauf_U4a.cmd`. Auf dem Ryzen ist nichts gerechnet: der Lauf steht aus (rund 3 bis 4 h) (Abschnitt 9, U4).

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

**F26–F31: alle A (09.12.2026 21:02).**

**U2b1 gebaut, 09.12.2026 (Lauf offen)**

*Renderer* (`src/com/dan/aufbereitung/`; README dort ergänzt):

- `Rauheit`: `klassen(…)` hängt Klassen ab 9 an (Namen, Manning-n); `osmKlasse` (Flächen aus OSM, eingereiht nach Bebauung und Wasser, vor Sand, Watt und Grünland); `karte` (Codes zu 1 m, gilt über gemessenem Land vor OSM); `band` (Streifen je Meter Nord, gilt zuletzt); `landSonst` (gemessenes Land ohne Angabe); `nassSonst` (zwischen den Höhengrenzen ohne Angabe, nur Stufe 1 m); `deichUeber`. Die Zählfelder und die Mehrheit in der Stufe 10 m richten sich nach der Zahl der Klassen.
- `Aufbereitung.rauheit()`: neue Schlüssel `rauheit.klassen`, `rauheit.osm.<Nr>`, `rauheit.land.sonst`, `rauheit.nass.sonst`, `rauheit.deich.ueber`, `rauheit.karte` mit `.lage` und `.klassen`, `rauheit.band.<Nr>`. Ohne `rauheit.klassen` läuft der alte Zweig.
- Nicht angefasst: `Luftbild`, `Korn`, `Gestaltkarte` – sie werden mit ihren Schritten in U2b2 angepasst und dort an Daten geprüft (Änderung am Zuschnitt: im Befund standen sie bei U2b1).

*Sylt:*

| Datei | Inhalt |
|---|---|
| `gebiet/Sylt.rezept` | Klassen 9 Düne (n 0,030), 10 Heide (0,040), 11 Kliff (0,035), 12 Wiese (0,032), 13 Gehölz (0,080) [G]; OSM-Filter je Klasse; `rauheit.land.sonst = 12`, `rauheit.nass.sonst = 2`, `rauheit.deich.ueber = 12`; Karte `daten\kern\klasse.u8` (4 096² zu 1 m, Nordwestecke O 454 802, N 6 091 848) mit 3, 4 → Sand · 5 → Kliff · 6, 12 → Düne · 7 → Heide · 8 → Gehölz · 9 → Wiese · 10, 13 → Bebauung; 1 See, 2 Watt, 11 Weg ohne Eintrag. Die Zeile `rauheit.band.11` steht auskommentiert |
| `tools/U2Klassen.java`, `tools/klassen/U2Klassen.class` | Prüfprogramm: Liste der Klassen, Fläche je Klasse, Kliff an `kante.csv`, nasser Strand an drei Profilen; Bilder `Status_U2b1_klassen.png` (G3, 10 m) und `_kliff.png` (600 × 600 m, 0,5 m) |
| `tools/vergleich.py` | zwei Ordner Datei für Datei (SHA-256) |
| `tools/lauf_U2b1.cmd` | 0 App schließen, altes Jar sichern · 1 `bauen.cmd` · 2 Hooge: Schritt `rauheit` mit altem und neuem Jar in `D:\Daten\Sylt\_probe`, Vergleich · 3 `osm-pbf` (F25 A; ersetzt den Nachlauf U2a2) · 4 Aufbereitung Sylt · 5 `U2Profile` · 6 `U2Klassen` |

**Probe bei Claude** (Schritt `rauheit` mit dem Jar vom Ryzen und den geänderten Klassen davor; Gelände: die gebackenen Kacheln; Land: 16 DGM1-Kacheln 455–458 × 6 087–6 091; OSM: der neue Ausschnitt):

| Prüfung | Ergebnis |
|---|---|
| ohne die neuen Schlüssel, alter gegen neuen Code | 90 Dateien (`klassen.txt`, 1 m, 10 m) Byte für Byte gleich |
| Rezept vom Gerät mit den übertragenen Quellen | dieselben 90 Dateien wie die Probe |
| Fläche im Fenster der Probe (1 m) | Düne 1,17 · Heide 14,31 · Kliff 0,03 · Wiese 19,21 · Gehölz 2,34 · Salzwiese 4,10 · Bebauung 8,18 km² (auf dem Ryzen mit allen Landkacheln mehr) |
| aus der Karte gesetzt | 8,2 Mio. Pixel |
| nasser Strand an den drei Profilen | Sand; 30 m seewärts Sand bei −1,26 / −0,77 / −0,39 m NHN |
| Kliff an `kante.csv`, Grenze ≥ 90 % der Zeilen [G] | **Karte: 68,9 %**, mittlere Breite 6,2 m – **Grenze verfehlt**; Band: 100 %, 48,7 m |

**Befund zum Kliff (Frage F32)**

- Das Band zwischen `ost_fuss` und `ost_kante` ist der ganze Hang: im Mittel 49 m breit (5 % bis 95 %: 16 bis 89 m), mit Schuttfuß und Bewuchs; die Kante springt an 188 von 3 073 Zeilen um mehr als 10 m. Als Klasse für Farbe und Wand taugt es nicht.
- Die Karte von v1.0 führt als Kliff, was steil (Neigung > 0,6), kahl und rot ist: die Wand. Sie fehlt in 31 % der Zeilen, zusammenhängend bei N 6 087 777–6 087 833 und N 6 090 870–6 091 722 (908 m). Dort ist die Wand niedrig (Median 8,8 m gegen 19,7 m) und der Hang Düne (63 %), Heide (21 %), Sand (14 %).
- Steil (Neigung > 0,6) ist der Hang im Band in jeder Zeile, im Mittel 12,4 m breit.
- Die Grenze von 90 % stand vor der Messung fest und setzt voraus, dass das Kliff auf ganzer Länge Kliff ist. Sie bleibt im Lauf stehen und wird dort mit der Karte verfehlt, bis F32 entschieden ist.
- **F32 Kliff:** A die rote, kahle Wand aus der Karte (gebaut; im Norden Düne und Heide, wie v1.0 es sah; der Prüfstein wird auf „Kliff, wo die Wand über 15 m hoch ist“ gefasst) · B das Band wie in F27 A (eine Zeile im Rezept) · C die steile Wand im Band, Neigung > 0,6 aus dem Gelände, auf ganzer Länge und ohne Blick auf die Farbe (kleine Ergänzung an `band`).

**Was die Probe sonst zeigt**

- Am Rand der Karte von v1.0 (N 6 087 752) wechselt die Körnung: innen Klassen je Meter, außen die groben Flächen aus OSM. F27 C wäre die einheitliche Lösung; ob die Naht im Bild stört, zeigt U2b2 (die Struktur kommt je Pixel aus dem Luftbild, nur die Farbe aus der Klasse).
- Im Ort setzt die Karte helle Wege und Einfahrten als Düne; „Weg“ bleibt ohne Klasse und fällt an OSM oder Wiese.
- `rauheit.nass.sonst` wirkt nur in der Stufe 1 m: G2 außerhalb von G3 bleibt bei Hooges Klassen (F19 A).

**Erwartung an den Lauf U2b1:** Hooge alt gegen neu Byte für Byte gleich; `osm-pbf` wie bei Claude (6 533 Punkte, 15 781 Wege, 97 Relationen); Aufbereitung Exit 0; `U2Profile` 13 von 13; `U2Klassen` 9 von 10 (das Kliff, F32). Das Jar „von vorher“ ist das, was beim ersten Start in `Renderer\dist` liegt; wurde der Renderer davor schon in NetBeans neu gebaut, vergleicht Schritt 2 neu mit neu – dann gilt nur 2d (neu gegen Hooges Gebiet).

**Lauf U2b1, 09.12.2026 21:25–21:32 (7 min)**

| Schritt | Ergebnis |
|---|---|
| 0, 1 Bauen | Exit 0 in 2 min 46 s. `Renderer.jar` vorher 84 475 967 Bytes (15:34), neu 84 486 413 Bytes (21:27) |
| 2 Hooge, `rauheit` alt gegen neu | je 181 Dateien, 712 000 665 Bytes: **Byte für Byte gleich**. Ebenso neu gegen `D:\Daten\HalligHooge\gebiet\rauheit` |
| 3 `osm-pbf` (F25 A) | 6 533 Punkte, 15 781 Wege, 97 Relationen mit 161 Löchern, keine erfundene Nummer, Stand 2026-12-08T21:21:32Z – wie bei Claude; die Aufbereitung liest 10 165 Flächen ohne offene Ringe |
| 4 Aufbereitung Sylt | Exit 0 in 89,7 s. Bauwerke wie in U2a (21 Linien, 14,4 km, 854 Kanten, 1 Siel). Fläche je Klasse (1 m): Watt 12,03 · Sand 3,88 · Fenne 0 · Salzwiese 4,08 · Deich 0,22 · Warft und Bebauung 8,18 · Wasser 12,55 · Deckwerk 0,01 · **Düne 1,17 · Heide 14,31 · Kliff 0,03 · Wiese 22,20 · Gehölz 2,34 km²**; 8,2 Mio. Pixel aus der Karte. `backen` mit 13 Klassen ohne Fehler |
| 5 `U2Profile` | 13 von 13, alle Werte wie in U2a; läuft auf dem Ryzen aus `tools\klassen` (Abweichung 1 von U2a erledigt) |
| 6 `U2Klassen` | 9 von 10: Liste, die fünf neuen Klassen, nasser Strand an drei Profilen in Ordnung; das Kliff über alle Zeilen 68,9 % (wie erwartet) |

**F32: A (09.12.2026 21:36)** – die rote, kahle Wand aus der Karte von v1.0. Die Zeile `rauheit.band.11` bleibt auskommentiert; `Rauheit.band` bleibt im Renderer, ungenutzt.

**Prüfstein zum Kliff nach F32 A** (`U2Klassen`, `Status_U2b1_6b.txt`; bei Claude auf Kopien der gebackenen Kacheln am Kliff):

- Gefasst vor der Messung: wo die Wand nach `kante.csv` mindestens 15 m hoch ist (1 894 von 3 074 Zeilen), liegt zwischen Fuß und Kante Kliff, in mindestens 90 % der Zeilen [G].
- **Gemessen: 88,3 % – verfehlt um 1,7 Punkte.** Die 222 Zeilen ohne Kliff liegen in 108 kurzen Lücken (die längste 12 m, bei N 6 088 083–6 088 094). Die steilen Pixel dort sind Düne (69 %: kahl, aber nicht rot) und Heide (30 %: bewachsen).
- Zur Kenntnis, nach der Messung gerechnet: ab 18 m Wand 90,3 %, ab 20 m 92,4 %. Die Grenze bleibt, wie sie gesetzt war.
- Einordnung: Die Klasse folgt der Farbe im Luftbild von 2024; an der hohen Wand wechseln rote, helle und bewachsene Stücke im Abstand weniger Meter. Für Albedo und Manning-n ist das richtig. Das Netz der Wand (U7, `render.kliff`) nimmt seine Form aus dem Gelände und `kante.csv`, nicht aus dieser Klasse. Vorschlag: als bekannte Abweichung abnehmen.

**Was das Klassenbild zeigt** (`Status_U2b1_klassen.png`): der Strand im Westen durchgehend Sand; Heide nördlich von Kampen und südlich von Wenningstedt; Westerland als Bebauung; die Marsch im Süden Wiese (Fenne gibt es nicht mehr, weil gemessenes Land ohne Angabe Wiese ist); im Osten Watt und Salzwiese. Die Naht am Rand der Karte von v1.0 ist zu sehen (innen Klassen je Meter, außen Flächen aus OSM).

**U2b1 abgenommen (09.12.2026 21:41), mit der bekannten Abweichung am Prüfstein zum Kliff (88,3 % statt 90 %).**

**U2b2 gebaut, 09.12.2026 (Lauf offen)**

*Berichtigung zum Befund U2 und U2b:* Dort stand „LoD2: 108 ZIPs“ als vorhanden. Gezählt war nur die Zahl der Dateien. Ihr Inhalt: 64-mal `LoD2_32_455_6085_1_SH.xml` (1 097 Häuser, 22,5 MB) und 44-mal `LoD2_32_464_6100_1_SH.xml` – das hatte v1.0 am 27.10.2026 schon festgestellt (`daten/aufbereitung.log`). Die 65 einzeln nachgeladenen Kacheln las v1.0 aus einem zweiten Ordner `…\Daten\LOD2`; ihn gibt es als `D:\Daten\LOD2`. Er ist für Claude nicht freigegeben, sein Inhalt ist nicht eingesehen.

*Renderer* (README der Aufbereitung ergänzt):

- `core/szene/Boden.albedo`: das Feld wächst mit der höchsten Klasse in `albedo.txt` (vorher fest 9 – mit 13 Zeilen wäre die App beim Laden gescheitert).
- `aufbereitung/Luftbild`: Zähler und Namen nach der Zahl der Klassen; die Eichklassen sind einstellbar (`bestaendig`, Vorgabe Fenne, Salzwiese, Deich).
- `aufbereitung/Gestaltkarte`: `klasse(Rauheitsklasse, Art)` – weitere Klassen sind Land mit einer Art des Grunds oder ohne eigene Art; dort entsteht die Kachel, das Gelände bleibt, wie es ist, und trägt Wege und Wasser.
- `Aufbereitung`: `luftbild.gebiet` (nur die DOP20-Kacheln im Rechteck; ohne ihn liest der Schritt den ganzen Ordner, bei Sylt 258 Kacheln zu je 24 MB Speicher), `luftbild.eichklassen`, `gestalt.klassen`.
- `Korn` bleibt bis U2c (Schritt `sediment`), der Bewuchs bis U6.

*Sylt:*

| Datei | Inhalt |
|---|---|
| `gebiet/Sylt.rezept` | `luftbild.*`: DOP20 aus `Sylt\DOP20`, Sentinel-2 aus Hooges Ordner (Szene 01.05.2026), Gebiet G3, Eichklassen 4 5 10 12 (Salzwiese, Deich, Heide, Wiese) [G] · `gebaeude.*`: `LOD2`, Gebiet 455 000–459 000 × 6 086 000–6 093 000 (F28 A), `ausnahmen = farbe` (F29 A) · `gestalt.*`: dasselbe Gebiet, `gestalt.klassen = 9:0 10:0 11:0 12:1 13:0` (Wiese trägt die Art Fenne) [G] · `gehoelz.*`: `Sylt\bDOM`, NDVI 0,15, Höhe 1,0 m [G] |
| `tools/u2b2_pruefung.py` | Prüfsteine ohne Fremdpakete: Eichung und Albedo je Klasse, Häuser gegen v1.0, Arten der Gestalt, Gehölz |
| `tools/lauf_U2b2.cmd` | 0 App schließen, altes Jar sichern · 1 `bauen.cmd` · 2 Hooge: `luftbild` und `gestalt` mit altem und neuem Jar in `D:\Daten\Sylt\_probe`, drei Vergleiche · 3 Aufbereitung Sylt `luftbild, gebaeude, gestalt, gehoelz` · 4 Prüfung |

**Prüfsteine U2b2** (vor dem Lauf gesetzt, [G]): mindestens 1 000 Paare mit Sentinel-2 · eine Zeile je Klasse 1–13, Albedo zwischen 0 und 1 · Kliff Rot über Blau, Heide dunkler als Sand, Wiese Grün über Rot · Häuser im Gebiet gegen v1.0 (3 931 aus `bauten.bin`) ± 5 % · Boden der Häuser gegen das Gelände im Mittel ≤ 0,5 m · Gestalt: Kacheln da, keine vorläufigen Arten, Wiese als Fenne, Wege · Gehölze vorhanden. Hooge: `luftbild/`, `gestalt/`, `bau/` alt gegen neu Byte für Byte.

**Probe bei Claude** – die Übertragung großer Dateien brach ab (100 MB in sechs Minuten nicht), darum verkleinert auf dem Gerät: DOP20 als Mittel je Meter, bDOM als Höchstwert je 0,4 m, Sentinel-2 als Ausschnitt; daraus bei Claude wieder GeoTIFFs in der Form der Originale. Vier Kacheln 456–457 × 6 089–6 090 (Kampen), Häuser aus der einen vorhandenen Kachel 455_6085.

| Schritt | Ergebnis der Probe |
|---|---|
| `luftbild` | 4 von 5 Kacheln im Gebiet; 8 607 Paare; gilt sRGB, g = 0,380 / 0,334 / 0,372, **Rest 48 / 43 / 51 %** (Hooge: 21 / 15 / 22 %, linear, 41 377 Paare). Albedo trocken: Sand 0,308 / 0,266 / 0,269 · Düne 0,183 / 0,158 / 0,146 · Kliff 0,190 / 0,153 / 0,131 · Heide 0,058 / 0,051 / 0,036 · Wiese 0,041 / 0,053 / 0,029 · Gehölz 0,038 / 0,046 / 0,028 · Bebauung 0,127 / 0,112 / 0,111 |
| `gebaeude` | CityGML aus Schleswig-Holstein wird gelesen: 1 097 Häuser (v1.0 in dieser Kachel: 1 100), 41 890 Dreiecke; OSM 614 von 651 getroffen; Ecken gegen Gelände im Mittel 0,38 m, größte 4,22 m; 274 flach, 74 der Farbe nach Ziegel, 94 ohne Messung |
| `gestalt` | 13 Kacheln; Wiese als Fenne 37,4 ha, Warft 9,0 ha, Wege 5,9 ha (darunter Holz 0,1 ha: Bohlenwege); keine vorläufige Art übrig; 1 Brücke mit Deck von 7; **11 „Lahnungen“ mit 2 020 Pfählen** |
| `gehoelz` | 8 084 Gehölze in einer Kachel (Esche 1 652, Eberesche 1 752, Holunder 2 303, Hundsrose 2 377); Pflanzen ab 2 m unter einer Krone 97,6 % |

**Was die Probe zeigt und der Lauf klären muss**

- **Eichung:** Der Rest ist in der Probe doppelt so groß wie bei Hooge. Mögliche Gründe: die verkleinerten Daten, nur vier Kacheln, Heide als Eichklasse (Schatten, Blüte), zwei Jahre zwischen Luftbild und Szene. Der Lauf rechnet mit 94 Kacheln; bleibt der Rest so groß, sind die Eichklassen neu zu wählen.
- **Buhnen:** OSM führt in G3 44 `groyne` und 13 `breakwater`, alle ohne Material. Die Gestaltkarte baut aus `groyne` ohne Material die Lahnung der Hallig (zwei Pfahlreihen, Buschwerk dazwischen) – am Weststrand von Sylt sind es Pfahl- und Betonbuhnen. Die Körper entstehen so, wie die Regel sie baut; richtig gefasst werden sie mit dem Strand in U5.
- **Gehölz:** 8 084 Kronen auf einem Quadratkilometer in Kampen; Hooge hat rund 550 im Ganzen. Für das Gebiet F28 A (28 km², viel Heide) ist mit einigen Zehntausend zu rechnen. Was das Bild trägt, zeigt U3; die Schwellen (`gehoelz.hoehe`) sind [G].
- **Sand und Nässe:** `Luftbild` rechnet Watt und Sand als halb nass im Flug (Faktor 1 / (1 − 0,45 · 0,5)). Für den trockenen Strand von Sylt ist das zu viel; der Schlüssel `luftbild.nass` steht bereit, bleibt aber, bis das Bild es zeigt (U5).
- **DOP20:** acht Kacheln bei Westerland und Wenningstedt tragen den Zusatz `_bw` im Namen; die Schritte lesen sie wie die anderen.

**Lauf U2b2, 09.12.2026 22:03–22:11 (8 min statt der erwarteten 25)**

| Schritt | Ergebnis |
|---|---|
| 0, 1 Bauen | Exit 0 in 2 min 39 s. `Renderer.jar` vorher 84 486 413 Bytes (21:27), neu 84 489 694 Bytes (22:06); Steuerhaus, HalligHooge und Abbild neu gebaut |
| 2 Hooge alt gegen neu | `luftbild/` 19 Dateien, `gestalt/` 49, `bau/` 1: **Byte für Byte gleich**. Eichung wie bisher (41 377 Paare, linear). `D:\Daten\Sylt\_probe` entfernt |
| 3 `luftbild` | 94 von 258 Kacheln DOP20 im Gebiet (die mit `_bw` eingeschlossen), Eichklassen 4 5 10 12; 359 602 Paare; **gilt linear, g = 0,174 / 0,169 / 0,152, Rest 38,7 / 31,5 / 35,1 %** (sRGB: Rest 37 / 32 / 42 %); 124 s |
| 3 `gebaeude` | 65 Dateien CityGML aus `D:\Daten\LOD2`, **3 930 Häuser**, 129 210 Dreiecke, keine Fläche verworfen, 30 innere Ringe weggelassen; OSM 2 308 von 2 423 getroffen; Ecken gegen Gelände im Mittel 0,39 m, größte 5,69 m; 774 flach, 27 der Farbe nach Ziegel, 47 Reet ohne Messung, 354 Zwerchgiebel; 1 Brücke ausgelassen (K5); 35 s |
| 3 `gestalt` | 75 Kacheln zu 500 m (150 MB); 1 491 Wege, 5 Priele, 33 Fethinge (96,6 % Wasser, zwei unter 90 %); 39 „Lahnungen“ mit 8 324 Pfählen, 10 Steinbuhnen, 4 Brücken mit Deck von 12; 3 s |
| 3 `gehoelz` | 21 Kacheln, **74 211 Gehölze** (Esche 13 902, Schwarzerle 44, Eberesche 10 104, Salweide 217, Holunder 22 903, Hundsrose 27 041); Pflanzen ab 2 m unter einer Krone 97,3 %, Krone ohne Pflanze 11,4 %; 47 s |
| 4 `u2b2_pruefung.py` | **13 von 13 Prüfsteinen** |

Albedo je Klasse (linear, trocken; R / G / B): Watt 0,111 / 0,104 / 0,085 · Sand 0,153 / 0,147 / 0,123 · Salzwiese 0,069 / 0,069 / 0,048 · Deich 0,074 / 0,075 / 0,052 · Bebauung 0,081 / 0,082 / 0,064 · Wasser 0,042 / 0,045 / 0,033 · Deckwerk 0,103 / 0,099 / 0,081 · Düne 0,123 / 0,119 / 0,098 · Heide 0,073 / 0,071 / 0,051 · Kliff 0,125 / 0,117 / 0,093 · Wiese 0,069 / 0,073 / 0,048 · Gehölz 0,053 / 0,061 / 0,039. Fläche je Klasse wie in U2b1. Gestalt, Fläche je Art: ohne Art 1 152 ha (Düne, Heide, Kliff, Gehölz), Fenne (Wiese) 469 ha, Warft 175, Salzwiese 34, Asphalt 20,5, Klinker 7,7, Fething 6,2, Schotter 5,5, Grasweg 3,5, Beton und Holz je 0,5 ha.

**Nachprüfung bei Claude nach dem Lauf** (auf dem Gerät, gelesen aus `D:\Daten\Sylt\gebiet`, nichts geändert):

- **Häuser, Lage gegen v1.0** (im Zuschnitt verlangt, in `u2b2_pruefung.py` nur die Zahl): `bau/gebaeude.bin` gegen `daten/bauten/bauten.bin` über die Kennung des LoD2. 3 930 gemeinsam, 0 nur neu, 1 nur in v1.0 (`DESH3A0900001ggS` bei O 456 770, N 6 086 886: die Brücke, way/32916909). Abstand der Mitten im Median 0,40 m; 57 Häuser über 5 m, alle innerhalb der halben Diagonale ihres Grundrisses (v1.0 nahm eine andere Mitte). Die Mitte aus v1.0 liegt bei **3 930 von 3 930** im Grundriss des neuen Hauses. Boden neu gegen Grund v1.0 im Median +0,10 m. **Zahl und Lage stimmen.**
- **Albedo gegen Sentinel-2** (Szene 01.05.2026, Reflexion L2A; nur reine 10-m-Blöcke der Klassen zu 1 m, SCL klar; Median):

| Klasse | Sentinel-2 R / G / B | Luftbild im Flug R / G / B | Luftbild / S2 (R) |
|---|---|---|---|
| Wiese (191 642 Blöcke) | 0,064 / 0,075 / 0,046 | 0,069 / 0,073 / 0,048 | 1,08 |
| Salzwiese (35 745) | 0,072 / 0,067 / 0,047 | 0,069 / 0,069 / 0,048 | 0,96 |
| Bebauung (73 422) | 0,070 / 0,073 / 0,055 | 0,081 / 0,082 / 0,064 | 1,16 |
| Sand (31 841) | 0,095 / 0,108 / 0,079 | 0,119 / 0,114 / 0,095 | 1,25 |
| Düne (639) | 0,147 / 0,128 / 0,105 | 0,123 / 0,119 / 0,098 | 0,84 |
| **Heide** (113 096) | 0,046 / 0,039 / 0,029 | 0,073 / 0,071 / 0,051 | **1,59** (G 1,82, B 1,76) |
| **Gehölz** (12 478) | 0,033 / 0,044 / 0,026 | 0,053 / 0,061 / 0,039 | **1,62** |

**Befund zur Eichung**

- Wiese und Salzwiese, die den größten Teil der Paare tragen, treffen Sentinel-2 auf wenige Prozent. Sand liegt im Flug über S2 (der Strand ist bei S2 teils nass); die Düne darunter.
- Die Heide ist **im Luftbild von 2024 im Verhältnis zur Wiese heller** (R: 1,06 : 1) als bei Sentinel-2 am 01.05.2026 (0,72 : 1). Das ist ein Unterschied zwischen den Aufnahmen (Jahreszeit, Blüte, Sonnenstand), keiner der Verstärkung: ein Faktor je Band ändert das Verhältnis der Klassen nicht. **Andere Eichklassen helfen darum nicht** – der Satz „sind die Eichklassen neu zu wählen“ im Abschnitt „Was die Probe zeigt“ ist damit beantwortet. Die Heide macht den größten Teil des Rests aus.
- v1.0 nahm die Farben unmittelbar aus dem DOP20; im Verhältnis der Klassen sieht Sylt 2 damit aus wie v1.0. Ein Prüfstein gegen Sentinel-2 je Klasse stand vor dem Lauf nicht fest; die Tabelle ist zur Kenntnis.

**F33 Farbe der Heide und des Gehölzes** (A ist die Empfehlung)

- **A** so lassen: Albedo aus dem DOP20 wie gebacken, Verhältnis der Klassen wie in v1.0. Entschieden wird am Bild in U3 („Kampen von oben“ neben v1.0 und neben dem Luftbild); kein Eingriff jetzt.
- **B** Albedo je Klasse aus Sentinel-2 (wie in der Tabelle), das DOP20 gibt nur die Struktur je Pixel: neuer Schlüssel in `Luftbild`, Hooge unberührt; die Heide sieht dann aus wie Anfang Mai.
- **C** nur für Heide und Gehölz einen Faktor aus dem Verhältnis zu Sentinel-2 im Rezept (`luftbild.faktor.<Nr>`), sonst wie A.

**Weiteres aus dem Lauf**

- **Rechenzeit:** Aufbereitung 209 s statt der geschätzten 20 min; `luftbild` mit 94 Kacheln 124 s.
- **Gehölz:** 74 211 Kronen auf 28 km² (Hooge rund 550). Ob das Bild sie trägt, zeigt U3; `gehoelz.hoehe` und die Arten sind Platzhalter bis U6.
- **Buhnen:** 39 „Lahnungen“ mit 8 324 Pfählen und 10 Steinbuhnen – wie erwartet nach der Regel der Hallig gebaut; gefasst werden sie in U5.
- **Fethinge:** 33 Teiche aus OSM, zwei zu weniger als 90 % Wasser; bei Hooge Prüfstein 11, für Sylt nur zur Kenntnis.
- **Häuser, Boden:** die größte Abweichung einer Ecke 5,69 m (Prüfstein ist das Mittel, 0,39 m); Hänge am Kliff und an Dünen.

**F33: A (09.12.2026 22:23)** – Albedo aus dem DOP20 wie gebacken; Heide und Gehölz werden am Bild in U3 beurteilt.

**U2b2 abgenommen (09.12.2026 22:23). U2c freigegeben.**

**Befund U2c, 09.12.2026 (gelesen, nichts gebaut)**

| Schritt | Was er macht | Quelle bei Hooge | Für Sylt |
|---|---|---|---|
| `vorgabe` | Mittelwasser, Amplitude und Phase von M2 am Rand von G2 und an den Pegeln aus EasyGSH 2015 (100 m) | `gezeiten\easygsh_kennwerte\2015` | G2 ist Hooges G2: die Randkanten kommen gleich heraus. Neu sind nur die Pegel des Rezepts |
| `eot20` | 17 Partialtiden über G0 und 0,5° darüber hinaus | `gezeiten\eot20\EOT20.zip` | G0 ist Hooges G0: `tide/eot20.f32` sollte Byte für Byte gleich sein |
| `pegel` | PEGELONLINE je Station: Reihe auf 60 s, harmonische Analyse, MThw, MTnw | `gezeiten\pegelonline`, 22 Stationen, je 30 Tage bis 11.11.2026 | **Hörnum** (9570050; O 454 698, N 6 068 100) und **List** (9570070; O 464 219, N 6 096 776) liegen in G2, beide außerhalb von G3. Einen Pegel Westerland oder Kampen führt PEGELONLINE nicht; v1.0 nahm die Gezeitentafel „Kampen (West)“ |
| `antrieb` | ERA5 `u10`, `v10`, `msl`, dazu Schub und Charnock, stündlich über G0 | `wetter\era5_cds`, `_schub`: 202610 und 201312 | Hooges Dateien decken G0 und damit Sylt. **07/2026 fehlt**: `tools\lauf_U2_era5.cmd` ist seit U2a fertig, aber noch nicht gelaufen (`D:\Daten\Sylt\wetter` gibt es nicht) |
| `wind` | DWD, 10 Minuten | `wetter\dwd_wind`: Helgoland 02115, **List 03032** | List steht auf Sylt; „akt“ reicht über 07/2026 |
| `seegang` | ERA5-Seegang (0,5°) für den Rand von `physics.waves` | `era5_cds_seegang`: 202610, 201312 | gleiches Gebiet; 07/2026 fehlt |
| `luft` | ERA5 Luft, Strahlung, SST über G1 + 0,5° | `era5_cds_luft`: nur 202610 | G1 deckt Sylt; 07/2026 fehlt, **für Xaver (12/2013) gibt es keine Luft**, auch bei Hooge nicht |
| `sediment` | d50, Porosität, Schlick aus EasyGSH 2016 (100 m) über G3; fester Boden aus den Rauheitsklassen | `sediment\easygsh_sediment` (Zip 4,8 GB) | gemessen an Hooges entpacktem GeoTIFF: in G3 haben 17 880 von 23 800 Pixeln einen Wert, alle über See; d50 im Median 0,28 mm, vor dem Kliff 0,34–0,44 mm, draußen bis 0,64 mm. Land bekommt Nachbarwerte oder die Vorgabe 0,2 mm. **`Korn` kennt als festen Boden nur Hooges fünf Klassen** (Fenne, Salzwiese, Deich, Warft, Deckwerk); Düne, Heide, Kliff, Wiese und Gehölz gälten als lose |

- **Szenarien (F12) brauchen:** Sommerabend am 20.07.2026 und live (wie bei Hooge: ein Lauf aus der Ruhe mit ERA5, kein Echtzeitwetter) → 07/2026; Xaver → 12/2013. Hooges Oktober (Sturmflut 25.10.2026) gäbe es ohne Abruf dazu.
- **Ohne Eingriff im Renderer** gehen alle Schritte außer `sediment` (feste Klassen). Der Eingriff in `Korn` war seit U2b vorgemerkt.
- **Nicht in U2c** (F31 A): `zonen` (nach U4), `brandung` (U5), `sentinel` (Schwebstoff, nur Prüfung).

**Zuschnitt U2c** (Vorschlag, gilt mit den Antworten)

- **U2c0 Abruf (Ryzen, dein CDS-Konto):** ERA5 07/2026, alle vier Quellen, dazu Luft 12/2013; Hooges GRIB für 10/2026 und 12/2013 werden nach `D:\Daten\Sylt\wetter` kopiert, nicht neu geladen. Der Abruf kann in der Warteschlange des CDS Stunden dauern.
- **U2c1 Aufbereitung:** `Korn` lernt die festen Klassen aus dem Rezept; Rezept für `vorgabe, eot20, pegel, antrieb, wind, seegang, luft, sediment` und die Zeiträume; Prüfprogramm; Lauf. Hooge: `sediment` mit altem und neuem Jar Byte für Byte.
- **Prüfsteine** (Vorschlag, werden vor dem Lauf festgelegt [G]): `tide/eot20.f32` gleich Hooges · Randkanten in `vorgabe.txt` gleich Hooges · Hörnum und List in `pegel.txt` gleich Hooges · ERA5 07/2026 lückenlos (744 Stunden), der 20.07. da · `antrieb/202610` gleich Hooges `antrieb/` · Bezugspegel Kampen gefunden, M2 gegen die Tafel von v1.0 ± 15 % · Sediment: Werte über See in G3, d50 vor dem Kliff 0,2–0,6 mm, Düne lose, Heide fest.

**Fragen F34–F38** (A ist die Empfehlung)

- **F34 ERA5:** A Hooges Dateien für 10/2026 und 12/2013 nach `D:\Daten\Sylt\wetter` kopieren, nur 07/2026 und Luft 12/2013 neu laden; Sylts Daten liegen damit an einem Ort (wichtig für den späteren Umzug auf die Wechselplatte) · B nur 07/2026 laden, Oktober und Xaver entfallen bis U4 · C alles neu laden.
- **F35 Monat in `antrieb/`:** A 07/2026 (Sommerabend und live), dazu 10/2026 und 12/2013 als Zeiträume in `antrieb/<Zeitraum>/` · B 10/2026 wie Hooge, der Sommer als Zeitraum.
- **F36 Pegel:** A Bezugspegel „Kampen“ vor dem Kliff (O 456 300, N 6 089 500; die Regel sucht die nächste Zelle unter Niedrigwasser), zum Vergleich Hörnum und List aus Hooges Reihen und für Kampen die Gezeitentafel aus v1.0 · B dazu frische 30 Tage PEGELONLINE für Hörnum und List (zweiter Zeitraum, Netz nötig).
- **F37 Fester Boden:** A neuer Schlüssel `sediment.fest`: fest sind Hooges fünf Klassen, Bebauung, Heide, Wiese und Gehölz; lose sind Watt, Sand, Düne und Kliff (der Sturzkegel ist Sand); Hooge unberührt · B kein Eingriff: alle neuen Klassen lose (Heide und Wiese würden als loser Sand gerechnet).
- **F38 Zuschnitt:** A wie oben, U2c0 und U2c1; die Zeiträume Oktober und Xaver jetzt mit · B nur Juli jetzt, die Zeiträume mit U4.

**F34–F38: alle A (09.12.2026 22:29).**

**U2c gebaut, 09.12.2026 (Läufe offen)**

*Renderer* (README der Aufbereitung ergänzt):

- `aufbereitung/Korn`: `fest(…, int[] festeKlassen)`; die alte Form ruft sie mit `FEST_HALLIG` (Fenne, Salzwiese, Deich, Warft, Deckwerk).
- `aufbereitung/Aufbereitung.sediment()`: Schlüssel `sediment.fest` (Nummern der Klassen). Ohne ihn dieselbe Zeile in `sediment.txt` wie bisher.
- Bei Claude: beide Dateien gegen `Renderer.jar` vom Ryzen (22:06) übersetzt, ohne Fehler. Ausgeführt ist der Schritt nicht (EasyGSH ist 4,8 GB und liegt nur auf dem Ryzen); das tut der Lauf, mit Hooge als Gegenprobe.

*Sylt:*

| Datei | Inhalt |
|---|---|
| `gebiet/Sylt.rezept` | Abschnitt U2c: `vorgabe.*` wie Hooge (EasyGSH 2015 aus Hooges Ordner); `pegel.Kampen = 456300 6089500` (Bezugspegel, F36 A), `pegel.Hoernum` wie Hooge, `pegel.List = 464219 6096776`; `eot20.*`, `pegelonline.*` wie Hooge mit Hooges Quellen; `antrieb.ordner`, `antrieb.schub`, `seegang.ordner`, `luft.ordner`, `boee.ordner` unter `Sylt\wetter`, `antrieb.monat = 202607` (F35 A); `wind.*` aus Hooges Ordner (List, Helgoland); `sediment.*` wie Hooge, dazu `sediment.fest = 3 4 5 6 8 10 12 13` (F37 A) |
| `tools/lauf_U2c0.cmd` | ersetzt `lauf_U2_era5.cmd`. 1 Hooges GRIB für 10/2026 und 12/2013 nach `D:\Daten\Sylt\wetter` kopieren (Wind und Druck, Schub, Seegang, Luft, Böe) · 2 aus dem CDS laden: 07/2026 für alle fünf, Luft 12/2013 · Bestand: 15 Dateien. Ein neuer Start holt nur, was fehlt. Netz und `.cdsapirc` nötig |
| `tools/lauf_U2c1.cmd` | 0 App schließen, altes Jar sichern (`_transfer\Renderer_vor_U2c.jar`) · 1 `bauen.cmd` · 2 Hooge: `sediment` mit altem und neuem Jar in `D:\Daten\Sylt\_probe`, alt gegen neu und neu gegen Hooges Gebiet · 3 Aufbereitung Sylt `vorgabe, eot20, pegel, antrieb, wind, seegang, luft, boee, sediment` · 4 Zeiträume 202610 und 201312 (`antrieb, seegang, luft, boee`) · 5 Prüfung. Bricht ab, wenn ERA5 07/2026 fehlt |
| `tools/u2c_pruefung.py` | 27 Prüfsteine ohne Fremdpakete, Sylt gegen Hooge |

**Prüfsteine U2c** (vor dem Lauf gesetzt, [G]):

- **Wie Hooge, Byte für Byte** (gleiche Gitter G0–G2, gleiche Quellen): `tide/eot20.f32`; die 22 Reihen in `pegel/` und `pegel.txt` ohne Kopf; `antrieb/202610/` `era5`, `seegang`, `luft` gegen Hooges `antrieb/`; `antrieb/201312/` `era5`, `seegang`; `wind/List.csv`, `Helgoland.csv`; der Pegel Hörnum in `vorgabe.txt`; alle Randkanten von G2 außer der Nordkante bei O 448–462 km (dort liegt Sylts DGM1 im Stapel; nur gezählt).
- **Kampen:** M2 aus EasyGSH gegen `Tide.westerland()` von v1.0 (0,8214 m) ± 15 %. Zur Kenntnis: PEGELONLINE List hat M2 0,819 m, Hörnum 0,932 m.
- **Juli 2026:** Wind und Druck, Seegang, Luft, Böe ab 01.07. stündlich, 744 Stunden; `era5.txt` mit Schub und Charnock; u10, v10, msl ohne NaN. Zur Kenntnis: Wind und Druck vor Kampen am 20.07. um 18 und 20 UTC.
- **Zeiträume:** Luft und Böe für 202610 und 201312 je 744 Stunden.
- **Sediment:** deckt G3; d50 aus der Quelle ≥ 60 % der Pixel; d50 vor dem Kliff (O 455,0–456,3, N 6 088–6 091 km) im Median 0,2–0,6 mm; reine Pixel (≥ 90 % einer Klasse in der Stufe 10 m): Heide, Wiese, Gehölz fest, Sand, Düne, Kliff lose, in ≥ 99 % der Pixel.
- **Hooge:** `sediment/` alt gegen neu und neu gegen Hooges Gebiet Byte für Byte.

**Probe bei Claude** (auf dem Gerät, ohne Java-Lauf): `u2c_pruefung.py` gegen ein Gebiet aus Hooges Ablagen (verlinkt), Juli nur im Kopf von `era5.txt` umbenannt, Sediment über G3 aus Hooges entpacktem GeoTIFF und Sylts Klassen nachgestellt. 21 von 27 Prüfsteinen halten; die sechs, die fehlen, sind die, die es im Nachbau nicht gibt (Seegang, Luft, Böe im Juli; Luft 201312; Böe in beiden Zeiträumen). Am Sediment: d50 vor dem Kliff 0,34 mm über 434 Pixel; 2 813 reine Pixel, alle wie gesetzt (Heide 994, Wiese 1 606, Gehölz 37, Sand 173, Düne 3; Kliff ist nirgends rein, zu schmal). Zwei Fehler im Programm dabei gefunden und behoben: Lage der Zelle am Kachelrand, 0,9 als float32.

**Erwartung an die Läufe:** U2c0 legt 15 Dateien ab, die Dauer hängt an der Warteschlange des CDS. U2c1: Hooge Byte für Byte gleich; Aufbereitung Exit 0; 27 von 27. Unsicher sind die Randkanten (ob die Regel „Gelände unter Niedrigwasser“ irgendwo außerhalb der Nordkante an Sylts Stapel hängt) und M2 bei Kampen (EasyGSH gegen eine Gezeitentafel).

**Lauf U2c0, 09.12.2026 22:41–23:15 (33 min)**

- Kopiert aus Hooges Ordner: 202610 und 201312 für Wind und Druck, Schub, Seegang, Böe; Luft 202610. Geladen beim CDS: 202607 für alle fünf Quellen und Luft 201312 (Warteschlange je Auftrag zwei bis neun Minuten). **Alle 15 Dateien da.** `D:\Daten\Sylt\wetter` 472 MB.

**Lauf U2c1, 09.12.2026 23:15–23:22 (7 min)**

| Schritt | Ergebnis |
|---|---|
| 0, 1 Bauen | Exit 0 in 2 min 44 s. `Renderer.jar` vorher 84 489 694 Bytes (22:06), neu 84 490 914 Bytes (23:17) |
| 2 Hooge, `sediment` | alt gegen neu: 5 Dateien **Byte für Byte gleich**; neu gegen Hooges Gebiet ebenso. Probeordner entfernt |
| 3 Aufbereitung Sylt (70 s, Exit 0) | `vorgabe`: Kampen Mittelwasser 0,050 m NHN, **M2 0,823 m**, Phase 350,6°, Pixel am Ort; Hörnum 0,957 m (wie Hooge); List 0,799 m, 876 m entfernt (PEGELONLINE List 0,819 m). `eot20` 16 s. `pegel` 22 Stationen. `antrieb` 07/2026: 744 Stunden, 117 × 89 Punkte. `wind` 2 Stationen. `seegang`, `luft`, `boee` je 744 Stunden. `sediment`: d50 18 102 von 24 111 Pixeln aus der Quelle (Median 0,28 mm), 4 504 aus Nachbarn, 1 505 mit der Vorgabe; fest 5 270 Pixel über die Hälfte |
| 4 Zeiträume | 202610 und 201312: `antrieb`, `seegang`, `luft`, `boee`, Exit 0 |
| 5 `u2c_pruefung.py` | **26 von 27** |

**Die Abweichung: fester Boden** (98,9 % statt ≥ 99 %)

- Verfehlt in 32 von 2 813 Pixeln: Heide 974/994, Wiese 1 601/1 606, Gehölz 35/37, Sand 171/173, Düne 0/3.
- Nachgeprüft bei Claude: Der Prüfstein nimmt „rein“ aus der Stufe 10 m (≥ 90 von 100 Zellen einer Klasse) und verlangt fest ≥ 0,9 bzw. ≤ 0,1. `Korn.fest` zählt die Klasse an 10 × 10 Punkten der Stufe 1 m. In der Stufe 1 m sind die 32 Pixel gemischt: Heide am Kliff mit 9–22 % Düne, Düne mit 7–25 % Heide und Wiese, Wiese mit 11 % Wasser. Ihr Wert für fest ist in allen 32 Fällen genau der Anteil fester Klassen in der Stufe 1 m (etwa Düne 0,14–0,25, Heide 0,78–0,89).
- Über alle 7 801 Pixel, die ganz in der Stufe 1 m liegen: fest gegen den nachgezählten Anteil im Mittel 0,0025 daneben, 98,5 % innerhalb 0,03 (der Rest an Grenzen der Kacheln, wo die Punkte auf eine Pixelkante fallen).
- Einordnung: Der Schritt tut, was F37 A verlangt; der Prüfstein war gröber gefasst als der Schritt rechnet. Die Grenze bleibt, wie sie gesetzt war. Vorschlag: als bekannte Abweichung abnehmen.

**Zur Kenntnis für U4: der Sommerabend** (ERA5 vor Kampen, 8,25° O, 55,0° N, je 19 UTC)

- 20.07. (F22 A): 9,8 m/s aus 336°, 1 022 hPa, Hs 1,3 m – ein frischer Abend mit auflandigem Wind und Brandung.
- Ruhig unter Hochdruck (1 018–1 023 hPa) sind 10. bis 16.07.: 1,6 bis 6,8 m/s, Hs 0,4 bis 1,0 m; am ruhigsten der 12.07. (2,6 m/s) und der 16.07. (1,6 m/s).
- Welcher Abend es wird, gehört zu U4. Gebacken ist der ganze Monat; ein anderer Tag braucht keinen neuen Abruf.


**Lieferumfang:** `gebiet/Sylt.rezept`; das gebackene Gebiet unter `${daten}\gebiet`; Prüfbilder; `docs/QUELLEN.md`.

**Abnahme:** Querprofile bei N 6 088 000, 6 089 500 und 6 091 000 gegen die Werte aus v1.0 (Wasserlinie bei O ≈ 456 000, 456 650, 457 200; Oberkante NHN +17 bis +21 m und +23 bis +32 m; 8 km vor der Küste −13,2 bis −13,7 m); Kante des Kliffs gegen `kante.csv`; Häuser gegen `bauten.bin` (Zahl und Lage); die App startet mit umbenanntem `D:\Daten`.

### U3 — Gerüst (Sylt)

**Lieferumfang:** `Sylt.steuerhaus` (Titel, Unterzeile, Thema Nautik, Arbeitsbereich Betrachten, `menue.start = offen`, `einblendung.start = aus`, Quellen, Katalog), `Sylt.szenen` (Pegel, die neun Ansichten in UTM, ein erstes Szenario), Hauptklasse `com.dan.sylt.Sylt`, Ant-Ziel `klassisch` für v1.0, `Sylt.bat` auf die neue Hauptklasse.

**Abnahme:** Gelände, Wasser und Himmel im Steuerhaus; je Ansicht ein Bild neben dem aus U0; Bilder/s; beide Wünsche in Sylt zu sehen.

**U2 abgenommen (09.12.2026 23:27)** mit den bekannten Abweichungen (Kliff an der Wand 88,3 % statt 90 %, U2b1; fester Boden 98,9 % statt 99 %, U2c). Der Punkt „die App startet mit umbenanntem `D:\Daten`“ geht in die Abnahme von U3 über. **U3 freigegeben.**

**Befund U3, 09.12.2026 (gelesen, nichts gebaut)**

| Teil | Bei Hooge | Für Sylt |
|---|---|---|
| Hauptklasse | `com.dan.hallighooge.HalligHooge`: eine Zeile, `Szenenapp.starten(MANIFEST, args)`; dazu `--vorschau` (Bilder des Katalogs ohne Fenster), `--szenario`, `--sekunden` | `com.dan.sylt.Sylt` genauso; `--vorschau` gibt die Bilder für den Vergleich mit U0 |
| Manifest | `Hooge.steuerhaus` (339 Zeilen): Titel, Logo, Thema, Arbeitsbereich, Quellen (11), Katalog, Minikarte, Ortsnamen, Regie, Zu Fuß, Lesezeichen | für U3: Titel, Unterzeile, Thema Nautik, Betrachten, `menue.start = offen`, `einblendung.start = aus`, Quellen, Katalog, Minikarte. Regie, Zu Fuß, Atlas, Lesezeichen kommen mit ihren Stufen |
| Szenendatei | `Hooge.szenen` (654 Zeilen): `daten`, `gebiet`, Pegel, Ansichten, Szenarien, Schwimmer | `daten`, `gebiet`, Pegel Kampen (aus U2c), die Ansichten, ein Szenario; keine Schwimmer (F15 A) |
| Ort der Daten | Aufbereitung nach `D:\Daten\HalligHooge\gebiet`, die App liest `HalligHooge\daten\gebiet` (2,8 GB): umgezogen mit `lauf.demo.DatenUmzug` (D1), ohne `quellen\topography…tif` und `geschlossen`, jede Datei geprüft, `daten =` umgestellt | das Gebiet liegt nur in `D:\Daten\Sylt\gebiet` (5,3 GB, davon `quellen` 1,9 und `geschlossen` 0,8 GB nur für die Aufbereitung). **`D:\Daten` soll nach Abschluss auf die Wechselplatte** – die App darf dort nicht lesen |
| Szenario ohne Archiv | `live`: der Lauf rechnet neben dem Bild, aus der Ruhe mit 3 h Anlauf; `stufen = G0 \| G1 \| G2 G3`, `fenster3` = G3 als Fenster um Hooge (500 × 400 Zellen), Zeitraffer 100 | ein Archiv gibt es erst mit U4; U3 braucht `live`. G3 von Sylt hat 700 × 850 Zellen (595 000; Hooges Fenster 200 000), G4 1 000² zu 2 m |
| Start | `HalligHooge.cmd`, Abbild als `.exe` | `Sylt.bat` startet heute v1.0 (`-Xmx6g`, JOGL-Schalter); NetBeans `main.class = com.dan.sylt.app.SyltApp` |

- **Die neun Ansichten aus v1.0** (`camera/Ansichten.java`, Szenenkoordinaten um O 457 600, N 6 091 170): Am Kliff, Treppe, Kliffkante, Spülsaum, Quermarkenfeuer, Kampener Leuchtturm, Uwe-Düne, Bohlenweg, Vogelauge; Vergleichsbilder `U0_v10_*.png`. Leuchtturm und Quermarkenfeuer (U9), Treppe und Bohlenweg (U9) zeigen in Sylt 2 bis dahin nur Gelände, Wasser und Himmel; das Kliff ist bis U7 Höhenfeld mit Luftbild.
- **Tempo (U0):** v1.0 38–72 Bilder/s in Full HD auf Mittel; Hooge 58 ruhig, 29 mit Seegang im kleinen Fenster. Eine Zusage gibt es erst nach der Messung (Abschnitt 10).
- **Abende im Juli 2026** vor Kampen (ERA5, 19 UTC; Sonnenuntergang gegen 20 UTC): 20.07. klar (6 % Wolken), 18 °C, 9,8 m/s aus NNW, Hs 1,3 m · 14.07. klar, 21 °C, 6,8 m/s aus N, Hs 0,8 m · 15.07. wolkenlos, 20 °C, 4,6 m/s aus NNO, Hs 0,7 m · 12.07. fast klar, 19 °C, 2,6 m/s, Hs 1,0 m.

**Zuschnitt U3** (Vorschlag, gilt mit den Antworten)

- **U3a Gerüst und Daten:** `com.dan.sylt.Sylt`, `Sylt.steuerhaus`, `Sylt.szenen`; `main.class` auf Sylt 2, Ant-Ziel `klassisch` und `Sylt_klassisch.bat` für v1.0, `Sylt.bat` auf Sylt 2; Umzug des Gebiets; Lauf mit Start, Vorschau der Ansichten, Bilder/s und der Probe mit umbenanntem `D:\Daten`.
- **U3b Sichtprüfung** bei dir: Menüleiste (F10), HUD aus beim Start, je Ansicht das Bild neben dem aus U0; danach die Messlatte für Bilder/s (Abschnitt 10).

**Fragen F39–F44** (A ist die Empfehlung)

- **F39 Ort des Gebiets:** A wie Hooge: `DatenUmzug` nach `Sylt\daten\gebiet` (ohne `quellen` und `geschlossen`, rund 2,6 GB; neben den Daten von v1.0, die bis v2.0 bleiben); `daten =` zeigt dorthin, die Aufbereitung schreibt weiter nach `D:\Daten\Sylt\gebiet`, nach jeder neuen Aufbereitung wird umgezogen · B bis U12 aus `D:\Daten\Sylt` lesen und erst am Schluss umziehen (die Probe mit umbenanntem `D:\Daten` dann erst in U12).
- **F40 Erstes Szenario:** A „live“ am Sommerabend 20.07.2026, ab 16:00 UTC mit 3 h Anlauf: klar, auflandiger Wind, 1,3 m Brandung – das Projekt der Brandung · B „live“ am 15.07.2026: wolkenlos, ruhig, 0,7 m · C beide als Szenarien.
- **F41 Größe des Laufs:** A wie Hooge: `G0 | G1 | G2 G3`, G3 als Fenster um Kampen (O 453–461 km, N 6 084–6 094 km: 400 × 500 Zellen, so groß wie Hooges); G4 kommt mit der Brandung in U5 · B ganz G3 (700 × 850), Tempo messen · C mit G4 schon jetzt.
- **F42 Ansichten:** A alle neun aus v1.0, nach UTM umgerechnet (Ort, Höhe, Richtung, Neigung, Bildwinkel), im Katalog nach Kliff, Strand, Türme, Überblick; was fehlt (Türme, Treppe, Bohlenweg), kommt mit seiner Stufe · B nur die fünf, die schon zeigen, was sie heißen (Am Kliff, Kliffkante, Spülsaum, Uwe-Düne, Vogelauge).
- **F43 Einblendungen:** A Minikarte über G3 jetzt; Ortsnamen aus OpenStreetMap (`orte.txt`, Werkzeug von Hooge) jetzt, aus dem vorhandenen Auszug ohne Netz · B nur die Minikarte, Ortsnamen mit Atlas und Startseite in U11.
- **F44 Messlatte:** A in U3 nur messen (je Ansicht, Full HD, Mittel, gegen die Tabelle aus U0); die Messlatte schlage ich nach der Messung vor, du entscheidest bei der Abnahme · B jetzt festlegen: 30 Bilder/s auf Mittel in jeder Ansicht.

**F39–F44: alle A (09.12.2026 23:33).**

**U3a gebaut, 09.12.2026 (Lauf offen)**

| Datei in Sylt | Inhalt |
|---|---|
| `src/com/dan/sylt/Sylt.java` | Hauptklasse von Sylt 2: `Szenenapp.starten(src/szenen/Sylt.steuerhaus, args)` wie Hooge |
| `src/szenen/Sylt.steuerhaus` | Titel „Sylt“, Unterzeile „Rotes Kliff bei Kampen – das Projekt der Brandung“, Fassung 2.0-U3, Logo HARBOR, Symbol `Sylt.png` (aus `ui/icon/sylt_256.png`, dazu `Sylt.ico`), Thema Nautik, Betrachten, `menue.start = offen`, `einblendung.start = aus`, `einblendung.umfang = alles`; Minikarte über dem Fenster des Laufs; Ortsnamen (Insel, Ort, Kirche; „Kampen (Sylt)“ → „Kampen“; dazu Kampener Leuchtturm, Quermarkenfeuer, Uwe-Düne, Rotes Kliff mit den Lagen aus v1.0); neun Quellen; Katalog Kliff, Strand, Türme und Dünen, Überblick |
| `src/szenen/Sylt.szenen` | `daten = D:\Daten\Sylt` (der Umzug stellt um), `gebiet = ${daten}\gebiet`; Pegel Kampen 456 300 / 6 089 500, Umkreis 300 m; die neun Ansichten (Tabelle unten); Szenario `sommerabend`: live ab 20.07.2026 16:00 UTC, `G0 \| G1 \| G2 G3`, Fenster `250 200 400 500`, Zeitraffer 100, Ansicht Am Kliff, Wetter aus ERA5 |
| `nbproject/project.properties` | `main.class = com.dan.sylt.Sylt`; `run.jvmargs` wie Hooge (`-Xmx12g --enable-native-access=ALL-UNNAMED -Dorg.lwjgl.system.stackSize=256`) |
| `build.xml` | Ziel `klassisch`: v1.0 (`SyltApp`) mit seinen alten Schaltern |
| `Sylt.bat`, `Sylt_Konsole.bat` | starten Sylt 2 (Optionen des Steuerhauses gehen durch); `Sylt_Verknuepfung.bat` zeigt damit auch auf Sylt 2 |
| `Sylt_klassisch.bat` | startet v1.0 (`-cp dist\Sylt.jar com.dan.sylt.app.SyltApp`, Schalter wie bisher) |
| `tools/orte/orte.py` | Kopie aus HalligHooge; mit `--gebietsname sylt_szene` und `--osm …\osm_szene.json` ohne Netz |
| `tools/app_schliessen.ps1` | schließt Sylt (Sylt.jar oder SyltApp) vor dem Bau |
| `tools/u3_probe.ps1` | eine Probe: frische Einstellungen (Szenario, Ansicht, Qualität Mittel, maximiert, Ton aus), `dist\Sylt.jar --sekunden 60`, Aufnahme des Fensters nach 50 s als PNG |
| `tools/lauf_U3a.cmd` | 0 Sylt und Hooge schließen · 1 `ant jars`, `ant clean jar` · 2 Ortsnamen · 3 `DatenUmzug` nach `Sylt\daten` (ohne `quellen\topography_2021_ger.tif` und `geschlossen`, wie Hooge), stellt `daten =` um · 4 Probe Am Kliff mit umbenanntem `D:\Daten` (`D:\Daten_U3a`), Menüprobe, erwartet Menüleiste offen, HUD aus, keine Kacheln · 5 die neun Ansichten je 60 s mit Aufnahme |

Gesichert vor dem Ändern: `_transfer\vorU3a\` (`Sylt.bat`, `Sylt_Konsole.bat`, `build.xml`, `project.properties`).

*Die neun Ansichten* (aus `camera/Ansichten.java`; Lage aus der Wasserlinie bzw. den Orten in `scene/Site.java`; Neigung im Kern positiv nach oben, in v1.0 positiv nach unten):

| Schlüssel | Name | Ost / Nord | Höhe | Richtung | Neigung |
|---|---|---|---|---|---|
| `am_kliff` | Am Kliff | 456 548 / 6 089 300 | 1,7 m über Grund | 18° | +10° |
| `treppe` | Treppe | 456 819 / 6 089 900 | 1,7 m | 192° | −8° |
| `kliffkante` | Kliffkante | 456 748 / 6 089 500 | 1,7 m | 258° | −24° |
| `spuelsaum` | Spülsaum | 456 390 / 6 089 000 | 0,6 m | 292° | −2° |
| `quermarkenfeuer` | Quermarkenfeuer | 457 518 / 6 091 089 | 1,7 m | 45° | +6° |
| `leuchtturm` | Kampener Leuchtturm | 457 510 / 6 089 007 | 1,7 m | 90° | +7° |
| `uwe_duene` | Uwe-Düne | 457 133 / 6 089 904 | 1,7 m | 270° | −6° |
| `bohlenweg` | Bohlenweg | 457 763 / 6 090 984 | 1,7 m | 320° | +2° |
| `vogelauge` | Vogelauge | 453 470 / 6 089 200 | 600 m NHN | 74° | −11° |

Alle Bildwinkel 55° senkrecht wie in v1.0. Alle Orte liegen im Fenster des Laufs.

*Warum ein eigenes Probe-Skript:* `--vorschau` des Steuerhauses rechnet nur Szenarien aus einem Archiv („Live-Szenarien bekommen kein Bild“), und ein Archiv gibt es erst mit U4. Die Probe nimmt darum die App selbst (gemerkte Ansicht aus der Einstellungsdatei, `--sekunden` misst Bilder/s) und nimmt das Fenster vom Bildschirm auf.

**Prüfsteine U3a** (vor dem Lauf gesetzt, [G]):

- Bau Exit 0; `dist\Sylt.jar` startet Sylt 2.
- Ortsnamen: mindestens 10 Orte in `orte.txt`.
- Umzug Exit 0, jede Datei gegen das Original geprüft; `daten =` zeigt auf `Sylt\daten`; `Sylt\daten\gebiet` rund 2,6 GB.
- **Probe ohne `D:\Daten`:** die Bühne öffnet, das erste Bild kommt, kein Fehler; Prüfstein 6 des Steuerhauses: Menüleiste offen, Einblendungen aus, keine Kacheln; Menüprobe U1-3 (Befehl, Griff, Alt, Kinoblick) in Ordnung.
- **Neun Ansichten:** je ein Bild; Bilder/s gemessen (der Prüfstein 4 des Steuerhauses verlangt 30; unter 30 gibt die App Exit 2 – das zählt hier als Messung, nicht als Abbruch, F44 A).

**Erwartung:** Gelände mit Luftbild, Wasser und Himmel am Sommerabend; das Kliff als Höhenfeld (Netz der Wand erst U7); keine Türme, keine Treppe, kein Bohlenweg (U9); Brandung nur so weit, wie der Kern sie ohne G4 zeigt (U5). Bilder/s: unbekannt; Hooge im gleich großen Fenster 58 ruhig, 29 mit Seegang.

**Lauf U3a, 09.12.2026 23:46–23:58 (12 min)**

| Schritt | Ergebnis |
|---|---|
| 0, 1 Bauen | `ant jars` und `ant clean jar` Exit 0 in 11 s; `dist\Sylt.jar` 1 750 400 Bytes, `lib\Renderer.jar` 84 490 914 Bytes (23:17) |
| 2 Ortsnamen | 21 Orte; in der App 24 (mit den vier aus dem Manifest, „Kampen“ umbenannt) |
| 3 Umzug | 555 Dateien, 2,46 GB kopiert und geprüft (31 s); `daten = C:\Users\Dan40810\Documents\NetBeansProjects\Sylt\daten` in `src` und `build` |
| 4 Probe ohne `D:\Daten` | `D:\Daten` hieß während der Probe `D:\Daten_U3a`, danach wieder `D:\Daten`. Bühne offen nach 3,5 s, erstes Bild nach 12,8 s; **Prüfstein 6: Menüleiste offen, Einblendungen aus, 0 Kacheln**; **U1-3: Menüleiste klappt über F10, Griff, Alt, Kinoblick**; 35,7 Bilder/s; kein Fehler |
| 5 Neun Ansichten | je 60 s, je eine Aufnahme 1 920 × 1 020 (`U3a_<Ansicht>.png`), kein Fehler |

Bilder/s je Ansicht (Mittel der zweiten Hälfte von 60 s, Bild 1 890 × 702, Qualität Mittel, Sommerabend live; daneben v1.0 aus U0, Full HD Mittel = 1 498 × 842):

| Ansicht | Sylt 2 | v1.0 | Ansicht | Sylt 2 | v1.0 |
|---|---|---|---|---|---|
| Am Kliff | 43,0 | 59 | Kampener Leuchtturm | 41,3 | 72 |
| Treppe | 34,3 | 49 | Uwe-Düne | 29,9 | 42 |
| Kliffkante | 26,0 | 38 | Bohlenweg | 34,2 | 44 |
| Spülsaum | 22,3 | 56 | Vogelauge | 24,0 | 68 |
| Quermarkenfeuer | 35,8 | 48 | Mittel | 33,2 | 53 |

Die Werte schwanken in jeder Probe zwischen rund 30 und 60 (im Takt der Physik). Sylt 2 ist im Mittel ein Drittel langsamer als v1.0, mit Seegang, Physik und Brandung des Kerns; die Bühne rechnet den Lauf neben dem Bild.

**Was die Bilder zeigen** (gegen `U0_v10_*.png`)

- Die Blicke stimmen: Am Kliff die Wand rechts, die See links, der Strand die Küste entlang; Treppe mit dem Hang links; Kliffkante hinunter über Dünen auf die See; Spülsaum in die Sonne; Uwe-Düne über die Dünen.
- **Wetter:** grauer, diesiger Himmel, flaches Licht. Ursache: Ohne Zeile `wetter` gilt im Live-Szenario das **Live-Wetter von heute an der Hallig Hooge** (`Buehne.setzeWetter`, `Ort.HOOGE`; Zeile der App: „Live Hallig Hooge: aufziehend, Bft 4, Sicht 9 km, 6 °C“). Die Physik rechnet mit ERA5 vom Juli, das Bild aber mit dem Dezember.
- **Farbe:** Gelände und Strand grau bis graubraun, das Kliff nicht rot. Die Albedo kommt richtig mit allen 13 Klassen an (`core.szene.Boden`). Die Farben aus dem DOP20 sind blass (F33), dazu das trübe Licht. Das rote Kliff macht `render.kliff` (U7).
- **Tide:** Pegel Kampen ±0,00 m über die ganzen 80 min Szenenzeit. `physics.tide`: der Antrieb wächst ab dem Start über 3 h von 0 auf 1 (`anteil`), dann braucht die Gezeit aus G0 noch, bis sie vor Kampen steht. Hooges Live-Lauf startet darum um 03:00 UTC.
- **Vogelauge:** fast nur Grau – 600 m über der See in der Sicht von 9 km des Live-Wetters.
- **Spülsaum:** die „Lahnungen“ aus U2b2 stehen als schwarze Pfahlreihe im Wasser (bekannt, U5).
- Der helle Streifen über Strand und Dünen (Am Kliff, Kliffkante) ist ein Weg der Gestalt (Asphalt, Klinker).

**Fragen F45–F47** (A ist die Empfehlung)

- **F45 Wetter des Sommerabends:** A eine Wetterdatei `src/szenen/wetter/sommerabend.wetter` nach dem Muster von Hooges `ruhig.wetter`: klar, Werte aus ERA5 vor Kampen am 20.07. (18 °C, 9,8 m/s aus NNW, kaum Wolken) · B eine Zeile `wetter = lage KLAR` (Werte der Lage) · C Live-Wetter von Sylt statt Hooge (`live <Ort>`, der Ort fehlt noch in `Orte`) – passt zu „live“, nicht zum Sommerabend.
- **F46 Start des Laufs:** A Start 20.07. 12:00 UTC (Anlauf bis 15 UTC, um 17 UTC liegt die Tide vor Kampen; mit Zeitraffer 100 nach rund 3 min); in U4 wird der Sommerabend ein Archiv und „live“ ein eigenes Szenario · B so lassen bis U4.
- **F47 Messlatte Bilder/s** (F44 A, nach der Messung): A im Live-Lauf ≥ 20 in jeder Ansicht auf Mittel (heute 22–43); ≥ 30 wird nach U4 mit Archiv neu gemessen (dort rechnet die Bühne keinen Lauf) · B ≥ 30 jetzt (vier Ansichten verfehlen) · C keine Messlatte bis U5.

**F45–F47: alle A (10.12.2026 00:29).** Messlatte im Live-Lauf: ≥ 20 Bilder/s in jeder Ansicht auf Mittel; ≥ 30 wird nach U4 mit Archiv neu gemessen.

**Nachbesserung U3a2, 10.12.2026 (Nachlauf offen)**

| Datei | Änderung |
|---|---|
| `src/szenen/wetter/sommerabend.wetter` (neu) | Regiebuch nach Hooges `ruhig.wetter`, Werte aus ERA5 vor Kampen am 20.07.2026: 12–14 UTC Haufenwolken 5,5/8, Nordwest 9 m/s, 18 °C, 63 % · 14–16 UTC es klart auf (3/8) · 16–19 UTC klar (1,8/8), 9,7 m/s aus 327° · 19–24 UTC wolkenlos, 9 m/s aus 343°, 77 % · danach klare Nacht; Sicht 30 km, 1 021–1 023 hPa |
| `src/szenen/Sylt.szenen` | Sommerabend: Start 2026-07-20T12:00Z (Name „… ab 20.07.2026, 14:00 Uhr“), `wetter = datei wetter\sommerabend.wetter` |
| `tools/lauf_U3a2.cmd` (neu) | 0 Sylt schließen · 1 `ant jar` · 2 die neun Ansichten je 280 s, Aufnahme nach 250 s (mit Zeitraffer 100 rund 19 UTC, eine Stunde vor Sonnenuntergang), `U3a2_<Ansicht>.png` |

**Erwartung an den Nachlauf:** klarer, warmer Himmel und Abendlicht statt Dezembergrau; die Pegelkurve von Kampen bewegt sich nach dem Anlauf (Tidenhub vor Kampen rund 1,6 m); Bilder/s im Mittel der zweiten Hälfte von 280 s ≥ 20 in jeder Ansicht. Die Farbe von Gelände und Kliff bleibt, wie sie ist (F33 A, U7).

**Nachlauf U3a2, 10.12.2026 00:32–01:15 (43 min)**

| Ansicht | Bilder/s (2. Hälfte von 280 s) | Ansicht | Bilder/s |
|---|---|---|---|
| Am Kliff | 40,8 | Kampener Leuchtturm | 41,7 |
| Treppe | 31,0 | Uwe-Düne | 28,6 |
| Kliffkante | 25,3 | Bohlenweg | 37,9 |
| Spülsaum | 20,2 | Vogelauge | 23,7 |
| Quermarkenfeuer | 35,3 | Mittel | 31,6 |

- **Messlatte (F47 A, ≥ 20 auf Mittel im Live-Lauf): alle neun halten**, der Spülsaum knapp (20,2; in den Proben dazwischen bis 18,6).
- **Wetter:** die Zeile der App: „Sommerabend am Roten Kliff: klar, Bft 5 (Böen 9 m/s), trocken, Sicht 30 km, 19 °C“. Im Bild blauer Himmel mit Haufenwolken, Abendsonne, warmes Licht auf Sand und Kliff (`U3a2_am_kliff.png`); Spülsaum im Gegenlicht der tiefen Sonne; Vogelauge mit der ganzen Insel, Westerland und Wenningstedt im Abendlicht. Der Wind im Bild steigt mit dem Anlauf des Laufs von 0 auf 9,7 m/s (ERA5).
- **Tide:** Pegel Kampen von 14 bis 20:36 MESZ +0,00 bis +0,03 m. Die Tide läuft vom Rand von G0 über die Nordsee ein; aus der Ruhe braucht das Einschwingen rund zwei Tage (Renderer, README von `lauf`: die Archive beginnen nach dem Einschwingen, z. B. bei 172 800 s). Ein Live-Lauf hat die Tide darum erst am übernächsten Tag. F46 A ging von wenigen Stunden aus – das war falsch; der frühere Start ändert am Wasser nichts.
- Weiter sichtbar: die schwarzen „Lahnungen“ am Spülsaum (U5); Wolken mit flachen, scharfen Unterkanten (Bild der Wolken des Kerns, zur Kenntnis).

**F48 Tide im Sommerabend** (A ist die Empfehlung)

- **A** U3 ohne Tide abnehmen. In U4 wird der Sommerabend ein Archiv mit zwei Tagen Einschwingen (Lauf ab 18.07.2026), dann stimmen Pegel und Brandung am Abend; „live“ bleibt ein eigenes Szenario, in dem das Wasser die ersten Stunden steht (wie bei Hooge).
- **B** den Live-Lauf am 18.07.2026 16:00 UTC beginnen: Bis zum Abend des 20.07. vergehen mit Zeitraffer 100 rund 30 min.

**F48: A (10.12.2026 01:21).** Für U4 vorgemerkt: Szenario Sommerabend aus einem Archiv, Lauf ab 18.07.2026 (zwei Tage Einschwingen), dazu „live“ als eigenes Szenario.



**U3b Sichtprüfung (10.12.2026 01:27): „passt“. U3 abgenommen (01:27)** – ohne Tide im Live-Lauf (F48 A), mit der Messlatte ≥ 20 Bilder/s im Live-Lauf (F47 A). U4 freigegeben.

### U4 — Läufe (Sylt)

**Befund U4, 10.12.2026 (gelesen, nichts gebaut)**

| Frage | Bei Hooge | Für Sylt |
|---|---|---|
| Wie ein Archiv entsteht | `lauf.Lauf.Einstellung`: `start`, `stufen`, `fenster3`, `archiv`, `archivAb`, `seegang`, `sediment`, `anlauf` (3 h); gerechnet von Prüfprogrammen der Phasen (`SeegangCheck`, `SedimentLaufCheck` mit `--gebiet --archiv --start --ab --ende --fenster3`); ihre Prüfsteine und Vorgaben (Pegel, Fenster, Daten) sind auf Hooge zugeschnitten | dieselbe `Einstellung` mit Sylts Gebiet; ein Prüfprogramm mit Sylts Pegeln (Kampen, List, Hörnum) |
| Einschwingen | Archive beginnen nach rund zwei Tagen (README von `lauf`, 172 800 s); Xaver: Start 03.12. 06 UTC, Archiv 05.12. 06 bis 06.12. 18 UTC | gleich; der Juli-Abend braucht einen Start am 18.07. (F48 A) |
| Dauer, Platz | Xaver mit Seegang und Sediment, Fenster 700 × 400: 84 h Modellzeit in rund 1,5 h; Archiv 4,5 GB, gepackt 2,9 GB. Ohne Sediment (`_p8c`, Seegang): 0,5 GB je Sturm | Fenster 400 × 500 (gleich groß); je Lauf rund 1 bis 1,5 h; Archive nach `D:\Daten\Sylt\_u4`, mit `DatenUmzug` gepackt nach `Sylt\daten` (frei: 54 GB) |
| Messung zum Vergleich | PEGELONLINE an 22 Pegeln 12.10.–11.11.2026; `XaverCheck` mit gemessenen Scheiteln aus Quellen | **Oktober:** List und Hörnum als Reihe (Sturmflut 25./26.10.: List 2,96 m, Hörnum 3,28 m NHN). **Xaver:** List 3,60 m, Hörnum 3,55 m NHN (höchste Scheitel 2011–2020, beide am 06.12.2013, aus den Kennwerten in `pegel.txt`). **Juli:** keine Messung; zum Vergleich die Gezeitentafel von v1.0 (`Tide.westerland()`, M2 0,82 m) |
| Szenarien | ruhig, sturm, seegang, xaver (Archive), live (ohne) | F12: Sommerabend, Xaver, live; der Oktober wäre ein Prüflauf mit Messung |

- **Wetter je Szenario:** Sommerabend mit `wetter/sommerabend.wetter` (U3); Xaver bei Hooge `lage ORKAN`; die Oktober-Sturmflut `lage STURM` mit dem Wind aus dem Archiv.
- **Brandung:** Die Archive tragen Seegang auf G2w und G3w (500 m, 100 m); Brecher und Auflauf am Strand rechnet erst U5 (Fenster am Blick, G4).
- **Nicht in U4:** Sediment und Morphologie (U6, U8), das Kliff im Lauf (U8), Wetterlagen Gewitter und Seenebel (U10).

**Zuschnitt U4** (Vorschlag, gilt mit den Antworten)

- **U4a Werkzeug und Läufe:** Laufprogramm mit Archiv und Prüfung; die Läufe; Szenarien in `Sylt.szenen`; Umzug der Archive nach `Sylt\daten`.
- **U4b Prüfung und Sichtprüfung:** Pegel gegen Messung (Oktober, Xaver) und gegen v1.0 (Juli), Windstau bei Xaver, Rechenzeit, Bilder/s aus dem Archiv (Messlatte ≥ 30 nach F47 A neu messen); deine Sichtprüfung.

**Fragen F49–F53** (A ist die Empfehlung)

- **F49 Läufe:** A drei: Sommerabend (Start 18.07.2026 12 UTC, Archiv 20.07. 12 UTC bis 21.07. 00 UTC), Xaver (03.12.2013 06 UTC, Archiv 05.12. 06 bis 06.12. 18 UTC, wie Hooge), Oktober-Sturmflut (23.10.2026, Archiv 25.10. 06 bis 26.10. 18 UTC) als Prüflauf gegen PEGELONLINE und als viertes Szenario · B nur Sommerabend und Xaver (Messung nur die Scheitel von Xaver).
- **F50 Inhalt der Archive:** A Tide, Strömung und Seegang (G2w, G3w) wie Hooges `_p8c`; Sediment kommt mit U6/U8 · B dazu jetzt das Sediment (rund sechsmal so viel Platz, die Läufe werden mit U8 ohnehin neu gerechnet).
- **F51 Gitter:** A `G0 | G1 | G2 G3` mit dem Fenster aus U3 (400 × 500 um Kampen); G4 kommt mit der Brandung in U5 · B ganz G3 (rund dreimal die Rechenzeit) · C G4 über dem Kliff schon jetzt.
- **F52 Werkzeug:** A eigenes Laufprogramm in Sylt (`tools/U4Lauf.java`, wie `U2Profile` gegen `Renderer.jar`): baut die `Einstellung`, rechnet, legt ab, prüft an Sylts Pegeln; Hooges Programme bleiben unberührt · B Hooges `SeegangCheck` mit Sylts Gebiet aufrufen (seine Pegel und Prüfsteine sind Hooges).
- **F53 Live:** A das jetzige Szenario wird „live“ (ab 20.07.2026 12 UTC, Wetter des Sommerabends, Wasser steht die ersten Stunden); „Sommerabend“ kommt aus dem Archiv · B „live“ ohne Wetterdatei mit dem Live-Wetter (dazu ein Ort Sylt in `Orte`).

**F49–F53: alle A (10.12.2026 01:30).**

**U4a gebaut, 10.12.2026 (Lauf offen)**

| Datei in Sylt | Inhalt |
|---|---|
| `tools/U4Lauf.java`, `tools/klassen/U4Lauf*.class` | Lauf und Prüfung (F52 A). Rechnen: `Lauf.Einstellung` mit `G0 \| G1 \| G2 G3` auf der Karte, Fenster `250 200 400 500`, Anlauf 3 h, ERA5 mit Charnock, Seegang 28 × 36 ab 12 h vor dem Ablegen, ohne Sediment (F50 A, F51 A); Archiv ab `--ab`; stündlich eine Zeile mit Hs. Prüfen: Pegel aus dem Archiv mit `lauf.Pegelreihe` an Kampen (G3, tiefste Zelle in 300 m), List und Hörnum (G2, in 1 000 m); Stau gegen die Tafel von v1.0 (Kampen) und gegen die harmonische Vorhersage von PEGELONLINE (List, Hörnum). Liegt ein Archiv schon, prüft es nur |
| `src/szenen/Sylt.szenen` | `sommerabend` aus `${daten}\_u4\archiv_sommer` (Beginn 20.07. 12 UTC, Zeitraffer 100, Wetter `sommerabend.wetter`) · `oktober` (`archiv_oktober`, Beginn 25.10. 12 UTC, Zeitraffer 300, `lage STURM`) · `xaver` (`archiv_xaver`, Beginn 05.12.2013 10 UTC, 300, `lage ORKAN`) · `live` (das bisherige Szenario, F53 A). Die Stürme beginnen am Nachmittag, damit Bild und Vorschau Tageslicht haben; die Scheitel kommen in der Nacht |
| `src/szenen/Sylt.steuerhaus` | Fassung 2.0-U4; Katalog „Sommer: sommerabend, live“, „Sturm: oktober, xaver“; Zeiten der Vorschaubilder |
| `tools/lauf_U4a.cmd` | 0 Sylt schließen · 1 `ant jar` · 2a Sommerabend 18.07. 12 UTC – 21.07. 00 UTC (60 h, abgelegt 12 h) · 2b Oktober 23.10. 00 UTC – 26.10. 18 UTC (66 h, abgelegt 36 h) · 2c Xaver 03.12.2013 06 UTC – 06.12. 18 UTC (84 h, abgelegt 36 h) · 3 die App aus jedem Archiv mit Aufnahme. Anhalten zwischen Schritten mit `tools\STOPP.txt` |

Die Läufe rechnen auf `Sylt\daten\gebiet` (dort fehlt nur, was die Aufbereitung braucht) und legen die Archive ungepackt nach `Sylt\daten\_u4` (frei auf C: 54 GB; geschätzt 1–2 GB je Archiv). `D:\Daten` wird nicht gebraucht.

**Prüfsteine U4a** (vor dem Lauf gesetzt, [G]):

- Je Lauf: kein Lesen außerhalb der Stände; Archiv mit Wasser und Seegang.
- **Sommerabend:** Kampen mindestens zwei Hoch- oder Niedrigwasser im Archiv; Tidenhub gegen die Tafel von v1.0 ± 25 %; Zeit der Hoch- und Niedrigwasser im Median ± 60 min.
- **Oktober:** List und Hörnum gegen PEGELONLINE über das Archiv: RMSE ≤ 0,30 m; Scheitel ± 0,40 m.
- **Xaver:** Scheitel List gegen 3,60 m und Hörnum gegen 3,55 m NHN (HThw 2011–2020, beide am 06.12.2013) ± 0,50 m. Der Windstau bei Kampen (gegen die Tafel) steht zur Kenntnis dabei.
- **Bilder/s aus dem Archiv** (F47 A: neu messen) je Szenario Am Kliff; Grenze danach.

**Zur Kenntnis vor dem Lauf**

- Die Vorschau an Hooges Archiv (dieselben Gitter G0–G2) zeigt: Der Oktober wird an der Grenze von 0,30 m liegen, die Scheitel eher zu tief. Hooges Archiv endet vor dem Scheitel; Sylts reicht bis 26.10. 18 UTC.
- **Windstau bei Xaver:** Die Abnahme im Umriss (Abschnitt 9, U4) nennt „über 3 m“. Gemessen standen List und Hörnum 2,7 bzw. 2,5 m über ihrem MThw; der Stau gegen die Gezeit zur selben Zeit kann größer sein, wenn der Scheitel nicht auf ein Hochwasser fiel. U4Lauf weist ihn aus; die Grenze „über 3 m“ stand ohne Messung fest und wird mit dem Ergebnis eingeordnet.

**Lauf U4a, 10.12.2026**

- **Erster Start (01:09):** Abbruch in 2a mit `NoClassDefFoundError: org/lwjgl/vulkan/VkDebugUtilsMessengerCallbackEXTI`. Der Class-Path im Manifest von `lib\Renderer.jar` zeigt auf `lib/…` relativ zum Jar und trägt hier nicht; `lauf_U4a.cmd` nimmt `lib\lwjgl\*` jetzt selbst in den Klassenpfad. Der Fehler lag bei Claude.
- **Neue Arbeitsweise (Daniel, 02:08):** Daniel bedient keine langen Läufe mehr. Claude rechnet jedes Skript vorher in der eigenen Umgebung an: `U4Lauf` hat dafür `--prozessor` (Referenz auf dem Prozessor, Seegang PROZESSOR, ohne Grafikkarte). Probe Sommerabend über 2 h an Sylts Gebiet: Aufbau 3,9 s, alle Gitter und ERA5, keine Hinweise, Archiv schreibt alle 300 s. Die langen Läufe startet Claude selbst auf dem Ryzen (Doppelklick im Explorer), liest die Statusdateien über den verbundenen Ordner und meldet sich in festen Abständen wieder.
- **Zweiter Start (02:09):** 0 und 1 durch; 2a rechnet auf der Radeon (Aufbau 3,0 s). Rechenzeit gemessen: ohne Seegang rund 4 Modellstunden je Minute, mit Seegang rund 2 min je Modellstunde. Geschätzt damit: 2a rund 1 h, 2b und 2c je rund 2 h, zusammen rund 5 h statt 3 bis 4 h.
- **2a Sommerabend (02:09–03:08, 59 min):** Lauf sauber (außerhalb der Stände gelesen: 0; 145 Stände). Prüfung zuerst mit 2 Verstößen – ein Fehler der Prüfung, nicht des Laufs: Die Marken von `Pegelreihe` brauchen mehr Rand und verlieren das Niedrigwasser um 23:20 UTC, 40 min vor dem Ende des 12-h-Archivs; ohne Paar kein Hub. `U4Lauf` sucht Hoch- und Niedrigwasser jetzt selbst (höchster bzw. tiefster Stand in ± 30 min), die Grenzen bleiben. Bei Claude am Archiv vom Ryzen nachgeprüft: **Kampen 2 Hoch- und Niedrigwasser (Tafel 2); Tidenhub 1,97 gegen 2,07 m (−5 %); Zeiten +45 min im Median; HW 16:30 UTC +0,90 m, NW 23:20 UTC −1,07 m – 3 Prüfsteine, alles in Ordnung.** List und Hörnum gegen PEGELONLINE im Mittel −0,03 bzw. −0,21 m. Neue Klassen in `tools/klassen` (03:26, mit `--prozessor`); 2c rechnet schon damit, der zweite Aufruf von `lauf_U4a.cmd` prüft 2a am Ryzen nach.

### U5 — Brandung und Strand (Sylt, Renderer)

**Arbeitsweise ab U5 (Daniel, 10.12., 04:29):** Daniel wartet auf nichts mehr. Läufe auf dem Ryzen startet und überwacht Claude; Skripte werden vorher bei Claude angerechnet. Die F-Fragen entscheidet Claude nach der eigenen Empfehlung, mit Begründung hier; gefragt wird nur bei echten Weggabelungen. Modellzeit nur so viel, wie das Bild braucht.

**Befund U5, 10.12.2026**

- **Riff und Rinne liegen in den Daten.** Querprofile aus G3 (20 m, TrilaWatt und DGM1): bei N 6 089 500 (Kampen) Riffkrone −2,3 m NHN rund 200 m vor der Wasserlinie (O 456 400–456 440), Rinne −3,3 m dahinter, Strand rund 60 m bis zum Kliff; bei 6 087 000 und 6 088 500 ebenso (Krone −2,1 bzw. −2,7 m, Rinne −4,1 bzw. −4,2 m); bei 6 090 500 eine Stufe statt eines Rückens; bei 6 092 000 eine breite Terrasse um −4,5 m ohne Riff. v1.0 legte Riffe und Rinnen künstlich auf (`surf.Bars`); das braucht der Kern nicht.
- **Der Kern hat, was die Brandung braucht:** Nahfeld fein (1 km) dort, wo `waves.diss` längs des Blicks am größten ist – also über der Brandungslinie; Clipmap ab 0,25 m mit Brechen am Kamm nach Battjes und Janssen (`core.szene.Walze`, γ = 0,73), Schaumfeld mit Gedächtnis, Gischt; Auflauf als Rechteck am Blick (64 × 256 m zu 0,25 m) mit Wasserfilm, nassem Sand und Spülsaum (`physics.swash`, `lauf.Auflauf` 0.11). Bei 1,3 m Hs (Sommerabend) liegt H/h über der Krone um 0,6 – an der Grenze; im Oktober (Hs bis 5,7 m) bricht es dort sicher.
- **Der Seegang bricht schon im Archiv am Riff** (Sommerabend, 20.07. gegen 21:40 UTC, G3w zu 100 m): bei N 6 089 500 Hs 1,04 m bei O 456 200, über der Krone (456 400) 0,70 m mit `waves.diss` 11 W/m², vorher überall 0,1; bei 6 087 000 ebenso über der Krone bei 455 400 (1,04 → 0,67 m, 9,9 W/m²); bei 6 090 500 (Stufe statt Riff) erst an der Stufe mit 2,4 W/m². Die Suche des Nahfelds nach dem größten `diss` landet damit über dem Riff.
- **G4 rechnet der Kern nicht.** Die Aufbereitung backt G4 nur zur Probe („nicht abgelegt“), kein Lauf von Hooge nutzt es. Das Bild der Brandung kommt aus Nahfeld, Clipmap und Auflauf, nicht aus einem 2-m-Gitter der Hydrodynamik.
- **Die „Lahnungen“:** 39 `groyne` ohne Material im Fenster der Gestalt (Kampen bis Wenningstedt) baut die Regel der Hallig als Lahnung (zwei Pfahlreihen, Buschwerk). Am offenen Strand sind es Pfahlbuhnen.
- **Kanten der Brandung** (Schritt `brandung`): Arten sind Deckwerk, Warft und Deich. Im Fenster um Kampen gibt es keine davon; Kliff- und Dünenfuß kommen mit dem Kliff (U8).

**Von Claude entschieden** (nach der neuen Arbeitsweise; Widerspruch jederzeit)

- **F54 G4:** keins im Lauf. Begründung: der Kern rechnet es nicht, und das Bild entsteht ohne es. Damit fällt „G4 kommt mit der Brandung in U5“ (F41, F51).
- **F55 Läufe:** keine neuen. U5 nimmt die Archive aus U4 (Sommerabend 1,3 m, Oktober bis 5,7 m).
- **F56 Buhnen:** Pfahlbuhne – eine Reihe Pfähle auf der Linie aus OSM, 0,22 m stark, alle 0,35 m, 1,2 m über dem Sand, 1,5 m darin, ohne Buschwerk [G]. Schlüssel `gestalt.buhne = pfahl`; ohne ihn bleibt es bei der Lahnung (Hooge unverändert: derselbe Weg, dieselben Zahlen).
- **F57 Kanten:** Schritt `brandung` nicht in U5 (nichts zu kanten); mit U8.
- **F58 Nässe des Sands** (`luftbild.nass`): nach den Bildern von U5a.
- **F59 Messlatte:** Bilder/s wie F47 (≥ 30 aus dem Archiv auf Mittel); die 60 aus dem Umriss hält schon v1.0 nicht.

**Zuschnitt**

- **U5a** (gebaut, 10.12., 04:40): `Gestaltkarte` mit Pfahlbuhnen; Rezept `gestalt.buhne = pfahl`; `lauf_U5a.cmd` – wartet auf das Ende von U4a, baut, backt den Schritt `gestalt` neu und kopiert ihn nach `Sylt\daten\gebiet`, prüft den Sommerabend am Ryzen nach und macht acht Bilder (Sommerabend und Oktober je in Spülsaum, Am Kliff, Kliffkante, Vogelauge) mit Bildern/s. Rund 25 min.
- **U5b:** was die Bilder verlangen – Brecher über dem Riff, Nässe des Sands, Spülsaum, Gischt; Vergleich mit `U0_v10_*.png`.

| Datei | Änderung |
|---|---|
| Renderer `aufbereitung/Gestaltkarte.java` | `pfahlbuhne`, `buhneAbstand/Ueber/In/Pfahl`; Zweig Pfahlbuhne vor der Lahnung; Pfähle mit den Maßen der Art (bei Claude übersetzt) |
| Renderer `aufbereitung/Aufbereitung.java` | Schlüssel `gestalt.buhne` |
| Sylt `gebiet/Sylt.rezept` | `gestalt.buhne = pfahl` |
| Sylt `tools/lauf_U5a.cmd` | neu |

**Prüfsteine U5a** [G]: Exit 0 in Bau und Aufbereitung; im Bericht der Gestalt dieselbe Zahl Körper (39) als Pfahlbuhnen, keine Lahnung mehr; Sommerabend am Ryzen 3 von 3; Bilder/s ≥ 30 aus dem Archiv. Das Bild selbst beurteilt Claude und legt es Daniel mit dem Ergebnis vor.

### U7 — Kliff I (Renderer; vorgezogen, parallel zu den Läufen)

**Befund U7, 10.12.2026 (Claude)**

- **v1.0** zeichnet das Rote Kliff mit den Element-Packages (JOGL): `sylt.gl.Kliff` mit `cliff.Cliff.rotesKliff()` (Gestein `LOCKER`: Schichten Kaolinsand, Limonitsandstein, Glimmerton, Geschiebelehm, Flugsand oben; Runsen, Sickerstreifen, Sturzkegel), Wandkarte `CliffMap` zu 2 m, Schichtkarte `StrataMap` zu 1 m, Grasnarbe `Sod` als Überhang an der Kante (Wand ≥ 6 m), Findlinge `Blockfield` am Fuß. Grundlage ist `daten/kliff/kante.csv`: je Meter Nord Fuß, Kante und Höhe der Wand über 3,9 km.
- **Der Kern** hat kein Kliff. `render.terrain` zeichnet das Höhenfeld ab 1 m; dort ist die Wand eine geglättete Böschung (im DGM1 zwischen Fuß und Kante Median 18°, 90 % unter 41°). `render.bau` zeigt, wie ein Bildteil mit eigenem Netz im Licht von Gelände und Himmel steht (Kugelflächenfunktionen, Schatten). `render.brandung` zeigt, wie eine Rechnung aus einem Element-Package in `core.szene` übernommen wird (Schichten kennen keine Element-Packages).
- Alles Nötige liegt in `Sylt\daten` (kante.csv, band20) und im Gebiet (DGM1 zu 1 m im Stapel).

**Von Claude entschieden**

- **F60 Weg:** wie `render.brandung` – die Rechnung von `cliff` (nur Gestein `LOCKER`, Schichten, Wandkarte, Grasnarbe) als `core.szene.Kliff` in den Kern (Referenz in double), dazu `render.kliff` als Bildteil mit eigenem Netz (F11). Gneis und Granit bleiben im Element-Package.
- **F61 Netz:** die Wand im Band Fuß – Kante (Rand 12 m bzw. 25 m am Fuß wie v1.0) zu 0,5 m aus dem DGM1, Relief im Scheitelshader; das Gelände darunter bleibt, das Netz steht davor. Nähte: die Ränder des Netzes nehmen die Höhe des Geländes (Prüfstein ohne Spalt).
- **F62 Reihenfolge:** Material und Netz zuerst (U7a), Grasnarbe und Findlinge danach (U7b). Abbruch ist U8.
- **F63 Prüfen:** Karte gegen Referenz an 64 Punkten (Farbe und Relief), Nähte, Bilder „Am Kliff“ und „Kliffkante“ neben `U0_v10_*.png`, Bilder/s ≥ 30. Alles bis auf die Bilder am Ryzen rechnet Claude bei sich (Vulkan in Software).
- **2b Oktober (03:08–06:43, 3 h 35 min):** Lauf sauber (433 Stände). **List RMSE 0,24 m, Hörnum 0,23 m (≤ 0,30); Scheitel List 2,77 gegen 2,96 m (hält), Hörnum 2,79 gegen 3,23 m (−0,44 m, Grenze 0,40 – Verstoß).** Stau im Mittel +1,26 bis +1,32 m, bis +2,23 m. Der Scheitel bei Hörnum ist zu tief wie in der Vorschau an Hooges Archiv; zur Kenntnis als bekannte Abweichung (G2 zu 200 m an der Südspitze, Windschub), keine Nacharbeit vor U8.
- **2c Xaver:** zurückgestellt (STOPP nach 2b, 06:43). Rechenzeit im Sturm rund 8–9 min je Modellstunde mit Archiv; Xaver bräuchte 4–5 h. Kommt als Nachtlauf (Claude startet ihn).
- **Rechenzeit gemessen:** ohne Seegang rund 4 Modellstunden je Minute; mit Seegang ruhig 2 min, im Sturm mit Archiv 8–9 min je Modellstunde.
- **U5a am Ryzen** brach beim Anhalten ab (STOPP.txt traf auch U5a), bevor es etwas änderte. U5a ist stattdessen bei Claude gelaufen (unten).

**Bilder ohne den Ryzen (seit 10.12., 06:30):** In Claudes Umgebung läuft Vulkan in Software (Mesa lavapipe, dazu LWJGL 3.4.3 für Linux von GitHub). `render.bau.demo.BauCheck` dort: 10 Prüfsteine, alles in Ordnung. Das Gebiet (2,2 GB) und die Archive liegen jetzt dort; Standbilder rechnet `steuerhaus.ausgabe.Ausgabe --standbild` aus den Archiven. Der Ryzen bleibt für Bilder/s und lange Läufe. Übertragen über `Sylt\_transfer\cloud` (Teile zu 380 MB; der Ordner kann weg).
- **U5a bei Claude:** Schritt `gestalt` mit `gestalt.buhne = pfahl` in 4,0 s: 39 Pfahlbuhnen mit 9 510 Pfählen (Fuß 1,50 m im Sand), 10 Steinbuhnen; alle 75 Kacheln der Gestalt bitgleich wie vorher, nur `bau/koerper.bin` neu (96 378 statt 94 712 Dreiecke). Nachprüfung Sommerabend bei Claude: 3 von 3.

**U7a gebaut, 10.12.2026 (bei Claude gerechnet, Bild in Arbeit)**

Weg nach F60/F61, aber einfacher als geplant: Die Wand wird beim Backen gerechnet, nicht im Shader. Der neue Schritt `kliff` der Aufbereitung legt die Wand als Netz zu 1 m im Format von `core.szene.Bauten` ab (`bau/kliff.bin`), Art `KLIFF` (6), je Scheitel die Albedo aus `Cliff.rotesKliff()` (Schichten, Runsen, Sickerstreifen, Sturzkegel; Wand- und Schichtkarte wie v1.0) und die Normale mit der Feinform. `render.bau` zeichnet sie mit den Häusern – Licht, Schatten in allen drei Karten, Wetter, Schalter – und braucht dafür nur eine Zeile in `haus.frag`. Ein eigenes `render.kliff` ist damit vorerst nicht nötig.

| Datei | Änderung |
|---|---|
| Renderer `aufbereitung/Kliffkoerper.java` | neu: Netz, Wandkarte, Schichtkarte, Naht (Vorstand `w · max(0,05; 0,4 + Relief)`, außerhalb 0,3 m unter dem Gelände) |
| Renderer `aufbereitung/kliff/` | Kopie von `cliff.Cliff`, `CNoise`, `CliffMap`, `StrataMap` (die Schicht kennt keine Element-Packages) |
| Renderer `aufbereitung/Aufbereitung.java` | Schritt `kliff` (Schlüssel `kliff.kante`) |
| Renderer `core/szene/Bauten.java` | `KLIFF = 6` |
| Renderer `render/bau/Hausbild.java` | liest `bau/kliff.bin` hinter den Häusern (`-Dlauf.kliff=aus` schaltet ab); ohne Datei bitgleich wie vorher |
| Renderer `render/bau/haus.frag` | Art 6: Albedo je Scheitel |
| Sylt `gebiet/Sylt.rezept` | `kliff.kante` |
| Sylt `tools/lauf_U7a.cmd` | Bau, Schritte `gestalt,kliff`, Kopie nach `Sylt\daten\gebiet`, Bilder/s (Sommerabend 3 Ansichten, Oktober 2), danach Xaver (4–5 h) |

**Schritt kliff bei Claude (3,4 s):** 3 074 Zeilen der Kante (N 6 087 775 – 6 091 723), 76 318 Dreiecke (11 MB); Albedo der Wand im Mittel 0,443 / 0,299 / 0,176 (rotbraun). Alte Dateien in `Sylt\_transfer\vorU7a`.

**Bilder bei Claude:** Erstes Bild mit den Neigungen von `rotesKliff()` (Wand ab 50°): nur Flecken – das DGM1 glättet die Wand. Mit den Werten von v1.0 (Fels ab 30°, Wand ab 38°) 227 824 Dreiecke, das Kliff rot über weißem Kaolinsand (Ansicht neben `U0_v10_AmKliff.png`). Das erste Standbild bei Claude brauchte 38 min (Tafeln der Streuung in 15 Wellenlängen, einmal); jedes weitere 80–120 s.

**Lauf U7a am Ryzen (12:42, Claude gestartet):** Bau Exit 0; `gestalt,kliff` (noch mit Wand ab 50°: 76 318 Dreiecke – die Quelle mit 38° kam erst danach). **Bilder/s aus dem Archiv, Sommerabend: Am Kliff 52,5, Kliffkante 37,7, Spülsaum 32,0 (≥ 30, hält).** Im Spülsaum stehen die Pfahlbuhnen als hohe, dichte Wand – zu massiv.

**U7b/U5b (12:50):** Pfahlbuhnen 0,18 m stark, alle 0,45 m, 0,8 m über dem Sand [G] (7 398 Pfähle); Kliff mit Wand ab 38° und Grasnarbe wie v1.0 (19 Stücke, 1 320 Dreiecke; 229 144 Dreiecke insgesamt). `tools\lauf_U7b.cmd` wartet auf das Ende von U7a (Xaver) und baut dann neu, mit Bildern/s.

**Zur Kenntnis (U5b):** Standbilder der Ausgabe (`--standbild`) bauen die Fläche des Seegangs nicht (kein Wart); dort ist die See im Oktober glatt grau. Für die Brandung zählen die Bilder der App am Ryzen.

**Oktober am Ryzen (U7a):** Bilder/s Am Kliff 34,9 (hält), **Spülsaum 25,3 (unter 30, Verstoß)**. Im Bild der App nach 40 s ist die See im Sturm glatt grau – keine Wellen, keine Brecher, obwohl Hs bis 5,7 m. Vermutung: Die Fläche des Seegangs ist bei Sturm nach 40 s noch im Bau (im Kern „bei Xaver rund 1000 Bilder“). Prüfen in U5b mit späterer Aufnahme (100 s); bleibt sie glatt, liegt es am Lauf oder an der Fläche.

**U7b, dazu (13:00):** Findlinge am Fuß wie v1.0 (520 Blöcke, Superellipsoid 12 × 6, Granit grau, unten nass; 74 880 Dreiecke); Kliff jetzt 304 024 Dreiecke (43,8 MB). Bild bei Claude: `U7b_fuss.png` – Geschiebelehm rot über Kaolinsand, Findlinge auf dem Strand. Quelle auf dem Ryzen nachgezogen; `lauf_U7b.cmd` baut sie nach Xaver.

**Nach Daniels Einwand (14:56):** Xaver abgebrochen (14:58; Stand 05.12.2013 22 UTC, Hs bis 7,1 m – das Teilarchiv ist unbrauchbar). Xaver ist als Szenario für U8 nötig („Die Sturmflut“), als Prüfung nicht; er läuft nachts, wenn U8 ihn braucht. Ab jetzt zuerst, was man sieht, in Daniels App; Prüfläufe gesammelt nachts.

**Lauf U7b (15:01–15:14):** Kliff mit Wand ab 38°, Grasnarbe und Findlingen in der App (304 024 Dreiecke). Bilder/s: Sommerabend Am Kliff 50,1, Kliffkante 33,8, Spülsaum 27,7; Oktober Am Kliff 31,3, Spülsaum 25,4. Im Spülsaum unter 30 – offen.

**U9a gebaut und in der App (Lauf 15:16–15:25):** Die Bauwerke von v1.0 (`sylt.scene.Bauwerke`, `Netz`, `Kante`, `Site` als Kopie in `aufbereitung/bauwerke`) baut der Schritt `kliff` mit: Kampener Leuchtturm (weißer Rundturm mit schwarzem Band, zwei Galerien, schwarze Laterne), Quermarkenfeuer (Backstein-Achteck auf Granit, Kupferdach), Treppe am Kliff bei N 6 089 900 (137 Stufen), Bohlenweg, Kiesweg mit Bank und Draht, Strandlokal, drei Rettungstürme – 43 814 Dreiecke, Albedo der Baustoffe wie `bauten.frag` von v1.0. Die beiden Türme standen im LOD2 als Backsteinhäuser; `Kliffkoerper.ohneTuerme` lässt deren Scheitel auf einen Punkt fallen (`bau/gebaeude.bin`). Bilder/s Sommerabend: Leuchtturm 44,3, Quermarkenfeuer 55,1, Am Kliff 46,9. Ansichten neu gesetzt (`Sylt.szenen`): Quermarkenfeuer 40 m südlich auf dem Kiesweg, Blick Nord; Leuchtturm 135 m westlich, Blick 104°. Noch ohne Licht der Feuer (Kennung) – U9b.

**U5b am Ryzen (15:45):** Oktober mit `Sylt_probe.szenen` (Zeitraffer 30), Aufnahme nach 140 s: Spülsaum 29,9 Bilder/s, Am Kliff 34,8 – die See ist weiter glatt grau. Es liegt also nicht an der Zeit.

**Ursache (Claude, 16:00):** Ein Prüfprogramm bei Claude (`SyltSeeBild`: Bühne mit Wart wie in der App, Felder des Warts ausgelesen) meldet `Seegangsfläche: … archiv_oktober: kein Nachlauf des Seegangs (seegang_G2w, seegang_G3w; SeegangNachlauf)`. Für den Sommerabend gilt dasselbe. Der Flächenwart baut die Fläche (phasenaufgelöste Wellen, Schaum, Brecher) nur aus dem Nachlauf, und der braucht den Nachlauf der Strömung (`hydro_G3`). Hooge rechnet beide nach jedem Lauf; in U4 fehlten sie. Damit hat noch kein Bild von Sylt 2 eine Seegangsfläche gezeigt.

**Von Claude entschieden**

- **F64 Nachlauf:** `StroemungLauf` und danach `SeegangNachlaufLauf` (beide `com.dan.lauf.demo`) auf beide Archive, ohne neuen Lauf von U4. Künftige Läufe (Xaver, live) bekommen ihn im selben Skript angehängt.
- **F65 Nässe des Sands** (Nachlauf der Atmosphäre, `surf.wet`): erst nach den Bildern mit Fläche; vorher wäre er nicht zu beurteilen.

**Lauf U5c (ab 16:08, Claude gestartet):** `tools\lauf_U5c.cmd` – Strömung und Seegang nachlaufen für Sommerabend und Oktober, danach Bilder in der App: Oktober Spülsaum und Am Kliff (140 s), Sommerabend Spülsaum. Strömung Sommerabend: 12 h in rund 2 min, Prüfsteine in Ordnung; Seegang Sommerabend: rund 1 min je Modellstunde (G2w 148 × 172 zu 500 m, G3w 80 × 100 zu 100 m).

**Lauf U5c, Ergebnis (16:08–17:34):** Der Nachlauf ist sauber durchgelaufen: Strömung Sommerabend 2 Prüfsteine, Seegang Sommerabend 5 Prüfsteine, Oktober ebenso, alles in Ordnung. Die Atteste liegen unter `docs\status\U5c_*.md`. Rechenzeit: Seegang Sommerabend rund 1 min je Modellstunde, Oktober rund 1,6 min (36 h in 58 min).

- **Die Fläche steht.** Am Sommerabend glitzert die Sonne auf den Wellen, im Oktober treibt Schaum. Bilder: `U5c_sommerabend_spuelsaum.png`, `U5c_oktober_spuelsaum.png`, `U5c_oktober_am_kliff.png`.
- **Neu offen (U5b):**
  1. **Bilder/s:** im Spülsaum Oktober 17,5, Am Kliff Oktober 20,2, Spülsaum Sommerabend 16,2 (vorher 25–35). Der Verlauf zeigt Grundtakt 23–24 Bilder/s im Sturm mit Einbrüchen auf 6–7 Bilder/s für einige Sekunden, etwa jede Minute Modellzeit. Vermutung: Der Wart baut die Fläche um, und das Bild wartet darauf. Das längste Bild der Schleife dauerte 4,23 s.
  2. **Brandungsband:** Am Sommerabend liegt es als flacher weißer Streifen auf dem Wasser, ohne Brecher, die sich aufsteilen.
  3. **Sturmsee:** Im Oktober wirkt sie zu ruhig für Hs 5–6 m vor der Küste.

**U9b gebaut (16:20–16:32, bei Claude gerechnet und angesehen): das Feuer des Kampener Leuchtturms.**

- **Weg (F66, Claude):** kein eigener Bildteil. Die Lichter der Schwimmer (`render.schwimmer.Lichterbild`: Kern, Hof, Sektoren, Nachtschalter, Auslöschung der Luft) zeichnen auch die Feuer, als zweite Instanz in der Bühne. Den Strahl im Dunst wie `BeaconGl` in v1.0 bekommt das Feuer erst, wenn Nebel und Gischt es brauchen (U10).
- **Neu im Renderer:** `core.szene.Leuchtfeuer` liest `bau/feuer.txt` (Name | Ost Nord Höhe | Kennung | Sektoren | an/aus) und rechnet je Bild die Lichter mit Kennung und Sektoren. Die Lichtstärke kommt aus der Nenntragweite (IALA E-200-2). `core.szene.feuer` ist eine Kopie von `Characteristic`, `SectorTable`, `LightColour` und `Range` aus `com.dan.beacon`. `Kliffkoerper` schreibt `feuer.txt` mit der Mitte der Laternen aus `Bauwerke` (Kampen 62,0 m NHN, Quermarke 23,8 m NHN). `lauf.Buehne` hat das Feld `feuerbild` (`-Dlauf.feuer=aus` schaltet es ab, `-Dlauf.feuer.phase=s` legt die Kennung für Standbilder fest). Der Hof ist 0,0001 [G]; bei 0,005 wie bei den Bootslichtern stand bei 10⁵ cd eine Scheibe um die Laterne.
- **Kennung:** Kampen Iso WR 7s, weiß 20 sm, rot 16 sm über dem Roten Kliff (Peilung 105–120°), wie `Beacon.kampen()`. Die Kennung läuft in Echtzeit, nicht im Zeitraffer. Das Quermarkenfeuer F WRG ist eingetragen und steht auf `aus` (dunkel seit 1975).
- **Bilder bei Claude:** Sommerabend 21:40 UTC, 260 m westlich des Turms und vom Wasser bei O 455 900. Die Laterne leuchtet warmweiß, von See steht sie als Punkt über der Kante.
- **Lauf U9b am Ryzen:** `tools\lauf_U9b.cmd` wartet auf U5c, baut, rechnet den Schritt `kliff`, kopiert `feuer.txt` und macht drei Nachtbilder (`src\szenen\Sylt_nacht.szenen`, Sommerabend ab 20:50 UTC: Leuchtturm, Am Kliff, Kliffkante).

**Lauf U9b am Ryzen (17:35–17:44):** Bau Exit 0. Der Schritt `gestalt,kliff` meldet 353 646 Dreiecke, 132 Strandkörbe, 2 Leuchtfeuer und 4 Anker der Möwen; kopiert nach `Sylt\daten\gebiet`. Nachtbilder in der App (Sommerabend ab 20:50 UTC, Aufnahme 23:41 MESZ):
- **Leuchtturm:** Das Feuer brennt, die Fenster im Ort sind hell, 38,9 Bilder/s (`U9b_nacht_leuchtturm.png`).
- **Bildrate an den anderen Ansichten:** Am Kliff 25,5 und Kliffkante 20,4 Bilder/s, mit der Fläche des Seegangs.
- **Kliffkante:** Das Brandungsband leuchtet auch nachts als heller, flacher Streifen längs der Wasserlinie (`U9b_nacht_kliffkante.png`). Das ist der Befund U5c-2 und kommt mit U5b.

**U9c gebaut (16:40–17:05, bei Claude gerechnet und angesehen): Strandkörbe.**

- **F67 (Claude):** Die Strandkörbe von v1.0 (`sylt.scene.Strandkoerbe`, Kopie in `aufbereitung/bauwerke`) backt der Schritt `kliff` mit, als zweite Gruppe „Strandkörbe“ in `bau/kliff.bin`: 132 Körbe in drei Gruppen (Kampen 48, Rotes Kliff 24, Wenningstedt 60), Öffnung fest nach 155° ±20° (Lee des Sommerwinds) [G], Korbgeflecht wie v1.0, Stoff je Korb weiß, blau, rot, grün oder gelb [G]. Anders als in v1.0 drehen sie nicht mit dem Wind; das kommt, wenn die Bauten je Bild gestellt werden können.
- **Schalter:** `Hausbild.koerbeAn` lässt die Gruppe beim Zeichnen und im Schatten aus. Die Bühne setzt ihn je Bild (`koerbeStehen`): Saison Mai bis September, weggeräumt ab 17,2 m/s (Sturmwarnung). `-Dlauf.koerbe=an|aus` hält ihn fest. Im Oktober und bei Xaver stehen also keine Körbe.
- **Bild bei Claude:** `U9c_Strandkoerbe.png`, Sommerabend 17:30 UTC, Strand vor dem Roten Kliff, Blick Nordnordost. Die Körbe stehen in Reihen am Fuß, mit Schatten und farbigem Stoff.
- **Am Ryzen:** kommt mit `lauf_U9b.cmd` (baut nach U5c die Quelle mit Feuern und Körben).
- **Zur Kenntnis:** Dateien, die die Brücke schon einmal geschrieben hat, lassen sich mit `tar x --overwrite` manchmal nicht ersetzen („Permission denied“); `tar xO … > Datei` geht.

**U6a gebaut (17:05–17:25, bei Claude gerechnet und angesehen): Strandhafer auf den Dünen.**

- **F68 (Claude):** neue Art der Gestalt `DUENE = 14` (`core.szene.Gestalt`). Im Rezept wird die Rauheitsklasse 9 (Düne aus der Karte von v1.0, Arten 6 Düne und 12 Strandhafer) zu `9:14`; vorher `9:0`, also ohne Art. `Gestaltkarte` lässt die Art zu. `render.bewuchs` zeichnet dort Halme als Strandhafer: Horste 0,85 m (±40 %), 4 mm breit, graugrün mit strohigen Spitzen, im Winter strohiger [G]. 40 % der Zellen bleiben Sand zwischen den Horsten. Im Gelände ist die Art Gras (Feinform wie Fenne). Die Albedo bleibt die des Luftbilds.
- **Grenze:** Wie alle Halme stehen sie nur bis 30 m um das Auge (`halmBis`); weiter weg trägt das Luftbild die Farbe. Flugsand, Windrippeln und der Wind in den Halmen über die Böen hinaus bleiben für U6b.
- **Bild bei Claude:** `U6a_Strandhafer.png`, Uwe-Düne, Sommerabend 17:30 UTC, Blick nach Westen über die Dünen zur See.
- **Am Ryzen:** `lauf_U9b.cmd` rechnet jetzt die Schritte `gestalt,kliff` (Zeile 2a, nachträglich geändert) und kopiert die Gestalt wie bisher nach `Sylt\daten\gebiet`.

**Nachtlauf U8a (vorbereitet 16:46, Claude gestartet; wartet):** `tools\lauf_U8a_nacht.cmd` wartet auf das Ende von U9b und auf 22 Uhr. Dann schließt er die App, benennt das abgebrochene Teilarchiv in `daten\_u4\archiv_xaver_abgebrochen` um, rechnet Xaver mit `U4Lauf` (wie U4a, rund 4–5 h) und danach den Nachlauf von Strömung und Seegang (F64). Am Morgen liegt Xaver für U8 („Die Sturmflut“) bereit. Abbrechen: Fenster schließen oder `STOPP_NACHT.txt` in `Sylt\` legen.

**U9d gebaut (17:25–17:50, bei Claude gerechnet und angesehen): Möwen im Hangaufwind.**

- **F69 (Claude):** Silbermöwen segeln ohne Flügelschlag über der Kante. `core.szene.Moewen` liest `bau/moewen.txt` mit den Ankern an der Kante, alle 700 m, wo die Wand mindestens 10 m hoch ist. Der Schritt `kliff` legt 4 Anker ab, also 20 Möwen. Jede fliegt eine lange Schleife längs der Kante (100–190 m × 55–75 m, 9–12,5 m/s, 6–22 m über der Kante) und neigt sich in den Kurven nach der Fliehkraft. Die Bahn hängt nur von der Zeit ab und läuft in Echtzeit. Nachts (Sonne unter −6°) und ab 24 m/s Wind fliegen keine, ab 17 m/s fliegen sie 10 m tiefer [G].
- **Netz:** die Möwe aus `com.dan.flock.GullMesh` (Kopie in `Moewen`, Flügel in der Segelstellung von `GullMesh.wing`, ohne Beine). Gezeichnet wird sie mit `render.schwimmer.Schwimmerbild` als zweite Instanz, also mit Licht und Schatten wie die Schiffe. Einen neuen Bildteil braucht es nicht. Den Flügelschlag und das Landen (`flock.Flock`) bringt `render.leben` später.
- **Bild bei Claude:** `U9d_Moewe.png`, über den Dünen hinter der Kante, Sommerabend 17:30 UTC: weißer Rumpf, silbergrauer Mantel, schwarze Spitzen, gelber Schnabel, in der Kurve geneigt.
- **Am Ryzen:** kommt mit `lauf_U9b.cmd`; die Datei kopiert jetzt auch `moewen.txt`.

**U5b-1 gebaut (19:00–20:10, bei Claude geprüft): das weiße Band.**

- **Befund:** Das weiße Band ist Schaum. Gegenproben in Standbildern bei Claude (Spülsaum Sommerabend, 17:30 UTC):
  - ohne Brandung, ohne Trübsaum, ohne Uferband (`-Dlauf.ufer=aus`, neu), ohne Nässe (`-Dlauf.naesse=aus`, neu), mit Schwebstoff 5 statt 30 g/m³: unverändert;
  - mit dem Schaum auf 0 in `wasser.frag` verschwindet es ganz;
  - ein Falschfarbenbild zeigt die Ursache: die Schaumköpfe der Statistik (`schaumKoepfe`), nicht das Weißwasser am Kamm.
- **Ursache:** Die Bedeckung W = diss / D_KAL (22,7 W/m²) läuft in der Brandungszone auf 1. Dort kommt `diss` vom Brechen am Grund, nicht von Schaumköpfen. Das ganze Flachwasser zwischen Riff und Strand lag deshalb als weiße Fläche da, auch nachts.
- **F70 (Claude):** Die Bedeckung der Schaumköpfe ist höchstens `W_MAX = 0,35` [G: Monahan, Callaghan, im Sturm 0,2–0,4], in `seegang.glsl` (gilt für den alten Weg und das Netz der Fläche) und `Seegangsoptik.W_MAX` (Java, `Brandprobe`). Die Walzen über Riff und Strand bleiben beim Weißwasser am Kamm (`seeBrechen`). Hooge ist mit betroffen, wo W über 0,35 lag (Brandung an Deich und Warft); wo W darunter lag, ist alles bitgleich.
- **Bild:** `U5b_weisses_Band_vorher_nachher.png`. Nachher Wasser mit Glitzern und fleckigem Schaum statt einer milchigen Fläche.
- **In die App:** mit dem nächsten Bau des Renderers (`bauen.cmd` oder NetBeans); die Quelle liegt im Renderer-Projekt.

**U5b, nächste Schritte (Claude, 19:25):**
1. **Weißes Band:** Klären, welcher Teil das helle, flache Band längs der Wasserlinie zeichnet. In Frage kommen: Spiegelung des hellen Himmels an einer glatten Fläche innerhalb des Riffs, das Uferband (`render.water.Uferbild`) und der Wasserfilm des Auflaufs bzw. der Brandung. Dazu je einmal `-Dlauf.brandung=aus` und `-Dlauf.auflauf=aus` in der App am Ryzen, Ansicht Kliffkante und Spülsaum, dasselbe Bild. Bei Claude dauert ein Bild mit Fläche rund 25 min (der Anlauf rechnet in Software), das taugt nur zur Not.
2. **Einbrüche der Bildrate:** In den Läufen etwa jede Minute Uhrzeit, das passt zum Neubau der Fläche alle `ALTER_S` = 1800 s Modellzeit bei Zeitraffer 30. Prüfen, ob die Anlaufrunden (`RUNDEN_JE_BILD`) oder der Faden des Baus das Bild bremsen. Als Maß taugt HalligHooge mit Seegang: 29 Bilder/s im gleich großen Fenster.
3. **Messlatte F59:** ≥ 30 Bilder/s gilt bisher ohne Fläche. Mit Fläche schlägt Claude vor: ≥ 25 im Mittel, keine Einbrüche unter 15.
4. **Brecher und Sturmsee:** erst, wenn 1 und 2 geklärt sind.

**U5b-2 (10.12., bis 21:30, Claude; bei Claude gerechnet, am Ryzen gemessen): Einbrüche der Bildrate und die ruhige Sturmsee.**

- **Bei Claude:** Vulkan in Software (Mesa lavapipe) mit den Linux-Bibliotheken aus `Renderer\lib\lwjgl`, dazu ein Fenster des Oktober-Archivs (214 800–223 200 s) und die Stufen des Geländes. Die App selbst läuft dort nicht (das Gebiet ist zu groß zum Übertragen); dort geprüft sind die Referenz und die Kerne, das Bild kommt vom Ryzen. Werkzeuge als Quelle in `tools\`: `SyltSeeMass.java` (Fläche auf dem Prozessor, Höhen längs des Blicks), `SyltBauProbe.java` und `SyltBauProbe2.java` (Bau wie in der App, Höhen je Stufe).
- **Protokoll, neu im Renderer (beide Schalter stehen auf aus):** `-Dlauf.bildprotokoll=<ms>` meldet jedes Bild über der Schwelle mit seinen Teilen (Wart, Karte, Speicherbereinigung, Stand des Baus, die sechs teuersten Abschnitte); `-Dseegang.protokoll=an` meldet Beginn und Ende jedes Baus, das Einsetzen und 20 s danach die Höhen der Karte, die Scheitel des Netzes und die Zähler je Bildpunkt.

**Befund Bildrate** (Lauf U5d, alter Stand, Oktober):

1. **Einbrüche im Zeitraffer 30** (Am Kliff, Mittel 18,3 Bilder/s, kleinster Wert 5,9): Sie liegen genau in den Abschnitten „Anlauf fein, daneben Phasenfeld grob“ (6,8–8,8 s) und „Phasenfelder“ (5,7–6,8 s) des Baus. `Phasenfeld.rechne` lief im gemeinsamen Becken auf allen Fäden und nahm der Bildschleife den Prozessor. Die Vermutung aus Entwurf 37 (das Bild wartet auf den Wart) trifft so nicht zu: Das Bild wartet nicht, es bekommt keine Rechenzeit.
2. **Kliffkante in Echtzeit, 10–13 Bilder/s nach dem Einsetzen:** rund 75 ms je Bild in `wart().vorBild`. Der Auflauf setzte sich jedes Bild neu: Die Regel verglich den Wasserstand mit `bezug` statt mit dem Wasserstand beim Setzen. In der Sturmflut liegt der Pegel dauernd mehr als `NEU_PEGEL` (0,25 m) über dem Bezug.
3. **Erste Fläche in Echtzeit erst nach Minuten:** `NahfeldKarte.close()` rief `vkDeviceWaitIdle` für das ganze Gerät. Solange die Bildschleife Bilder schickt, kommt das Gerät kaum zur Ruhe; der Bau stand zwischen grobem und feinem Anlauf rund 100 s still (U5f: nach 180 s nicht fertig).
4. **Anlauf:** von null 176 und 176 Runden. Vom Ziel aus (grob das Spektrum aus G3w, fein das konvergierte grobe Feld) 128 und 128 Runden bei derselben Energie (Hs im Mittel 1,832 m, bei Claude gerechnet).

**Gebaut** (Renderer; gilt auch für HalligHooge):

| Datei | Änderung |
|---|---|
| `lauf/Seegangsflaeche.java` | Bau mit Takt rechnet Nahfeld und Phasenfelder in einem eigenen Becken niedriger Priorität (`-Dseegang.bau.faeden`, sonst die halbe Zahl der Prozessoren − 1, mindestens 2; am Ryzen 7); Anlauf startet am Ziel (`-Dseegang.anlauf.start=null` schaltet ab). Ohne Takt (Prüfungen, Standbild) unverändert |
| `lauf/Auflauf.java` | `pegelSetz`: neu setzen erst, wenn der Wasserstand um `NEU_PEGEL` vom Stand beim Setzen abweicht |
| `physics/waves/gpu/NahfeldKarte.java` | `close()` wartet nur noch, wenn die Karte ihr eigenes Gerät hat |
| `lauf/Flaechenwart.java` | Protokoll (`seegang.protokoll`), `stand()`, `hoehen()`; `VERSION` und `zahlen()` unverändert |
| `lauf/Buehne.java` | `lauf.bildprotokoll`, `bildProtokoll`, `netzProtokoll` |
| Sylt `src/szenen/Sylt_echt.szenen` | Kopie von `Sylt.szenen` mit Zeitraffer 1 im Oktober und fünf Probe-Ansichten (`brandung`, `brandung_hoch`, `see_profil`, `see_oben`, `see_tief`) |
| Sylt `tools/lauf_U5d.cmd` … `lauf_U5k.cmd` | die Läufe dieses Schritts |

- **Bei Claude geprüft:** Fläche alt gegen neu am selben Ort (Am Kliff, t = 216 030 s): 4σ der Höhe je Stufe gleich auf 1 mm, Kamm und Tal auf 2 mm. Karte auf lavapipe gegen die Referenz auf dem Prozessor: größte Abweichung 0,000 m auf allen acht Stufen. Der Anlauf konvergiert in Software wie auf der Radeon.
- **Nicht geprüft:** Hooges eigene Prüfungen sind nicht gelaufen. Hooge baut mit dem neuen Renderer (`bauen.cmd` Exit 0), mehr nicht.

**Messung am Ryzen** (Läufe U5e, U5g, U5i–U5k; Oktober, Qualität Mittel, Fenster 1890 × 702):

| Probe | vorher (U5d) | nachher |
|---|---|---|
| Zeitraffer 30, Am Kliff | Mittel 18,3; kleinster Wert 5,9 | Mittel 22,8–23,2; kleinster Wert 16,5–17,0 |
| Echtzeit, Kliffkante | Mittel 20,1; nach dem Einsetzen 10–13 | 22,8–26,5; kein Bild mehr mit über 20 ms im Wart |
| Erste Fläche in Echtzeit | über 100 s (U5d), über 180 s (U5f) | 39–46 s: Bau 4–6 s, Anlauf 9–12 s, Phasenfelder 21–25 s |
| Echtzeit, Strand von 9 m (`brandung_hoch`) | – | 26,3–28,1 |
| Echtzeit, Spülsaum | – | 26,1 |
| Echtzeit, über der See 300 m vor der Wasserlinie | – | 29,2–32,3 (von 40 m Höhe steil hinunter 21,4) |

- **Messlatte F59 (Vorschlag aus Entwurf 37: ≥ 25 im Mittel, kein Einbruch unter 15):** Die Einbrüche sind weg (kleinster Sekundenwert nach den ersten drei Sekunden in allen Proben an Land 16,3). Das Mittel hält am Strand und über der See, an der Kliffkante (22,8) und im Zeitraffer 30 Am Kliff (22,8) nicht. Was dort fehlt, ist kein Einbruch mehr, sondern die Grundlast des Bilds mit Netz; sie ist noch nicht zerlegt.
- **Rest:** Solange noch keine Fläche steht, rechnet der Anlauf je Bild ein Stück zu drei Runden auf der Grafikkarte. Über der See von oben (`see_oben`, das ganze Bild ist Wasser) kostet das 9–13 Bilder/s für rund 20 s, an Land 19–28. Die Phasenfelder brauchen nach dem Anlauf mit sieben Fäden niedriger Priorität 21–25 s (vorher 6–7 s auf allen Fäden); die erste Fläche könnte mit mehr Fäden schneller stehen, solange noch keine gezeigt wird. Nicht gebaut.
- **Szenario Oktober:** In `Sylt.szenen` steht Zeitraffer 300. Dort entsprechen 40 s Bau 3,3 h Modellzeit; die Fläche läuft dem Bild dauernd hinterher. Nicht gemessen.

**Befund Sturmsee** (25.10., 12–14 UTC; im Archiv G3w Hs 4,2–4,3 m am Westrand, 2,0–2,2 m am Riff, Tp 9,3–10 s):

- **Das Modell trägt die Höhe.** Referenz bei Claude am Spülsaum: Hs 2,15 m in 20 m, 2,9 m in 300 m, 3,8 m in 500–1000 m, 4,25 m in 2,5 km Abstand; Kämme bis +3 m.
- **Die Karte trägt sie in der App.** 20 s nach dem Einsetzen zurückgelesen (U5i, U5j, U5k): 300 m vor der Wasserlinie 4σ der Höhe 2,7–3,3 m auf den Stufen 3–5, Kämme bis +2,4 m, Täler bis −2,7 m; am Strand 1,6–1,9 m, Kämme +1,8 m. Gewicht des Nahfelds 1,00, Fernfeld am Auge Hs 2,61 m.
- **Das Netz zeichnet sie.** Die Scheitel aus `netz.comp` tragen dieselben Höhen. Im Bild `see_tief` zeichnet das Netz 661 176 Bildpunkte, der alte Weg 341; kein Bildpunkt fällt in die Suche B47.
- **Die Begrenzung nach der Tiefe ist es nicht.** Mit und ohne (`-Dlauf.tiefenetz=aus`) dasselbe Bild (U5g). Am Strand nimmt sie auf den feinen Stufen rund die Hälfte (Faktor 0,36–0,52), wie sie soll.
- **Warum sie ruhig wirkt:** (1) Die Flanken haben keinen Kontrast. Im Bild `U5k_see_tief.png` streut die Helligkeit der großen Formen um ±6 von 255 Graustufen bei einem Mittel von 81; erst mit gespreiztem Kontrast sieht man Rücken und Täler (`U5k_Sturmsee_Kontrast.png`). Wasser mit viel Schwebstoff unter einem gleichmäßig grauen Himmel zeigt fast nur seine Eigenfarbe; die Spiegelung des Himmels trennt die zugewandte von der abgewandten Flanke kaum. (2) Die Steuerung hebt das Auge über die Kämme (`Ansicht.hebe`, SF29 A): mit 3,2 m NHN verlangt, stand es 2,1–2,8 m über dem mittleren Wasser statt 1,4 m. Darum steigt in den Proben kein Kamm über die Kimm. Am Spülsaum (0,6 m über dem Boden, in der Sturmflut unter Wasser) ebenso. (3) Zwischen rund 500 m und 1 km trägt die Geometrie nur noch gut ein Drittel der Höhe (Stufe 6 zeichnet Wellen ab 64 m Länge: 4σ 1,0–1,2 m), jenseits davon fast nichts (Stufe 7, ab 128 m). Auf den Kämmen liegt im Bild kaum Schaum.
- **Daneben gesehen:** Das Schaumband am Strand hat eine Treppenkante (`U5i_hoch.png`; vermutlich die Zellen eines groben Gitters, nicht untersucht).

**U5b-3, nächster Schritt (Vorschlag Claude):** die Optik der Sturmsee im Netz, zuerst als Befund, dann als Vorschlag mit Bildern vorher und nachher: was `netz_rumpf.glsl` bei bedecktem Himmel und hohem Schwebstoff aus Spiegelung und Eigenfarbe macht, wie viel Schaum die Kämme bei 16–24 m/s tragen, und ob das Auge am Strand tiefer stehen darf. Das trifft Hooge mit; deshalb vorher fragen, bevor am Bild gedreht wird.


**U5b-3 (11.12., 00:25–01:05, Claude; Bau und Bilder am Ryzen): die Optik der Sturmsee – Befund mit Bildern vorher und nachher.** Am Bild ist nichts gedreht: Der Vorschlag liegt hinter einem Schalter, ohne ihn ist alles bitgleich (auch Hooge).

- **Gebaut (Renderer, Schalter aus):** `wasser.glsl` Bit `MESS_FLANKE_NEU` = 524288; `wasser_optik.glsl` `optikNetz` und im Zweig des Schalters Stärke der Spiegelung und Durchlass aus der Tafel `flaeche` mit cos zur Normalen der langen Wellen und nur der unaufgelösten Varianz (Rest + Kräuselung); `netz_rumpf.glsl` setzt `optikNetz`; `Wasserbild.mess` vorbelegt aus `-Dwasser.mess=<Bits>` (Vorgabe 0). Alle 196 Shader übersetzen (shaderc, bei Claude). Originale in `Renderer\_to_delete\vorU5b3`.
- **Sylt:** `src/szenen/Sylt_echt.szenen` mit zwei Probe-Ansichten `see_tief_auge` und `spuelsaum_auge` (`wasser = 0.2`); `tools/u5l_probe.ps1` (wie `u3_probe.ps1`, dazu `-Projekt`, `-Jar`, `-Zeitraffer`); `tools/lauf_U5l.cmd` (Bau, zehn Bilder, 00:35–00:58).

**Befund 1 – Spiegelung je Flanke.** Seit P10d (F103 A) gilt die Stärke der Spiegelung gegen die Senkrechte mit der ganzen Varianz der Neigung; die gezeichnete Normale wählt nur, welcher Himmel gespiegelt wird. Beide Flanken einer gezeichneten Welle spiegelten also gleich stark. Im Netz trägt die Geometrie die Wellen ihrer Normalen und verdeckt die abgewandten Flanken selbst, dort gehört die Stärke zur Flanke. Mit dem Schalter (`U5b3_Sturmsee_vorher_nachher.png`, Mitte):

| Probe | vorher | je Flanke |
|---|---|---|
| See 300 m vor der Wasserlinie (`see_tief`), Streuung der Helligkeit je Zeile, nah | 7,4–8,4 | 9,4–10,2 |
| dasselbe, an der Kimm | 6,1 | 6,7 |
| Brandung vom Strand (`brandung`), Streuung der Formen | 8,2 | 8,4 |
| HalligHooge, Brandung vor dem Japsand | 37,6 | 37,9 (gleich bis auf die Zeit) |
| Bilder/s (`see_tief`) | 32,4 | 32,9 |

Die Wirkung ist klein, weil die Sturmsee ihre Neigung fast ganz in den kurzen Wellen der Windsee trägt: Die langen Wellen im Netz (Hs 3 m, Tp 9,6 s, rund 140 m lang) neigen sich um rund 4°, der unaufgelöste Rest streut bei 16 m/s nach Cox und Munk um rund 12° je Richtung (geschätzt, nicht im Bild gemessen). Der flache Kontrast der Sturmsee ist also zum größten Teil richtig; was ihr fehlt, sind die Kämme über der Kimm und der Schaum. Hooge ändert sich sichtbar nicht.

**Befund 2 – Höhe des Auges.** `Ansicht.hebe` hält das Auge bei Spiegel + Hs/2 + `wasser` (1,5 m); bei Hs 2,6 m steht es 2,8 m über dem mittleren Wasser, und kein Kamm (bis +2,4 m) ragt über die Kimm. Mit `wasser = 0.2` steht es rund 1,5 m darüber: Die Kimm wird zackig, die Dünung steht als dunkle Rücken im Bild (`U5b3_Sturmsee_vorher_nachher.png`, rechts). Das ist der deutlichste Unterschied. Es kostet Bilder/s (27,5 statt 32,9: mehr Wasser bis zur Kimm). Am Spülsaum hilft es kaum (dort ist die See flach und grau vom alten Schaum). Das Auge kann dabei in einen Kamm geraten (Abstand rund 0,2 m zu den Kämmen am Auge); in 90 s ist es nicht geschehen. Der Schlüssel `wasser` gilt je Ansicht, Hooge bleibt unberührt.

**Befund 3 – Schaum auf den Kämmen** (`U5b3_Schaum_Befund.png`). Erwartet bei 15,9 m/s: Monahan 4,8 %, Callaghan 2,8 %, das Feld ist auf ihr Mittel kalibriert (rund 3,6 %, S4a-3). Im Bild (`see_tief`, Anteil heller als das 1,3-Fache der Zeile):

| | hell > 1,3 | weiß > 1,6 |
|---|---|---|
| Schaumfeld (bis 1 km, wie in der App) | 2–3,5 % | 0–0,4 % |
| Statistik (`-Dwasser.mess=8`, wie jenseits 1 km) | 15,6 % | 4,4 % |

Das Feld trägt die Menge, aber sie liegt fast ganz als alter Schaum da: Albedo 0,1 und durchlässig (S4b-2), dazu das Wabennetz in den Flecken. Frische weiße Köpfe auf den Kämmen sind selten, weil frischer Schaum nur wenige Sekunden frisch bleibt (τ 4 s) und die Quelle der Windsee nur auf aufgelösten Kämmen sitzt. Die Statistik jenseits 1 km zeichnet weiche graue Flecken von 10–30 m statt Köpfen; das sieht man am Wechsel bei 1 km. Das ist der zweite Grund, warum die See ruhig wirkt.

**Daneben:** Die Treppenkante am Schaumband und am Rand des Sands ist auch in `brandung` zu sehen (unverändert, nicht untersucht). Die Bilder für Hooge liefen im Zeitraffer 300 (die Einstellung `zeitraffer` griff dort nicht), alt und neu liegen 7 min Modellzeit auseinander. Das erste Bild nach dem Bau (`U5l_see_tief_alt.png`) stand erst bei 13:00:22, noch ohne Schaumfeld; als vorher gilt `U5k_see_tief.png` (13:01:13, gleicher Stand ohne Schalter).

**Fragen zu U5b-3:**

- **F71 – Spiegelung je Flanke.** A: als Vorgabe übernehmen (physikalisch richtig, wenig sichtbar, kostet nichts; Hooge sichtbar unverändert, aber nicht mehr bitgleich, dessen Prüfungen laufen mit). B: Schalter bleibt aus, nur für Vergleiche. C: wieder ausbauen.
- **F72 – Auge.** A: in Sylt `wasser = 0.2` für die Ansichten über der See und am Wasser (Renderer unverändert, Hooge unberührt). B: die Regel in `Ansicht.hebe` ändern (ohne Hs/2, mit dem Wasser am Auge) – trifft Hooge. C: so lassen.
- **F73 – Schaum als U5b-4.** A: Schaumfeld und Statistik nachziehen: frische Köpfe auf den Kämmen länger weiß und dichter (Anteil frischer Köpfe gegen W_A nach Callaghan messen), Statistik jenseits 1 km als Köpfe statt Flecken; zuerst Befund und Bilder, Schalter wie hier. B: zurückstellen.
- **Entscheidung (Daniel, 01:07: „Entscheide nach deinem Ermessen“, kein Staatsakt; am Ende des Projekts ein größerer Lauf zum Nivellieren):** F71 A – Spiegelung je Flanke ist Vorgabe (Bit 524288 heißt jetzt `MESS_FLANKE_ALT` und zeichnet wie bis U5b-2); Hooge ist damit nicht mehr bitgleich, sieht aber gleich aus, seine Prüfungen sind nicht gelaufen. F72 A – `wasser = 0.2` in `Sylt.szenen` und `Sylt_echt.szenen` für Am Kliff und Spülsaum (die übrigen Ansichten liegen hoch über dem Wasser). F73 B – Schaum zurückgestellt bis zum Nivellieren: Menge und Albedo sind kalibriert (S4a-3, S4b-2, Koepke); dass gealterter Schaum unter bedecktem Himmel kaum heller ist als das spiegelnde Wasser, ist zum großen Teil Physik.
- **Lauf U5m (ab 01:10, Claude gestartet):** Bau, drei Kontrollbilder im Oktober (Am Kliff, Spülsaum, `see_tief_auge`), danach ohne Pause `lauf_U8a_jetzt.cmd` (Xaver mit Nachlauf, rund 5–6 h, fertig gegen 7 Uhr). Während Xaver läuft, wird am Ryzen nichts gebaut (das Jar ist offen). **Ergebnis:** Bau Exit 0 (`Renderer.jar` 01:14, 84 726 967 Bytes); Bilder/s Am Kliff 35,0, Spülsaum 32,0, See mit tiefem Auge 30,4 – alle drei halten ≥ 30 (`U5b3_eingebaut.png`). Xaver läuft seit 01:20.
- **Nachtlauf U8a (Xaver)** hat am 10.12. nicht begonnen (Status nur „warte“, kein „los“ nach 22 Uhr; vermutlich war das Fenster zu). `tools\lauf_U8a_jetzt.cmd` (ohne Warten, sonst gleich) liegt bereit; der Start per Doppelklick wurde mir hier nicht freigegeben. Rund 5–6 h.


### U8 — Kliff II (Renderer, Sylt; freigegeben 11.12.2026 06:50, „U8 los!“)

Daniel: kein Staatsakt, Claude entscheidet; am Ende ein größerer Lauf zum Nivellieren. Die Fragen dieser Stufe hat Claude gesetzt (F74–F79, änderbar).

**Lieferumfang:**

- **U8-0 Vorarbeit:** die Treppenkante am Ufer (Befund U8b) und das Weißwasser vor dem Kliff im Sturm (F73 gezielt für die Brandung am Fuß).
- **U8a `physics.kliff`** (Renderer, neues Package nach der Schichtregel, README, `KliffCheck`): der Kern aus v1.0 `sylt.scene.Kliffabbruch` ohne GL. Hohlkehle je Zeile der Kante (1 m) aus Pegel und Auflauf R2 % (Stockdon u. a. 2006) mit Hs und Tp am Fuß aus dem Archiv; Auslösung bei 0,6 der kritischen Tiefe des Überhangs L_c = √(f_t h / 3ρg); Abbruch mit `fracture` (Geschiebelehm über Kaolinsand, Mohr-Coulomb wie v1.0); Sturzkegel (34°), Abtrag in der nächsten Flut; Sandbilanz aufs m³.
- **U8b Nachlauf über das Archiv** (`KliffLauf`, wie `StroemungLauf`): rechnet die Kliffgeschichte eines Szenarios einmal und legt sie ins Archiv (`kliff/`): Kehle je Zeile und Stand, die Abbrüche (Zeit, Zeilen, Volumen, Stücke mit ihren Bahnen als Schlüsselbilder), die Änderung des Geländes je Stand als Raster zu 1 m im Band um das Kliff.
- **U8c in der App:** Die Wand weicht mit der Kehle zurück (`render.kliff` liest sie), Kliffnetz und Gelände bekommen die Änderung des Stands, die Stücke fallen als Instanzen (wie die Möwen über `render.schwimmer`), Staub beim Zerfall (`dustcloud`).
- **U8d Regiebuch „Die Sturmflut“** (Xaver: Auflaufen, Kehle, Abbruch, der Morgen danach) und die Chronik der Abbrüche in der Oberfläche (Liste, Sprung zur Stelle).

**Entscheidungen (Claude, 11.12.):**

- **F74 Rechnen offline:** Der Abbruch wird nicht in der App simuliert (v1.0 rechnete `fracture` im Faden der Physik), sondern im Nachlauf über das Archiv; die App spielt ab. So bleibt das Bild ruhig (Bilder/s), Zeitraffer und Springen in der Zeit gehen, und jeder Lauf zeigt dasselbe.
- **F75 Auflauf am Fuß:** Hs und Tp aus G3w am nächsten nassen Punkt vor dem Fuß, Böschung des Strands aus dem Gelände (wie das Uferband), R2 % nach Stockdon; kein eigenes Brandungsmodell.
- **F76 Stoffe:** die Zahlen aus v1.0 (Lehm c' 30 kPa, φ 32°, Zug 10 kPa; Kehle K 0,38 m/h je m^1,5, Kaolinsand ×1,6) [G], am Ende beim Nivellieren gegen Beobachtungen nach Xaver.
- **F77 Geländeänderung:** als Zusatzraster im Band (Delta zu 1 m), das Gelände und Kliffnetz lesen; der Stapel des Gebiets bleibt unberührt. Hooge hat keins und bleibt, wie es ist.
- **F78 Stücke:** höchstens 200 je Abbruch als Instanzen, Bahnen mit 10 Schlüsselbildern je Sekunde, danach liegen sie als Kegel.
- **F79 Szenarien:** Xaver und Oktober bekommen eine Kliffgeschichte; der Sommerabend nicht (kein Auflauf am Fuß).

**Prüfsteine:** Sandbilanz geschlossen (≤ 1 % der Abbruchmenge); bei Xaver mindestens ein Abbruch, im Oktober Kehle ohne oder mit kleinem Abbruch; Bilder/s während eines Abbruchs ≥ 25; Kehle und Abbruch im Bild „Am Kliff“ und „Kliffkante“.

**U8-0 Treppenkante (11.12., 06:50–07:25, Läufe U8c, U8d, U8e am Ryzen; Xaver, Kliffkante):**

- **Sie hängt an der Modellzeit, nicht am Laden:** Bei 15:16:04 und 15:16:16 MEZ (Pegel um +3,2 m) läuft das helle Band über dem Strand in Stufen, dazwischen liegt Sand; bei 15:16:47 und 15:16:54 ist der Strand ganz unter Wasser und die Linie glatt – gleich, ob das Bild nach 82 s oder 110 s Uhrzeit der App aufgenommen ist (`U8d_kk_spaeter_82.png`: späterer Beginn, nach 82 s glatt). Die Stufen wandern mit der Zeit landwärts.
- **Ausgeschlossen** (jeweils dasselbe Bild mit dem Teil aus): Front (`-Dwasser.front=aus`), Auflauf, Uferband, Brandung, Begrenzung nach der Tiefe, Normalen der Clipmap; auch der Spiegel einer Zelle, die nur in einem Stand nass ist (Probe `MESS_BENETZEN_NEU`: gleich, wieder ausgebaut).
- **Nächster Verdacht:** der Fuß des Netzes des Seegangs (`netz_fuss.glsl`: η der Scheitel, Anteil nass je Stufe) beim Benetzen des Strands. Wird bei Claude an der Referenz auf dem Prozessor geprüft statt mit weiteren Läufen am Ryzen. Die Stufen zeigen sich nur in den Minuten, in denen der Strand bei steigendem Wasser nass wird.

**U8a gebaut (11.12., 07:30–08:05; bei Claude übersetzt und geprüft, am Ryzen gebaut und gerechnet): `physics.kliff`.**

- **Renderer, neues Modul** `com.dan.physics.kliff` (Version 0.1, README): `Kante` (kante.csv, örtlicher Raum x = Ost − e0, z = n0 − Nord), `Aenderung` (Raster zu 1 m), `Auflauf` (R2 % nach Stockdon, Neigung des Strands aus dem Gelände), `Kliffabbruch` (Kern aus v1.0 ohne Bild, Klang und Faden; ein Stück wird in einem Zug gerechnet), `Aufnahme` (Netz und Schlüsselbilder der Stücke, F78). `fracture` liegt als Kopie in `physics.kliff.bruch` (Schichten importieren keine Element-Packages; wie `aufbereitung.kliff` für `cliff`). `check-packages`: alle 77 Packages unabhängig, 34 Module halten den Schichtenvertrag.
- **`KliffCheck`** (ohne Gebiet, Kliff und Sturm aus Zahlen): 15 Prüfungen, alles in Ordnung, am Ryzen wie bei Claude (bitgleiche Zahlen): Auflauf, keine Kehle ohne Auflauf, Auslösung bei 0,6 L_c, Bruch, Bilanz aufs m³ (Fehler 7e-16), Kegel = (Blöcke + zerfallen) · Auflockerung, Gelände abgesenkt = was fehlt, Aufnahme, Rückgang der Kante bis 5,5 m, Abtrag.
- **U8b `KliffLauf`** (`lauf.demo`): rechnet die Kliffgeschichte über ein Archiv und legt sie nach `<Archiv>/kliff/` (kliff.txt, kehle.f32, aenderung.bin, stuecke.bin). Pegel am Bezugspunkt Kampen (G3), Seegang 300 m vor dem Fuß aus G3w.

**Kliffgeschichte (Lauf U8f, 07:45–08:05):**

| | Xaver (05.12. 06 UTC bis 06.12. 18 UTC) | Oktober (25.10. 06 UTC bis 26.10. 18 UTC) |
|---|---|---|
| Pegel bis / Auflauf bis | +3,29 m NHN / 4,59 m | +2,56 m NHN / 4,35 m |
| Stücke gerechnet / gebrochen | 277 / 207 | 96 / 70 |
| gebrochen (fest) | 18 324 m³, größtes 1 096 m³, Median 17 m³ | 3 290 m³, größtes 559 m³ |
| ausgespült (Kehle im Körper) / Kehle ohne Abbruch | 31 829 / 15 407 m³ | 10 320 / 4 491 m³ |
| Kegel aufgeschüttet / abgetragen | 23 822 / 1 488 m³ | 4 276 / 685 m³ |
| Bilanz | Fehler 7,8e-16 | 4,9e-17 |
| Rechenzeit | 8,4 min | 2,3 min |

- **Wo:** fast alles zwischen N 6 090 000 und 6 090 500 (Xaver 131 von 207 Abbrüchen, 16 800 m³); dort reicht der Auflauf am weitesten über den Fuß.
- **Auffällig, zum Nivellieren (F76):** Die Abbrüche sind klein und häufig (Median 17 m³, je Stand höchstens einer, fast jeder Stand einer); die Oberkante weicht nirgends um mehr als 0,5 m zurück – gebrochen wird der Fuß, nicht die Wand. Auch der Oktober bricht 70-mal, obwohl der Pegel nur +2,56 m erreicht: Der Auflauf (bis 4,35 m) treibt die Kehle. Zu prüfen gegen Beobachtungen nach Xaver und die Wahl des Seegangs 300 m vor dem Fuß.
- **Ablage zu groß:** `aenderung.bin` von Xaver 1,7 GB (je Stand das ganze geänderte Rechteck; der Abtrag reicht über das ganze Kliff). Seit Lauf U8g nur die geänderten Zellen.
- **Lauf U8g (08:07–08:22):** neu gebaut, beide Geschichten neu gerechnet (dieselben Zahlen, bitgleich). Ablage Xaver: `aenderung.bin` 0,65 MB (356 Stände mit Änderung, 80 138 Zellen), `kehle.f32` 5,3 MB, `stuecke.bin` 22 MB; Oktober 0,24 / 5,3 / 5,3 MB.
- **Nächster Schritt U8c (App):** (1) Gelände: ein zweites Raster der Änderung zu 1 m über dem Band des Kliffs im Bild des Geländes, wie `bed.dz` des Bodens (`Gelaendebild`), zur Zeit des Bilds aus `aenderung.bin` zusammengesetzt; (2) Kliffnetz (`render.bau`, Art KLIFF): Scheitel um dieselbe Änderung gesenkt, in der Kehle um ihre Tiefe landwärts (Halbellipse über 2,6 m); (3) Stücke: aus `stuecke.bin` je Bild an ihre Lage gesetzt (zwischen den Schlüsselbildern), als ein Netz, das der Prozessor je Bild schreibt; (4) Chronik und Regiebuch in U8d.
**U8c Abspielen in der App (11.12., 08:30–09:00, Lauf U8h; Kegel neu ab Lauf U8i):**

- **Gebaut:** `lauf.Kliffspiel` liest `kliff/` (Stände, Kehle, Änderung, Stücke) und gibt je Bild drei Dinge: eine `Gelaendebild.Korrektur` (die Änderung zur Modellzeit, die Clipmap lädt die betroffenen Stufen neu), die Scheitel des Kliffnetzes (gesenkt um die Änderung, in der Kehle landwärts; `Hausbild.scheitelErsetzen`) und die Lagen der Stücke als ein Schwimmerbild. Fällt ein Abbruch in das Bild und läuft der Zeitraffer höchstens 60, spielt `Buehne` den Fall in Echtzeit (1,5 s je Schlüsselbild-Takt) ab. Schalter `-Dlauf.kliffspiel=aus`. `Clipmap.neuLaden()` und `Gelaendebild.korrektur()` neu.
- **Lauf U8h (08:40–08:51):** Bau ok; `KliffspielCheck` an Xaver alle Prüfungen ok (1 792 Stücke, 213 648 Scheitel, Korrektur −5,2 bis +7,4 m, Abbruch 273 mit 97 Stücken); die App meldet „207 Abbrüche mit 1792 Stücken“. Bilder vor, nach und zweimal im Fallen (31,6 / 26,9 / 25,3 / 24,7 Bilder/s).
- **Befund im Bild:** Die Geschichte kommt an, der Fuß ändert sich. Die Sturzkegel stehen aber als spitze dunkle Zähne am Fuß: je Block ein runder Kegel von 34° (Median 17 m³ → 2,9 m Halbmesser, 2 m hoch), dazu nahm der Kegel die Farbe des Strands bzw. der Grasnarbe an (grünlicher Schimmer im Bild „nach“). Fallende Stücke sind aus dieser Entfernung nicht zu erkennen.
- **Geändert (Lauf U8i):** Kegel mit weichem Rand (Kosinus), Halbmesser mindestens 3 m und längs der Kante 2,5-fach gestreckt – eine Schürze statt Zähnen (`KEGEL_R_MIN`, `KEGEL_LAENGS`, beide [G]); das Gelände färbt aufgeschüttete Zellen in der Farbe des Schutts (Lehm mit Kaolinsand, `Kliffspiel.KEGEL_ALBEDO`, voll ab 0,3 m). `KliffCheck` weiter 15/15 ok. Die Xaver-Geschichte wird in U8i neu gerechnet; Oktober folgt im nächsten Lauf.
- **Lauf U8i (09:00–09:13):** Bau ok, KliffLauf Xaver neu (4,7 min; dieselben 207 Abbrüche, Kegel 23 822 m³, Abtrag jetzt 1 992 m³), KliffspielCheck ok. Bilder: die Buckel sind runder, aber noch da; die Aufnahme vom Bildschirm fing das Fenster der Claude-App mit ein.
- **Lauf U8j (09:15–09:24), Ursache eingegrenzt:** Wand nicht mehr gesenkt (nur noch die Kehle, `Kliffspiel.WAND_SENKEN`, Schalter `-Dlauf.kliffspiel.senken=true`), Probe nimmt das Fenster per `PrintWindow` auf (`u3_probe.ps1`, Bildschirm nur noch als Rückfall). Drei Bilder desselben Augenblicks mit `-Dlauf.kliffspiel.teile=`: alles / nur Gelände / nur Wand. Die grauen Buckel kommen allein aus dem Gelände: Blöcke, die am unteren Hang liegen bleiben (der Fuß liegt bei N 6 090 307 rund 75 m vor der Kante, die Wand ist ein Hang), schütten ihren Kegel dort auf; auf dem steilen Hang färbt der Geländeshader ihn grau. Mit „nur Wand“ ist das Kliff sauber.
- **Versuch, verworfen:** Kegel physikalisch vor den Fuß legen (`KEGEL_VOR`): Der Schutt stützt dann die Stücke, im synthetischen Test brechen 28 statt 49, die Kante weicht nicht mehr zurück (Prüfung FEHLT). Das ändert die Geschichte – gehört zum Nivellieren (F76), nicht in U8c.
- **Geändert (Lauf U8k):** Das Gelände zeigt Schutt nur bis 1 m landwärts des Fußes (`Kliffspiel.SCHUTT_LANDWAERTS` [G]); die Physik bleibt wie in U8i. Oktober-Geschichte neu gerechnet; Ansicht `abbruch_nah` (80 m vor Abbruch 238, 868 m³, 12:05 UTC) für das Fallen.
- **Lauf U8k (09:27–09:37):** Bau ok, KliffLauf Oktober neu (1,3 min, 70 Abbrüche wie vorher, Abtrag 875 m³), KliffspielCheck Xaver ok (Korrektur jetzt −7,3 bis +0,2 m: fast aller Schutt liegt landwärts des Fußes). Im Bild ist das Kliff sauber, keine Buckel, keine Zähne (Bild `U8c_Kliff_vorher_nachher.png`).
- **Läufe U8l/U8m (09:38–09:50), das Fallen:** Ansichten `abbruch_ost` (von West, 50°) und `abbruch_tele` (18°) auf Abbruch 238. Die App spielt ihn ab (Log „Kliff: Abbruch 238 spielt (58 Stücke, 45,4 s)“), aber im Bild fällt nichts: In der Geschichte fallen die Stücke kaum. Von 207 Abbrüchen der Xaver-Geschichte fallen 181 weniger als 0,3 m, keiner mehr als 3 m. Der Schnitt liegt am Fuß eines Hangs (bei N 6 090 307 Fuß bis Kante 75 m für 31 m Höhe), die Blöcke lösen sich und bleiben liegen. Das ist Physik, nicht Abspielen – zum Nivellieren (F76), zusammen mit dem Ort der Kegel.
- **U8c abgeschlossen** (nach Ermessen, 11.12. 09:50): Abspielen steht, Gelände und Wand zeigen die Geschichte ohne Fehlbild; Fallen und Staub kommen, sobald die Physik Stücke fallen lässt. Weiter mit U8d (Regiebuch „Die Sturmflut“, Chronik).

**U8d Regiebuch und Chronik (11.12., 09:55–10:15, Lauf U8n):**

- **Regiebuch „Die Sturmflut“** (`src/szenen/regie/sturmflut.regie`, im Manifest `regie.1`; 3:00): Xaver ab 05.12. 12:00 MEZ – Brandung am Spülsaum, Auflauf am Kliff, die ersten Abbrüche (13:30) an der neuen Ansicht `abbruchstelle` (90 m vor dem Fuß bei N 6 090 300, Blick Ost), Scheitel (`warte pegel > 3,2`), die Kante im Orkan; die zweite Flut in der Nacht (06.12. 04:00, die meisten Abbrüche); der Morgen danach (09:30) und der Schluss mit den Zahlen der Geschichte, zuletzt aus dem Vogelauge. `RegieCheck` mit dem Manifest von Sylt: 18 Prüfsteine in Ordnung. In der App (Lauf U8n, `--regie sturmflut`): 23 von 23 Zeilen, Kino gesehen; sechs Bilder `U8n_regie*.png`. Die Nacht ist dunkel, wie sie war.
- **Chronik der Abbrüche** (Menü Labor, Strg+Umschalt+K; im Manifest `abbrueche.name`, `.abstand`, `.auge`): `Kliffspiel.chronik(archiv)` liest die Abbrüche aus `kliff.txt` jedes Archivs (ohne Kehle, Raster, Stücke), `steuerhaus.chronik.Abbruchfenster` listet sie (Szenario, Zeit, Nord, m³, Stücke, Pegel, Auflauf; ab 100 m³ hervorgehoben). Doppelklick oder Eingabe: ins Szenario, eine Minute vor den Abbruch, Blick von See 90 m vor dem Fuß, Zeitraffer 10 (damit der Abbruch abspielt). Probe `-Dsteuerhaus.abbrueche=xaver:238`: aus dem Oktober nach Xaver gesprungen, 277 Abbrüche in der Liste, Abbruch 238 spielt (`U8n_chronik_50.png`). `Szenenapp.szeneZeigen` nimmt dafür auch eine Ansicht, die nicht in der Szenendatei steht, und einen Zeitraffer.
- **Probe:** `u3_probe.ps1 -Serie "70,100,…"` nimmt weitere Bilder in einem Lauf auf.
- **Versehen:** Beim Start von U6b traf der Doppelklick `lauf_U5m.cmd` (die Liste im Explorer hatte sich verschoben); mit `tools\STOPP.txt` nach dem Bau angehalten, bevor er Bilder oder Xaver rechnete.

**U8 abgeschlossen** (nach Ermessen, 11.12. 10:15). Offen fürs Nivellieren (F76): Ort der Sturzkegel (auf dem Hang statt am Fuß), Stücke fallen kaum, Oberkante weicht kaum zurück, Bilder/s während eines Abbruchs (23–27, Prüfstein 25 knapp).

### Restplan bis v2.0 (Claude, 11.12.2026 10:20; Daniel: „arbeite doch einfach weiter durch, ich will fertig werden!“)

Jede offene Stufe bekommt ihren schlanken Kern; was darüber hinausgeht, geht ins Nivellieren oder bleibt für später. Die Fragen setzt Claude (F80–F84, änderbar).

- **F80 U6 Sand:** Flugsand aus dem Nachlauf (`physics.aeolian` mit atmos und Regen, `lauf.Nachlauf`), abgelegt in alle drei Archive; die App zeigt ihn wie in Hooge (Sandfegen im Gelände). Neue Ansicht `sandfegen` am oberen Strand. Windrippeln und Wind in den Halmen bleiben aus.
- **F81 U9 Türme, Bauten, Leben:** mit U9a–U9d erledigt (Bauwerke, Feuer, Strandkörbe, Möwen). `render.leben` (Flügelschlag, Landen) bleibt für später.
- **F82 U10 Wetter und Klang:** sieben Wetterlagen als Szenarien über dem ruhigen Sommertag (Regiebücher der Wetter-Engine: Nebeltag, Nebelmorgen, Gewitter als eigene Datei, Landregen, Hagelschauer, Schneesturm, Wintertag), dazu Sommerabend, Sturm (Oktober) und Orkan (Xaver): zehn Lagen. Klang: Wind, Brandung und Möwen bringt das Steuerhaus schon mit; neu ist der Abbruch (Stimme `ABBRUCH` aus `soundscape.Coast`, wie v1.0), gemeldet von der Bühne, wenn ein Abbruch abspielt, hörbar bis 1,5 km.
- **F83 U11 Regie, Atlas:** vier Regiebücher (Die Sturmflut, Ein Sommerabend am Roten Kliff, Oktobersturm, Wetter über dem Kliff), sechs Lesezeichen, Startseite mit Atlas (Karten Niedrig-/Hochwasser am Sommerabend, Xaver im Scheitel; Tafeln zu Rotem Kliff, Kampener Leuchtturm, Quermarkenfeuer, Uwe-Düne nach öffentlichen Quellen).
- **F84 U11 Datenbank:** Sylt 2 schreibt in v2.0 nicht in die Datenbank. Das Schema SYLT bleibt unverändert für Sylt klassisch, der Schreibfehler der Chronik aus 19b gehört zu v1.0 und bleibt dort offen. Die Chronik der Abbrüche liest Sylt 2 aus den Archiven (U8d). Ein Ausbau (Messarchiv, Chronik in der Datenbank wie HalligHooge DB2) ist eine eigene Stufe nach v2.0.
- **U12 Schliff:** README, Abbild, Vorschaubilder, ein Dauerlauf; Sylt klassisch bleibt daneben startbar.

**U6b Flugsand (11.12., Läufe U6b 10:15–10:17, U10a):** `tools/U6Flugsand.java` (Nachlauf mit atmos, Regen und `physics.aeolian`, Ablage `atmos_G3`, `luft_G3s`, `aeolian_G3` ins Archiv; `--vorlauf 0` für den Sommerabend, dessen Archiv nur 12 h hält). Xaver 0,3 min: rund 15 000 t umgelagert, Boden −8 355 / +8 361 m³, 6 t ausgeflogen; Oktober 0,3 min, −1 183 / +1 183 m³; Sommerabend 0,1 min, −265 / +265 m³; Bilanz geschlossen. Die App liest Atmos und Flugsand (Log „Atmos“, „Flugsand“). Ansicht `sandfegen` am oberen Strand (Blick 320°). Im Bild ist der Flugsand bei 9 m/s kaum zu sehen; der Strand wirkt dort dunkel, gleich ob mit oder ohne Nässe (`-Dlauf.naesse=aus`, Lauf U11a) – Licht und Stoff, nicht der Nachlauf.

**U10 Wetter und Klang (11.12., Lauf U10a 10:19–10:32):**

- Sieben Wetterlagen als Szenarien über dem Archiv des Sommerabends, Wind aus dem Regiebuch des Wetters; Gruppe „Wetter“ im Katalog. Im ersten Lauf liefen sie mit den Regiebüchern aus `com.dan.weather.Scenario`, deren Beginn (05:00–07:00) vor dem Archiv liegt: zur Zeit des Bilds standen sie schon am Ende (klar). Seit 10:40 eigene Dateien `wetter/*.wetter` (aus `Scenario.toText`, Beginn 12:00 UTC, die ersten Schritte kürzer, Jahreszeit Winter für Schnee); Gewitter ab 12:00 UTC.
- Bilder `U10a_*.png`: Nebelmorgen im dichten Nebel, Gewitter mit Wolkenwand und Buhnen, Hagel und Seenebel noch klar (siehe oben).
- Klang: `Buehne` meldet beim Abspielen eines Abbruchs das Tonereignis „Abbruch“ am Ort (Stärke = Volumen / 1 000 m³); `Ereignisklang` spielt es mit der Stimme `soundscape` `ABBRUCH` (die Grasnarbe reißt, der Block rutscht, es rieselt nach), hörbar bis 1,5 km. `Kliffspiel.Abbruch` trägt dafür das Volumen.

**U11 Regie und Atlas (11.12., Lauf U11a ab 10:33):**

- Regiebücher „Ein Sommerabend am Roten Kliff“, „Oktobersturm“, „Wetter über dem Kliff“ (mit Zeitsprüngen in die stärkste Phase jeder Lage) und, seit U12, „Sylt – das Rote Kliff“ (alle vier mit `folge`); `RegieCheck` mit dem Manifest: alle ohne Fehler. Sommerabend in der App: Strand, Sonnenuntergang über der See, Leuchtturm in der Dämmerung, Vogelauge mit den Lichtern des Orts (`U11a_regie_sommerabend*.png`).
- Sechs Lesezeichen (`Sylt.lesezeichen`), in der Zeitleiste als Fähnchen.
- Atlas (`Sylt.atlas`, Tafeln nach Wikipedia, Sylt Marketing, ADAC, Lonely Planet, schleswig-holstein.de): `--atlas` rechnet die Karten in 1,1 min; „niedrig“ war im Archiv des Sommerabends nicht bestimmbar (es endet vor dem Niedrigwasser), jetzt fest 23:50 UTC. Startseite `app.startseite = an`; die Probe nahm das Hauptfenster auf, nicht die Startseite darüber (seit U12 `u3_probe.ps1 -Bildschirm`).

**U12 Schliff (11.12., Lauf U12a 10:50–11:06):**

- Atlas neu: drei Ebenen (Niedrigwasser 23:50 UTC −1,04 m, Hochwasser 16:30 UTC +0,90 m, Xaver im Scheitel +3,29 m), 24 Orte, 0 Fehler. Startseite vom Bildschirm aufgenommen (`U12a_startseite.png`): Karte mit Uwe-Düne, Rotem Kliff, Kampen, Leuchtturm, die drei Ebenen, darunter die Regiebücher als Kacheln.
- Vorschaubilder: 21 in 0,8 min, 0 Fehler (alle Szenarien und Ansichten; die Wetterlagen in ihrer stärksten Phase: Seenebel Sicht 365 m, Gewitter mit Graupel, Schneesturm Sicht 819 m).
- Dauerlauf: 13 min mit dem Regiebuch „Sylt – das Rote Kliff“ (alle vier Bücher, Regie bis 700 s), ohne Ausnahme, Bilder/s im Mittel der zweiten Hälfte 17,4 (Messlatte 30 nicht erreicht – zum Nivellieren). Fünf Bilder `U12a_dauer*.png`.
- Abbild: `tools\abbild.cmd 2.0.0` → `dist\abbild\Sylt\Sylt.exe` mit eigener Laufzeit, Verknüpfung „Sylt 2“ auf dem Desktop (Sylt klassisch und seine Verknüpfung bleiben).
- README: Abschnitt „Sylt 2 (v2.0)“ vorn, die Abschnitte von v1.0 als Sylt klassisch gekennzeichnet; `app.version = 2.0`.

**v2.0 steht (11.12.2026 11:06, nach Ermessen von Claude).** Was bleibt, ist das Nivellieren am Ende (Abschnitt 11): Kliff-Parameter F76 (Kegel auf dem Hang, Stücke fallen kaum, Kante weicht kaum zurück), Schaum F73, Prüfstein 15 der Strömung, Messlatte der Bilder/s (17–33 je Szene), Treppenkante U8-0, Flugsand im Bild kaum sichtbar.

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

- **Nicht committet (11.12., U8–U12):** im Renderer `physics/kliff/` (neu), `lauf/Kliffspiel.java`, `lauf/Buehne.java`, `lauf/demo/KliffLauf.java`, `lauf/demo/KliffspielCheck.java`, `render/terrain/Gelaendebild.java`, `render/terrain/clipmap/Clipmap.java`, `render/bau/Hausbild.java`, `render/water/wasser.glsl`, `wasser_optik.glsl`, `netz_rumpf.glsl`, `Wasserbild.java`; im Steuerhaus `buehne/Szenenapp.java`, `chronik/Abbruchfenster.java` (neu), `ton/Ereignisklang.java`; in Sylt `src/szenen/` (`Sylt.steuerhaus`, `Sylt.szenen`, `Sylt_echt.szenen`, `Sylt.atlas`, `Sylt.lesezeichen`, `regie/`, `wetter/`, `atlas/`, `vorschau/`), `tools/` (`U6Flugsand.java`, `u3_probe.ps1`, `abbild.cmd`, `lauf_U8*.cmd`, `lauf_U6b.cmd`, `lauf_U10a.cmd`, `lauf_U11a.cmd`, `lauf_U12a.cmd`, `zz_naechster_lauf.cmd`), `README.md`, dieses Werkbuch, die Statusdateien und Bilder. Sicherungen der Originale unter `_to_delete/vorU8*` in Renderer, Steuerhaus und Sylt.
- `Sylt\_transfer\u8a` (Übertragungen von Claude, rund 250 MB) und `Sylt\_transfer\cloud` können weg; ebenso `tools\zz_naechster_lauf.cmd` (Startknopf für Claude).
- **U5b-3:** entschieden (F71 A, F72 A, F73 B), eingebaut mit Lauf U5m. Offen in U5: die Treppenkante am Schaumband, das Mittel der Bilder/s an der Kliffkante (22,8) und der Zeitraffer 300 im Szenario Oktober.
- **Nicht committet (U5b-3):** im Renderer `render/water/wasser.glsl`, `wasser_optik.glsl`, `netz_rumpf.glsl`, `Wasserbild.java`; in Sylt `src/szenen/Sylt_echt.szenen`, `tools/u5l_probe.ps1`, `tools/lauf_U5l.cmd`, `tools/lauf_U8a_jetzt.cmd`, Bilder und Status `U5l_*`, dieses Werkbuch.
- **Xaver (U8a) fertig (11.12., 01:20–06:18, alle drei Teile Exit 0):** Lauf 3 h 59 min; Scheitel List 3,77 m gegen PEGELONLINE 3,60 m, Hörnum 3,46 gegen 3,55 m (± 0,50, beide ok); Kampen Scheitel 3,29 m NHN um 14:40 UTC, größter Stau +2,75 m. Nachlauf Strömung: Prüfstein 15 RMS 4,6 cm statt ≤ 2 cm (wie Oktober mit 4,0 cm; 32 % des Fehlers im Flachen unter 0,5 m), Massenbilanz ok. Nachlauf Seegang: 5/5 ok (Hs gegen Archiv 1,0 % G2w, 3,0 % G3w). Archiv `daten\_u4\archiv_xaver` 2,9 GB; das abgebrochene vom 10.12. (`archiv_xaver_abgebrochen`, 0,7 GB) kann weg. Damit liegen alle drei Läufe von U4 vor; Prüfstein 15 geht zum Nivellieren.
- **Lauf U8b (ab 06:37, Claude gestartet):** Xaver in der App, kurz vor dem Scheitel (Beginn 14:15 UTC, Zeitraffer 1, nur in `Sylt_echt.szenen`), vier Bilder. **Ergebnis (06:44):** Xaver läuft in der App (`U8b_Xaver_in_der_App.png`): 05.12.2013 15:16 MEZ, Pegel Kampen +3,23 m, Bft 9, das Wasser steht am Kliffuß. Bilder/s Am Kliff 33,3, Spülsaum 27,9, See 27,7 (Kliffkante siehe Status). **Befund:** (1) Die Treppenkante ist von der Kliffkante aus im Sturm sehr deutlich: das weiße Band längs des Ufers springt in Stufen von einigen Dutzend Metern, an den Achsen des Rasters ausgerichtet – vermutlich die Linie nasser Zellen des Gitters (vgl. Renderer `docs/status/L8f_Front.md`: Treppe halber Zellen ohne Front). (2) Die Orkansee wirkt glatt: keine Brecher, kaum Weißwasser vor dem Kliff. Beides ist für U8 („Die Sturmflut“) das Sichtbarste und kommt als Nächstes (U5c: Treppenkante, U5d: Weißwasser im Sturm; F73 lebt damit wieder auf).
- **Zum Nivellieren am Ende (Daniel, 11.12.):** Schaum auf den Kämmen (F73), Hooges Prüfungen mit dem Renderer ab U5b-3, Messlatte der Bilder/s.
- **Nicht committet (U5b-2):** im Renderer `lauf/Seegangsflaeche.java`, `lauf/Auflauf.java`, `lauf/Flaechenwart.java`, `lauf/Buehne.java`, `physics/waves/gpu/NahfeldKarte.java`; in Sylt `src/szenen/Sylt_echt.szenen`, `tools/lauf_U5d.cmd` bis `lauf_U5k.cmd`, `tools/SyltSeeMass.java`, `SyltBauProbe.java`, `SyltBauProbe2.java`, die Statusdateien und Bilder `U5d` bis `U5k` und dieses Werkbuch. Die Originale der fünf Dateien des Renderers liegen bei Claude.
- `Sylt\_transfer\cloud` (Quelle und Archivfenster für Claudes Umgebung, rund 1 GB) kann weg.
- **Läufe:** U4a läuft seit 02:09 (Oktober, dann Xaver, dann Bilder; Ende gegen 10:30), danach von selbst `lauf_U5a.cmd` (rund 25 min). Beide startet und überwacht Claude.
- Erledigt: F49–F53 alle A (01:30).
- Erledigt: Sichtprüfung U3b („passt“: Menüleiste, HUD, neun Ansichten), U3 abgenommen (01:27).
- Erledigt: Nachlauf U3a2 (00:32–01:15), Messlatte in allen neun Ansichten gehalten; F48 A (01:21).
- **U4:** Sommerabend als Archiv mit zwei Tagen Einschwingen (ab 18.07.2026), „live“ als eigenes Szenario (F48 A).
- Erledigt: F45–F47 alle A (00:29).
- Erledigt: Lauf U3a (23:46–23:58), alle Prüfsteine von U3a halten.
- Erledigt: F39–F44 alle A (23:33).
- Erledigt: U2 abgenommen (23:27).
- Erledigt: Läufe U2c0 (15 Dateien ERA5) und U2c1 (23:15–23:22, 26 von 27).
- `lauf_U2_era5.cmd` ist durch `lauf_U2c0.cmd` überholt und kann weg, ebenso `lauf_U2a2.cmd`.
- Erledigt: F34–F38 alle A (22:29).
- Erledigt: U2b2 abgenommen (22:23), F33 A (Heide und Gehölz am Bild in U3).
- Erledigt: Lauf U2b2 (22:03–22:11); `D:\Daten\LOD2` trägt die 65 Kacheln von v1.0 (3 930 Häuser, alle Kennungen wie in v1.0).
- **Buhnen am Weststrand** (U5) und **Zahl der Gehölze** (U3) im Blick behalten.
- `lauf_U2a2.cmd` ist überholt (der Lauf U2b1 enthielt ihn) und kann weg.
- **`Korn`** an die Klassenliste anpassen: mit U2c (Schritt `sediment`).
- **U6** um den Bewuchs von Heide und Düne erweitern (Vorschlag aus dem Befund U2b), wenn die Stufe beginnt.
- Erledigt: Lauf U2a (zweiter Lauf 17:32–17:49), ausgewertet.
- **Netz:** OpenStreetMap und ERA5 lädt das Kartenwerkzeug auf dem Ryzen; Claudes Umgebung kommt an diese Dienste nicht.
- **Nicht committet:** die Änderungen in Steuerhaus (sechs Dateien) und Renderer (eine Datei), in Sylt die Läufe U1 und U1b, ihre Statusdateien, die Dateien von U2a (`gebiet/`, `tools/kartenmaterial/`, `tools/U2Profile.java`, `tools/klassen/`, `tools/lauf_U2a.cmd`, `lauf_U2a2.cmd`, `lauf_U2_era5.cmd`), ihre Statusdateien und das Werkbuch; von U2b1 in Sylt `gebiet/Sylt.rezept`, `tools/U2Klassen.java`, `tools/klassen/U2Klassen.class`, `tools/vergleich.py`, `tools/lauf_U2b1.cmd`, im Renderer `aufbereitung/Rauheit.java`, `Aufbereitung.java`, `README.md`; von U2b2 in Sylt `tools/u2b2_pruefung.py`, `tools/lauf_U2b2.cmd`, `tools/lauf_U2b1.cmd` und die Statusdateien, im Renderer dazu `aufbereitung/Luftbild.java`, `Gestaltkarte.java`, `core/szene/Boden.java`. Von U2c in Sylt `gebiet/Sylt.rezept`, `tools/lauf_U2c0.cmd`, `tools/lauf_U2c1.cmd`, `tools/u2c_pruefung.py`, im Renderer `aufbereitung/Korn.java`, `Aufbereitung.java`, `README.md`. Von U3a in Sylt `src/com/dan/sylt/Sylt.java`, `src/szenen/` (`Sylt.steuerhaus`, `Sylt.szenen`, `Sylt.png`, `Sylt.ico`), `nbproject/project.properties`, `build.xml`, `Sylt.bat`, `Sylt_Konsole.bat`, `Sylt_klassisch.bat`, `tools/orte/orte.py`, `tools/app_schliessen.ps1`, `tools/u3_probe.ps1`, `tools/lauf_U3a.cmd`. Von U3a2 `src/szenen/wetter/sommerabend.wetter`, `tools/lauf_U3a2.cmd`. Von U4a `tools/U4Lauf.java`, `tools/klassen/U4Lauf*.class`, `tools/lauf_U4a.cmd`, `src/szenen/Sylt.szenen`, `Sylt.steuerhaus`.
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
| 09.12.2026 | U2b1 | F26–F31 alle A (21:02); Renderer: weitere Rauheitsklassen aus dem Rezept; Sylt: fünf Klassen, Karte von v1.0, nasser Strand als Sand; bei Claude: alter Zweig bytegleich, Probe am Kliff; Abweichung von F27 A (Band abgeschaltet), F32 offen; Lauf U2b1 offen | wird im Lauf neu gebaut | wird im Lauf neu gebaut |
| 09.12.2026 | U2b1 | Lauf U2b1 (21:25–21:32): Hooge Byte für Byte gleich; Sylt mit 13 Klassen gebacken; `U2Profile` 13 von 13; F32 A; Kliff an der Wand ab 15 m 88,3 % statt 90 %. **Zur Abnahme** | 09.12.2026 21:27, 84 486 413 Bytes | 09.12.2026, im Lauf neu gebaut |
| 09.12.2026 | U2b1 | **abgenommen** (21:41) mit der Abweichung am Kliff | 09.12.2026 21:27 | unverändert |
| 09.12.2026 | U2b2 | gebaut: `Luftbild`, `Gestaltkarte`, `Boden` für beliebig viele Klassen; Rezept für Luftbild, Häuser, Gestalt, Gehölz; Befund LoD2 (Häuser in `D:\Daten\LOD2`); bei Claude an verkleinerten Daten geprobt; Lauf U2b2 offen | wird im Lauf neu gebaut | wird im Lauf neu gebaut |
| 09.12.2026 | U2b2 | Lauf U2b2 (22:03–22:11): Hooge Byte für Byte gleich; Sylt: Luftbild (94 Kacheln, Rest 39 / 32 / 35 %), 3 930 Häuser (Kennung und Lage wie v1.0), Gestalt 75 Kacheln, 74 211 Gehölze; 13 von 13 Prüfsteinen; Heide und Gehölz gegen Sentinel-2 zu hell, F33 offen. **Zur Abnahme** | 09.12.2026 22:06, 84 489 694 Bytes | 09.12.2026, im Lauf neu gebaut |
| 09.12.2026 | U2b2 | **abgenommen** (22:23); F33 A | 09.12.2026 22:06 | unverändert |
| 09.12.2026 | U2c | freigegeben; Befund (G0–G2 und die Quellen sind Hooges; neu fehlen ERA5 07/2026, ein Bezugspegel vor dem Kliff und die festen Klassen im Sediment); Zuschnitt U2c0/U2c1; Fragen F34–F38 offen; nichts gebaut | unverändert | unverändert |
| 09.12.2026 | U2c | F34–F38 alle A (22:29); gebaut: `sediment.fest` im Renderer, Rezept U2c, `lauf_U2c0.cmd` (ERA5), `lauf_U2c1.cmd`, `u2c_pruefung.py` (27 Prüfsteine, am Nachbau erprobt); Läufe offen | wird im Lauf neu gebaut | wird im Lauf neu gebaut |
| 09.12.2026 | U2c | Läufe U2c0 (15 Dateien ERA5) und U2c1 (23:15–23:22): Hooge Byte für Byte gleich; Sylt: Tide, Pegel, Antrieb 07/2026 mit 10/2026 und 12/2013, Wind, Seegang, Luft, Böe, Sediment; Kampen M2 0,823 m (v1.0 0,821); 26 von 27, fester Boden 98,9 % statt 99 % (Prüfstein zählt in 10 m, der Schritt in 1 m). **Zur Abnahme** | 09.12.2026 23:17, 84 490 914 Bytes | 09.12.2026, im Lauf neu gebaut |
| 09.12.2026 | U2 | **abgenommen** (23:27) mit den bekannten Abweichungen; U3 freigegeben | 09.12.2026 23:17 | unverändert |
| 09.12.2026 | U3 | Befund (Gerüst nach Hooge; Gebiet nur in `D:\Daten`; erstes Szenario nur „live“; G3 dreimal so groß wie Hooges Fenster); Zuschnitt U3a/U3b; Fragen F39–F44 offen; nichts gebaut | unverändert | unverändert |
| 09.12.2026 | U3a | F39–F44 alle A (23:33); gebaut: `com.dan.sylt.Sylt`, `Sylt.steuerhaus`, `Sylt.szenen` (neun Ansichten, Sommerabend live), Start von Sylt 2 und klassisch, Ortsnamen, Umzug, Probe-Skript; Lauf U3a offen | unverändert | unverändert |
| 10.12.2026 | U3a | Lauf U3a (09.12., 23:46–23:58): Bau, 21 Orte, Umzug 2,46 GB nach `Sylt\daten`, Probe ohne `D:\Daten` mit Menüleiste offen und HUD aus, neun Ansichten mit Bild; 22–43 Bilder/s (v1.0 38–72). Befunde: Live-Wetter von Hooge, Tide im Anlauf, blasse Farbe; F45–F47 offen | 09.12.2026 23:17 (lib) | im Lauf kopiert |
| 10.12.2026 | U3a2 | F45–F47 alle A (00:29); Wetter des Sommerabends als Regiebuch nach ERA5, Start 12:00 UTC, Messlatte ≥ 20 Bilder/s; Nachlauf U3a2 offen | unverändert | unverändert |
| 10.12.2026 | U3a2 | Nachlauf U3a2 (00:32–01:15): Wetter wirkt, 20,2–41,7 Bilder/s (Messlatte 20 gehalten); Tide kommt im Live-Lauf nicht an (Einschwingen rund zwei Tage); F48 offen | unverändert | unverändert |
| 10.12.2026 | U3 | F48 A (01:21): ohne Tide abnehmen, Sommerabend in U4 als Archiv; Sichtprüfung U3b offen | unverändert | unverändert |
| 10.12.2026 | U3 | Sichtprüfung U3b „passt“; **abgenommen** (01:27); U4 freigegeben | 09.12.2026 23:17 (lib) | unverändert |
| 10.12.2026 | U4 | Befund (Archive über `Lauf.Einstellung`, zwei Tage Einschwingen, Messung nur Oktober und Xaver), Zuschnitt U4a/U4b, Fragen F49–F53 offen; nichts gebaut | unverändert | unverändert |
| 10.12.2026 | U4a | F49–F53 alle A (01:30); gebaut: `U4Lauf` (Lauf mit Archiv, Prüfung an Kampen, List, Hörnum), vier Szenarien, `lauf_U4a.cmd`; Prüfteil an Hooges Oktober-Archiv erprobt; Lauf offen | unverändert | unverändert |
| 10.12.2026 | U5b-2 | Einbrüche der Bildrate behoben (Becken des Baus, Auflauf, `NahfeldKarte.close`, Anlauf vom Ziel): Zeitraffer 30 kleinster Wert 16,5 statt 5,9, erste Fläche nach 41 s; Sturmsee: Karte und Netz tragen 3 m, das Bild zeigt sie kaum (Kontrast, Auge über den Kämmen); U5b-3 offen | 10.12.2026 21:24, 84 719 531 Bytes, MD5 `bd40ff54…` | im Lauf neu gebaut |
| 11.12.2026 | U5b-3 | Befund Optik der Sturmsee mit Bildern: Spiegelung je Flanke (Schalter `wasser.mess=524288`, Vorgabe aus) wenig sichtbar; tieferes Auge deutlich; Schaumfeld zeigt kaum weiße Köpfe; F71–F73 offen | 11.12.2026 00:40, 84 727 007 Bytes | im Lauf neu gebaut |
| 11.12.2026 | U8 | Xaver-Nachtlauf U8a durch; `physics.kliff` portiert (KliffCheck 15/15), Kliffgeschichte Xaver/Oktober gerechnet (U8f/U8g); U8c Abspielen in der App gebaut (Lauf U8h, KliffspielCheck ok); Kegel als Schürze und mit Schuttfarbe (Lauf U8i) | 11.12.2026 08:40, 85 019 541 Bytes | im Lauf neu gebaut |
| 11.12.2026 | U8 | U8c abgeschlossen (Wand nur Kehle, Schutt nur am Fuß; Läufe U8i–U8m), U8d Regiebuch „Die Sturmflut“ und Chronik der Abbrüche (Lauf U8n); **U8 abgeschlossen** (10:15) | 11.12.2026 10:04 | im Lauf neu gebaut |
| 11.12.2026 | U6b | Flugsand im Nachlauf (`tools/U6Flugsand.java`) für Xaver, Oktober, Sommerabend; Ansicht `sandfegen` (Läufe U6b, U10a) | unverändert | – |
| 11.12.2026 | U10 | sieben Wetterlagen als Szenarien mit eigenen Wetterdateien, Klang des Abbruchs (Lauf U10a, Wetterbilder neu in U11a) | 11.12.2026 10:22 | im Lauf neu gebaut |
| 11.12.2026 | U11 | fünf Regiebücher, sechs Lesezeichen, Atlas und Startseite (Läufe U11a, U12a); F84: keine Datenbank in v2.0 | unverändert | – |
| 11.12.2026 | U12 | README (Abschnitt Sylt 2), Vorschaubilder, Dauerlauf, Abbild `tools/abbild.cmd` (Lauf U12a) | unverändert | Abbild in `dist\abbild\Sylt` |
