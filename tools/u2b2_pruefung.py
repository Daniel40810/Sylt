#!/usr/bin/env python3
"""Sylt 2, U2b2 (Sylt Werkbuch 2, Abschnitt 9): Luftbild, Haeuser, Gestalt und Gehoelz des gebackenen Gebiets pruefen.

    python tools/u2b2_pruefung.py <gebiet>      z. B. D:/Daten/Sylt/gebiet

Liest luftbild/albedo.txt, bau/gebaeude.txt, gestalt/*.rg8 und bau/gehoelz_pruefung.txt. Die Grenzen standen fest, bevor
gemessen wurde; [G] heisst gesetzt. Python 3.8+ ohne Fremdpakete. Exit 0: alles in Ordnung, 1: Verstoesse, 2: Aufruf.
"""
import glob
import os
import re
import sys

HAEUSER_V10 = 3931          # v1.0, daten/bauten/bauten.bin: Haeuser mit der Mitte in 455-459 x 6086-6093 km (gezaehlt 09.12.2026)
PAARE_MIN, HAEUSER_TOLERANZ, ECKE_MAX = 1000, 0.05, 0.5
steine = verstoesse = 0


def pruefe(ok, was, wert, grenze):
    global steine, verstoesse
    steine += 1
    verstoesse += 0 if ok else 1
    print(("  ok     " if ok else "  FEHLT  ") + f"{was}: {wert}  [{grenze}]")


def info(was, wert):
    print(f"  info   {was}: {wert}")


def zahl(text):
    return float(text.replace(",", "."))


