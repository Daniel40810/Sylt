#!/usr/bin/env python3
"""Sylt 2, U2c (Sylt Werkbuch 2, Abschnitt 9): Tide, Pegel, Antrieb, Wind, Seegang, Luft und Sediment pruefen.

    python tools/u2c_pruefung.py <gebiet Sylt> <gebiet Hooge>      z. B. D:/Daten/Sylt/gebiet D:/Daten/HalligHooge/gebiet

G0-G2 sind Hooges Gitter und die Quellen sind dieselben (F34 A): was nicht von G3 abhaengt, muss Byte fuer Byte wie bei
Hooge herauskommen. Dazu der Bezugspegel Kampen gegen Tide.westerland() von v1.0 und das Sediment (F37 A). Die Grenzen
standen fest, bevor gemessen wurde; [G] heisst gesetzt. Python 3.8+ ohne Fremdpakete. Exit 0: alles in Ordnung,
1: Verstoesse, 2: Aufruf.
"""
import array
import hashlib
import math
import os
import sys

M2_V10 = 0.8214                     # Tide.westerland() (v1.0, Phase 7a, aus der Tafel Kampen (West)), M2-Amplitude in m
M2_TOLERANZ = 0.15                  # [G]
NORD_SYLT = (448000, 462000)        # Nordkante von G2: hier liegt Sylts DGM1 im Stapel, Hooges nicht
KLIFF_VOR = (455000, 456300, 6088000, 6091000)   # Fenster vor dem Kliff fuer d50
D50_GRENZEN = (0.2e-3, 0.6e-3)      # m [G]
QUELLE_MIN = 0.60                   # Anteil der Sediment-Pixel aus der Quelle [G]
FEST_TREFFER = 0.99                 # Anteil reiner Pixel, die fest bzw. lose sind wie gesetzt [G]
steine = verstoesse = 0


def pruefe(ok, was, wert, grenze):
    global steine, verstoesse
    steine += 1
    verstoesse += 0 if ok else 1
    print(("  ok     " if ok else "  FEHLT  ") + f"{was}: {wert}  [{grenze}]")


def info(was, wert):
    print(f"  info   {was}: {wert}")


def sha(p):
    if not os.path.isfile(p):
        return None
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()


def gleich(a, b, was):
    sa, sb = sha(a), sha(b)
    pruefe(sa is not None and sa == sb, was, "gleich" if sa is not None and sa == sb else
           ("fehlt bei Sylt" if sa is None else "fehlt bei Hooge" if sb is None else "verschieden"), "Byte fuer Byte wie Hooge [G]")