def main():
    if len(sys.argv) != 2 or not os.path.isdir(sys.argv[1]):
        print("u2b2_pruefung.py <gebiet>")
        return 2
    g = sys.argv[1]
    print("u2b2_pruefung - Sylt 2, U2b2: Luftbild, Haeuser, Gestalt, Gehoelz in " + g)

    print("1 Luftbild (luftbild/albedo.txt)")
    albedo, pixel, namen, kopf = {}, {}, {}, ""
    with open(os.path.join(g, "luftbild", "albedo.txt"), encoding="utf-8") as f:
        for z in f:
            if z.startswith("#"):
                if "Paare" in z:
                    kopf = z[1:].strip()
                continue
            t = z.split(None, 8)
            if len(t) >= 8:
                q = int(t[0])
                albedo[q] = [float(x) for x in t[1:4]]
                pixel[q] = int(t[7])
                namen[q] = t[8].strip() if len(t) > 8 else ""
    info("Eichung", kopf)
    m = re.search(r"(\d+) Paare", kopf)
    paare = int(m.group(1)) if m else 0
    pruefe(paare >= PAARE_MIN, "Paare mit Sentinel-2", str(paare), ">= 1000 [G]")
    pruefe(sorted(albedo) == list(range(1, 14)), "eine Zeile je Klasse 1 bis 13", " ".join(str(q) for q in sorted(albedo)), "genau diese")
    schlecht = [q for q in albedo if pixel[q] > 0 and not all(0 < x < 1 for x in albedo[q])]
    pruefe(not schlecht, "Albedo zwischen 0 und 1 fuer jede Klasse mit Pixeln", "Klassen ohne: " + (" ".join(map(str, schlecht)) or "keine"), "alle")
    for q in sorted(albedo):
        if pixel[q] > 0:
            info(f"{q} {namen[q]}", "%.3f / %.3f / %.3f, %.2f km2" % (*albedo[q], pixel[q] / 1e6))

    def hell(q):
        return 0.2126 * albedo[q][0] + 0.7152 * albedo[q][1] + 0.0722 * albedo[q][2]

    if all(q in albedo and pixel[q] > 0 for q in (2, 10, 11, 12)):
        pruefe(albedo[11][0] > albedo[11][2], "Kliff: Rot ueber Blau", "%.3f gegen %.3f" % (albedo[11][0], albedo[11][2]), "R > B [G]")
        pruefe(hell(10) < hell(2), "Heide dunkler als Sand", "%.3f gegen %.3f" % (hell(10), hell(2)), "Y(Heide) < Y(Sand) [G]")
        pruefe(albedo[12][1] > albedo[12][0], "Wiese: Gruen ueber Rot", "%.3f gegen %.3f" % (albedo[12][1], albedo[12][0]), "G > R [G]")
    else:
        pruefe(False, "Sand, Heide, Kliff und Wiese im Luftbild", "mindestens eine Klasse ohne Pixel", "alle vier")

    print("2 Haeuser (bau/gebaeude.txt)")
    bericht = ""
    with open(os.path.join(g, "bau", "gebaeude.txt"), encoding="utf-8") as f:
        for z in f:
            if not z.startswith("#"):
                break
            if "Häuser aus" in z:
                bericht = z[1:].strip()
    info("Bericht", bericht)
    m = re.search(r"(\d+) Häuser aus", bericht)
    n = int(m.group(1)) if m else 0
    pruefe(abs(n - HAEUSER_V10) <= HAEUSER_TOLERANZ * HAEUSER_V10, "Zahl der Haeuser gegen v1.0 im selben Gebiet", f"{n} gegen {HAEUSER_V10} ({100.0 * (n - HAEUSER_V10) / HAEUSER_V10:+.1f} %)", "+- 5 % [G]")
    m = re.search(r"Ecken gegen Gelände: Mittel ([\d.,]+) m, größte ([\d.,]+) m", bericht)
    pruefe(bool(m) and zahl(m.group(1)) <= ECKE_MAX, "Boden der Haeuser gegen das Gelaende, Mittel an den Ecken", (m.group(1) + " m, groesste " + m.group(2) + " m") if m else "nicht gefunden", "<= 0,5 m [G]")

    print("3 Gestalt (gestalt/*.rg8, 0,5 m je Bildpunkt)")
    arten = {0: "ohne Art", 1: "Fenne (Wiese)", 2: "Salzwiese", 3: "Deich", 4: "Warft", 5: "Deckwerk", 10: "Graben", 11: "Priel", 12: "Fething",
             20: "Asphalt", 21: "Klinker", 22: "Schotter", 23: "Beton", 24: "Grasweg", 25: "Holz"}
    zaehler, kacheln = {}, sorted(glob.glob(os.path.join(g, "gestalt", "*.rg8")))
    for k in kacheln:
        with open(k, "rb") as f:
            d = f.read()[0::2]
        for wert in set(d):
            zaehler[wert] = zaehler.get(wert, 0) + d.count(bytes([wert]))
    ha = {w: z * 0.25 / 1e4 for w, z in zaehler.items()}
    pruefe(len(kacheln) > 0, "Kacheln", str(len(kacheln)), "> 0")
    fremd = sorted(w for w in zaehler if w not in arten)
    pruefe(not fremd, "nur bekannte Arten (keine vorlaeufigen 9 oder 99)", "fremd: " + (" ".join(map(str, fremd)) or "keine"), "keine")
    pruefe(ha.get(1, 0) > 0, "Wiese traegt die Art Fenne", "%.1f ha" % ha.get(1, 0), "> 0")
    wege = sum(v for w, v in ha.items() if 20 <= w <= 25)
    pruefe(wege > 0, "Wege", "%.1f ha" % wege, "> 0")
    info("Flaeche je Art (ha)", " | ".join(f"{arten.get(w, w)} {ha[w]:.1f}" for w in sorted(ha)))
    b = os.path.join(g, "gestalt", "bruecken.txt")
    if os.path.isfile(b):
        with open(b, encoding="utf-8") as f:
            info("Bruecken", f.readline()[1:].strip()[:160])

    print("4 Gehoelz (bau/gehoelz_pruefung.txt)")
    werte = {}
    p = os.path.join(g, "bau", "gehoelz_pruefung.txt")
    if os.path.isfile(p):
        with open(p, encoding="utf-8") as f:
            for z in f:
                if "=" in z and not z.startswith("#"):
                    a, w = z.split("=", 1)
                    werte[a.strip()] = w.strip()
    pruefe(int(float(werte.get("gehoelze", "0"))) > 0, "Gehoelze", werte.get("gehoelze", "keine Datei"), "> 0")
    info("Werte", ", ".join(f"{a} = {w}" for a, w in werte.items()))

    print(f"{steine} Pruefsteine. " + ("Alles in Ordnung." if verstoesse == 0 else f"{verstoesse} Verstoesse."))
    return 0 if verstoesse == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