def zeilen(p):
    if not os.path.isfile(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [z.rstrip("\n") for z in f]


def kopf(p, schluessel):
    for z in zeilen(p):
        if z.startswith(schluessel + " ") or z.startswith(schluessel + "\t"):
            return z[len(schluessel) + 1:].strip()
    return None


def f32(p):
    a = array.array("f")
    with open(p, "rb") as f:
        a.frombytes(f.read())
    if sys.byteorder != "little":
        a.byteswap()
    return a


def vorgabe(p):
    rand, pegel = {}, {}
    for z in zeilen(p):
        w = z.split("#")[0].split()
        if len(w) >= 8 and w[0] == "rand":
            rand[(int(w[1]), int(w[2]))] = (float(w[3]), float(w[4]), w[5], w[6], w[7])
        elif len(w) >= 8 and w[0] == "pegel":
            pegel[w[1]] = (float(w[2]), float(w[3]), w[4], w[5], w[6], w[7])
    return rand, pegel


def zahl(t):
    try:
        return float(t)
    except ValueError:
        return float("nan")


def main():
    if len(sys.argv) != 3 or not all(os.path.isdir(p) for p in sys.argv[1:]):
        print("u2c_pruefung.py <gebiet Sylt> <gebiet Hooge>")
        return 2
    s, h = sys.argv[1], sys.argv[2]
    print("u2c_pruefung - Sylt 2, U2c: Tide, Pegel, Antrieb, Wind, Seegang, Luft, Sediment in " + s + " (Vergleich " + h + ")")

    # ---------------------------------------------------------------- Tide und Vorgabe
    gleich(os.path.join(s, "tide", "eot20.f32"), os.path.join(h, "tide", "eot20.f32"), "EOT20 (tide/eot20.f32)")
    rs, ps = vorgabe(os.path.join(s, "vorgabe.txt"))
    rh, ph = vorgabe(os.path.join(h, "vorgabe.txt"))
    aussen = [k for k in rh if not (k[0] == 3 and NORD_SYLT[0] <= rh[k][0] <= NORD_SYLT[1])]
    anders = [k for k in aussen if rs.get(k, (0, 0, None))[2:] != rh[k][2:]]
    pruefe(len(rh) > 0 and len(rs) == len(rh) and not anders, "Randkanten von G2 ausser der Nordkante bei Sylt",
           f"{len(aussen) - len(anders)} von {len(aussen)} gleich (Sylt {len(rs)}, Hooge {len(rh)} Kanten)", "alle wie Hooge [G]")
    nord = [k for k in rh if k not in aussen]
    nord_anders = [k for k in nord if rs.get(k, (0, 0, None))[2:] != rh[k][2:]]
    info("Nordkante O 448-462 km (Sylts DGM1 im Stapel)", f"{len(nord) - len(nord_anders)} von {len(nord)} gleich")

    k = ps.get("Kampen")
    if k:
        amp = zahl(k[3])
        pruefe(abs(amp - M2_V10) <= M2_TOLERANZ * M2_V10, "Bezugspegel Kampen, M2 aus EasyGSH gegen v1.0",
               f"{amp:.4f} m gegen {M2_V10} m ({100 * (amp - M2_V10) / M2_V10:+.1f} %); Mittelwasser {k[2]} m NHN, Phase {k[4]} Grad, Abstand {k[5]} m",
               f"+- {100 * M2_TOLERANZ:.0f} % [G]")
    else:
        pruefe(False, "Bezugspegel Kampen in vorgabe.txt", "fehlt", "da")
    a, b = ps.get("Hoernum"), ph.get("Hoernum")
    pruefe(a is not None and b is not None and a[2:] == b[2:], "Pegel Hoernum in vorgabe.txt",
           (" ".join(a[2:]) if a else "fehlt") + " gegen Hooge " + (" ".join(b[2:]) if b else "fehlt"), "wie Hooge [G]")
    li = ps.get("List")
    info("Pegel List (EasyGSH): Mittelwasser, M2, Phase, Abstand", " ".join(li[2:]) if li else "fehlt")

    # ---------------------------------------------------------------- Pegel (PEGELONLINE)
    ds, dh = os.path.join(s, "pegel"), os.path.join(h, "pegel")
    reihen = sorted(n for n in os.listdir(dh) if n.endswith(".f32")) if os.path.isdir(dh) else []
    gl = sum(1 for n in reihen if sha(os.path.join(ds, n)) == sha(os.path.join(dh, n)))
    pruefe(len(reihen) > 0 and gl == len(reihen), "Reihen der Pegel (pegel/*.f32)", f"{gl} von {len(reihen)} gleich", "alle wie Hooge [G]")
    inhalt = lambda p: [z for z in zeilen(p) if z and not z.startswith("#") and not z.startswith("quelle")]
    zs, zh = inhalt(os.path.join(ds, "pegel.txt")), inhalt(os.path.join(dh, "pegel.txt"))
    pruefe(len(zh) > 0 and zs == zh, "Kennwerte und Analyse (pegel/pegel.txt ohne Kopf)", f"{len(zs)} gegen {len(zh)} Zeilen, " +
           ("gleich" if zs == zh else f"{sum(1 for x, y in zip(zs, zh) if x != y)} verschieden"), "wie Hooge [G]")
    for z in zs:
        w = z.split("\t")
        if len(w) >= 4 and w[0] in ("tide", "kennwert") and w[1] in ("LIST_AUF_SYLT", "HÖRNUM") and w[2] in ("M2", "MThw", "MTnw"):
            info(f"PEGELONLINE {w[1]} {w[2]}", w[3] + " m")

    # ---------------------------------------------------------------- Antrieb: Juli 2026 in antrieb/
    an = os.path.join(s, "antrieb")
    for name, txt in (("Wind und Druck", "era5.txt"), ("Seegang", "seegang.txt"), ("Luft", "luft.txt"), ("Boee", "boee.txt")):
        z = kopf(os.path.join(an, txt), "zeit")
        pruefe(z is not None and z.split()[:3] == ["2026-07-01T00:00:00Z", "3600", "744"], f"{name} 07/2026 (antrieb/{txt})",
               z or "fehlt", "ab 01.07.2026 stuendlich, 744 Stunden [G]")
    g = kopf(os.path.join(an, "era5.txt"), "groessen") or ""
    pruefe(all(x in g.split() for x in ("u10", "v10", "msl", "iews", "inss", "charnock")), "Groessen in antrieb/era5.txt", g or "fehlt",
           "u10 v10 msl iews inss charnock")
    r = (kopf(os.path.join(an, "era5.txt"), "raster") or "").split()
    if len(r) == 6 and os.path.isfile(os.path.join(an, "era5.f32")):
        l0, b0, dl, db, nx, ny = float(r[0]), float(r[1]), float(r[2]), float(r[3]), int(r[4]), int(r[5])
        w = f32(os.path.join(an, "era5.f32"))
        ng, npkt = len(g.split()), nx * ny
        nan = sum(1 for t in range(744) for q in range(3) for x in w[(t * ng + q) * npkt:(t * ng + q + 1) * npkt] if x != x)
        pruefe(nan == 0 and len(w) == 744 * ng * npkt, "u10, v10, msl ohne Luecke", f"{nan} NaN in {744 * 3 * npkt} Werten", "keine [G]")
        i, j = round((8.25 - l0) / dl), round((54.95 - b0) / db)       # naechster Punkt vor Kampen
        for tag, std in ((20, 18), (20, 20)):
            t = (tag - 1) * 24 + std
            u, v, p = (w[(t * ng + q) * npkt + j * nx + i] for q in range(3))
            info(f"ERA5 vor Kampen ({l0 + i * dl:.2f} O, {b0 + j * db:.2f} N), {tag:02d}.07.2026 {std:02d} UTC",
                 f"Wind {math.hypot(u, v):.1f} m/s aus {(math.degrees(math.atan2(-u, -v)) + 360) % 360:.0f} Grad, Druck {p / 100:.1f} hPa")

    # ---------------------------------------------------------------- Zeitraeume
    for z, datei in (("202610", "era5.f32"), ("202610", "seegang.f32"), ("202610", "luft.f32"),
                     ("201312", "era5.f32"), ("201312", "seegang.f32")):
        hp = os.path.join(h, "antrieb", datei) if z == "202610" else os.path.join(h, "antrieb", z, datei)
        gleich(os.path.join(an, z, datei), hp, f"antrieb/{z}/{datei}")
    for z, beginn in (("201312", "2013-12-01T00:00:00Z"), ("202610", "2026-10-01T00:00:00Z")):
        for txt in ("luft.txt", "boee.txt"):
            zz = kopf(os.path.join(an, z, txt), "zeit")
            pruefe(zz is not None and zz.split()[:3] == [beginn, "3600", "744"], f"antrieb/{z}/{txt}", zz or "fehlt", f"ab {beginn[:10]}, 744 Stunden [G]")

    # ---------------------------------------------------------------- Wind
    for st in ("List", "Helgoland"):
        gleich(os.path.join(s, "wind", st + ".csv"), os.path.join(h, "wind", st + ".csv"), f"Wind {st} (wind/{st}.csv)")
    juli = sum(1 for z in zeilen(os.path.join(s, "wind", "List.csv")) if z.startswith("2026-07"))
    info("Wind List im Juli 2026", f"{juli} Zehnminutenwerte (voll: 4464)")

    # ---------------------------------------------------------------- Sediment
    sd = os.path.join(s, "sediment")
    t = zeilen(os.path.join(sd, "sediment.txt"))
    r = (kopf(os.path.join(sd, "sediment.txt"), "raster") or "").split()
    for z in t:
        if z.startswith("# d50:") or z.startswith("# fest:"):
            info("sediment.txt", z[2:])
    if len(r) != 5:
        pruefe(False, "Sediment", "sediment/sediment.txt fehlt oder ohne Raster", "da")
    else:
        x0, y0, ze, nx, ny = float(r[0]), float(r[1]), float(r[2]), int(r[3]), int(r[4])
        pruefe(x0 <= 448000 and y0 <= 6080000 and x0 + nx * ze >= 462000 and y0 + ny * ze >= 6097000, "Sediment deckt G3",
               f"O {x0:.0f}-{x0 + nx * ze:.0f}, N {y0:.0f}-{y0 + ny * ze:.0f}, {nx} x {ny} zu {ze:.0f} m", "448-462 x 6080-6097 km")
        q = [z for z in t if z.startswith("# d50:")]
        if q:
            w = q[0].split()
            anteil = int(w[2]) / int(w[4])
            pruefe(anteil >= QUELLE_MIN, "d50 aus der Quelle", f"{w[2]} von {w[4]} Pixeln ({100 * anteil:.0f} %)", f">= {100 * QUELLE_MIN:.0f} % [G]")
        d50, fest = f32(os.path.join(sd, "d50.f32")), f32(os.path.join(sd, "fest.f32"))
        vor = sorted(d50[j * nx + i] for j in range(ny) for i in range(nx)
                     if KLIFF_VOR[0] <= x0 + (i + 0.5) * ze <= KLIFF_VOR[1] and KLIFF_VOR[2] <= y0 + (j + 0.5) * ze <= KLIFF_VOR[3])
        med = vor[len(vor) // 2] if vor else float("nan")
        pruefe(D50_GRENZEN[0] <= med <= D50_GRENZEN[1], "d50 vor dem Kliff (O 455,0-456,3, N 6088-6091 km), Median",
               f"{med * 1e3:.3f} mm ueber {len(vor)} Pixel", f"{D50_GRENZEN[0] * 1e3:.1f}-{D50_GRENZEN[1] * 1e3:.1f} mm [G]")
        # reine Pixel nach der Stufe 10 m der Rauheit: fest wie gesetzt?
        r10 = os.path.join(s, "rauheit", "10m")
        kacheln = {}
        for n in os.listdir(r10) if os.path.isdir(r10) else []:
            if n.endswith(".r32"):
                e, nn = n[1:-4].split("_N")
                kacheln[(int(e) + 5, int(nn) + 5)] = os.path.join(r10, n)     # erste Zellmitte (Name: Ecke 5 m davor)
        cache = {}

        def klasse(x, y):
            for (e, nn), p in kacheln.items():
                if e - 5 <= x < e + 9995 and nn - 5 <= y < nn + 9995:
                    if p not in cache:
                        cache[p] = f32(p)
                    c, rr = int((x - e + 5) // 10), 999 - int((y - nn + 5) // 10)       # Zelle, in der der Punkt liegt
                    if 0 <= c < 1000 and 0 <= rr < 1000:
                        v = cache[p][rr * 1000 + c]
                        return None if v != v else int(round(v))
            return None
        soll = {10: True, 12: True, 13: True, 9: False, 2: False, 11: False}
        namen = {10: "Heide", 12: "Wiese", 13: "Gehoelz", 9: "Duene", 2: "Sand", 11: "Kliff"}
        zaehl = {c: [0, 0] for c in soll}
        for j in range(ny):
            for i in range(nx):
                xa, ya = x0 + i * ze, y0 + j * ze
                if not (448000 <= xa < 462000 and 6080000 <= ya < 6097000):
                    continue
                kl = [klasse(xa + 5 + 10 * a, ya + 5 + 10 * b) for b in range(10) for a in range(10)]
                for c in soll:
                    if kl.count(c) >= 90:
                        zaehl[c][0] += 1
                        f = fest[j * nx + i]
                        zaehl[c][1] += 1 if (f >= 0.895 if soll[c] else f <= 0.105) else 0     # 0,9 als float32 liegt knapp darunter
        rein = sum(v[0] for v in zaehl.values())
        treffer = sum(v[1] for v in zaehl.values())
        pruefe(rein > 0 and treffer >= FEST_TREFFER * rein, "fester Boden nach sediment.fest (reine Pixel, >= 90 % einer Klasse)",
               f"{treffer} von {rein} wie gesetzt; " + ", ".join(f"{namen[c]} {'fest' if soll[c] else 'lose'} {v[1]}/{v[0]}" for c, v in zaehl.items()),
               f">= {100 * FEST_TREFFER:.0f} % [G]")

    print(f"{steine} Pruefsteine. " + ("Alles in Ordnung." if verstoesse == 0 else f"{verstoesse} Verstoesse."))
    return 0 if verstoesse == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
