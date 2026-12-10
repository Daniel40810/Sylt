package com.dan.lauf;

import com.dan.core.szene.Oberflaeche;
import com.dan.core.szene.Phasenfeld;
import com.dan.core.szene.Profilpuffer;
import com.dan.core.szene.Reflexion;
import com.dan.physics.waves.nah.Nahfeld;

import java.io.File;
import java.nio.file.Path;
import java.util.Locale;

/**
 * Sylt Werkbuch 2, U5b-2 (Prüfwerkzeug, nur Prozessor): baut die Fläche des Seegangs wie {@link Seegangsflaeche#baue},
 * aber mit dem Anlauf der Referenz statt der Karte, und misst an Orten längs des Blicks, was die Fläche trägt:
 * Hs des Nahfelds, Hs aus m0 der Oberfläche, 4 σ der gezeichneten Höhe über 600 s, höchster Kamm, tiefstes Tal.
 * Aufruf: gebiet archiv ost nord richtung t [feinOst feinNord]
 */
public final class SyltSeeMass {
    public static void main(String[] a) throws Exception {
        File gebiet = new File(a[0]);
        Path archiv = Path.of(a[1]);
        double ost = Double.parseDouble(a[2]), nord = Double.parseDouble(a[3]), richtung = Double.parseDouble(a[4]), t = Double.parseDouble(a[5]);
        double r = Math.toRadians(richtung), ex = Math.sin(r), ey = Math.cos(r);
        double fo = a.length > 7 ? Double.parseDouble(a[6]) : ost + 300 * ex, fn = a.length > 7 ? Double.parseDouble(a[7]) : nord + 300 * ey;
        long t0 = System.nanoTime();
        Nahfeld grob, nf;
        int[] runden = new int[2];
        double tBau, tAnG, tAnF;
        try (Nahfeldquelle q = new Nahfeldquelle(gebiet, archiv)) {
            long a0 = System.nanoTime();
            grob = q.baue(Nahfeldquelle.GROB, ost + Seegangsflaeche.VOR_GROB * ex, nord + Seegangsflaeche.VOR_GROB * ey, t);
            Nahfeld.Ziel zg = q.ziel(grob, t);
            Nahfeldquelle.Stufe sf = Nahfeldquelle.FEIN;
            double halb = 0.5 * sf.n() * sf.zelle(), rand = 10 * Nahfeldquelle.GROB.zelle();
            fo = Math.max(grob.x0 + rand + halb, Math.min(grob.x0 + grob.nx * grob.dx - rand - halb, fo));
            fn = Math.max(grob.y0 + rand + halb, Math.min(grob.y0 + grob.ny * grob.dx - rand - halb, fn));
            nf = q.baue(sf, fo, fn, t);
            tBau = (System.nanoTime() - a0) * 1e-9;
            System.out.printf(Locale.GERMAN, "Bau der Nahfelder %.1f s; grob ab (%.0f, %.0f), fein ab (%.0f, %.0f)%n", tBau, grob.x0, grob.y0, nf.x0, nf.y0);
            // Ziel an Orten längs des Blicks: was G3w vorgibt
            double[] e = new double[grob.nb * grob.nd];
            for (double s : new double[] {100, 200, 300, 400, 600, 900, 1500, 2500}) {
                zg.varianz(ost + s * ex, nord + s * ey, e);
                double m = 0;
                for (double v : e) m += v;
                System.out.printf(Locale.GERMAN, "  Ziel (G3w) %5.0f m vor dem Auge: Hs %.2f m%n", s, 4 * Math.sqrt(m));
            }
            long a1 = System.nanoTime();
            grob.rand = grob.randAus(zg);
            if (System.getProperty("start", "null").equals("ziel")) grob.setze(zg);      // Versuch: Anfang aus dem Spektrum von G3w
            if (System.getProperty("anlauf", "prozessor").equals("karte")) runden[0] = anlaufKarte("grob", grob, grob.randVarianz(zg));
            else runden[0] = grob.anlauf(3000, 1e-5, 600);
            tAnG = (System.nanoTime() - a1) * 1e-9;
            if (System.getProperty("nurgrob") != null && !System.getProperty("nurgrob").equals("fein")) { System.out.printf(Locale.GERMAN, "Anlauf grob: %d Runden in %.1f s%n", runden[0], tAnG); return; }
            System.out.printf(Locale.GERMAN, "Anlauf grob: %d Runden in %.1f s (Prozessor, Referenz)%n", runden[0], tAnG);
            long a2 = System.nanoTime();
            nf.rand = Nahfeld.schachtel(grob, nf);
            if (System.getProperty("start", "null").equals("ziel")) {                  // Versuch: Anfang aus dem angelaufenen groben
                final Nahfeld gq = grob;
                nf.setze((x, y, ez) -> { double[] v = gq.varianzBei(x, y); System.arraycopy(v, 0, ez, 0, ez.length); });
            }
            if (System.getProperty("anlauf", "prozessor").equals("karte")) runden[1] = anlaufKarte("fein", nf, nf.randVarianz());
            else runden[1] = nf.anlauf(3000, 1e-5, 600);
            tAnF = (System.nanoTime() - a2) * 1e-9;
            if ("fein".equals(System.getProperty("nurgrob"))) { System.out.printf(Locale.GERMAN, "Anlauf grob %d Runden in %.1f s, fein %d Runden in %.1f s%n", runden[0], tAnG, runden[1], tAnF); return; }
            System.out.printf(Locale.GERMAN, "Anlauf fein: %d Runden in %.1f s%n", runden[1], tAnF);
        }
        double[] om = grob.omega.clone();
        double[] ri = Phasenfeld.richtungen(grob.nb, grob.nd);
        Oberflaeche.Stufe sg = Seegangsflaeche.stufe("grob", grob);
        long r0 = System.nanoTime();
        Reflexion rf = Seegangsflaeche.REFLEXION ? Reflexion.partner(sg, Seegangsflaeche.geometrie("fein", nf)) : Reflexion.keine(grob.nb, grob.nd);
        rf.richtungen(ri);
        double tRef = (System.nanoTime() - r0) * 1e-9;
        double ox = Math.floor((grob.x0 + 0.5 * grob.nx * grob.dx) / 100) * 100, oy = Math.floor((grob.y0 + 0.5 * grob.ny * grob.dx) / 100) * 100;
        long q0 = System.nanoTime();
        Phasenfeld pg = Phasenfeld.rechne(sg.nx, sg.ny, sg.dx, sg.x0, sg.y0, sg.h, grob.u, grob.v, om, ri, grob.nd, ox, oy, null, t, sg.e);
        double tPg = (System.nanoTime() - q0) * 1e-9;
        long w0 = System.nanoTime();
        rf.wand(sg, pg, false);
        double tWg = (System.nanoTime() - w0) * 1e-9;
        sg.phasen(pg, pg);
        int nb = grob.nb, nd = grob.nd;
        double[] unten = new double[nb], oben = new double[nb];
        double w = Math.sqrt(grob.stufe);
        for (int i = 0; i < nb; i++) { unten[i] = om[i] / w; oben[i] = om[i] * w; }
        Profilpuffer pp = new Profilpuffer(om, unten, oben, nd, 0x5EE6A3L, false);
        rf.teilen(pp);
        Oberflaeche.Stufe sfz = Seegangsflaeche.stufe("fein", nf);
        long q1 = System.nanoTime();
        Phasenfeld pf = Phasenfeld.rechne(sfz.nx, sfz.ny, sfz.dx, sfz.x0, sfz.y0, sfz.h, nf.u, nf.v, om, ri, nd, ox, oy, pg, t, sfz.e);
        double tPf = (System.nanoTime() - q1) * 1e-9;
        long w1 = System.nanoTime();
        rf.wand(sfz, pf, true);
        double tWf = (System.nanoTime() - w1) * 1e-9;
        sfz.phasen(pf, pf);
        Oberflaeche o = new Oberflaeche(pp, nd);
        o.grob = sg;
        o.fein = sfz;
        long v0 = System.nanoTime();
        o.vorbereiten();
        double tVor = (System.nanoTime() - v0) * 1e-9;
        System.out.printf(Locale.GERMAN, "Prozessor (%d Fäden im gemeinsamen Becken): Reflexion %.2f s, Phasenfeld grob %.2f s, Wand grob %.2f s, Phasenfeld fein %.2f s, Wand fein %.2f s, vorbereiten %.2f s; gesamt %.1f s%n",
                java.util.concurrent.ForkJoinPool.commonPool().getParallelism(), tRef, tPg, tWg, tPf, tWf, tVor, (System.nanoTime() - t0) * 1e-9);
        int akt = 0;
        boolean[] ak = o.aktiv;
        if (ak != null) for (boolean b : ak) if (b) akt++;
        System.out.printf(Locale.GERMAN, "Stützstellen aktiv: %d von %d; Bänder (s): %s%n", akt, nb * nd, perioden(om));
        // Messung längs des Blicks
        System.out.println("   s (m)     Ost    Nord  Tiefe  Hs Nahfeld  Hs aus m0  4σ η (600 s)  Kamm   Tal  gezeichnet 4σ  w fein/grob/fern");
        Oberflaeche.Punkt p = new Oberflaeche.Punkt();
        double mr = Math.toRadians(Double.parseDouble(System.getProperty("messrichtung", a[4]))), mex = Math.sin(mr), mey = Math.cos(mr);
        for (double s : new double[] {20, 50, 100, 150, 200, 250, 300, 350, 400, 500, 600, 800, 1000, 1500, 2000, 2500}) {
            double x = ost + s * mex, y = nord + s * mey;
            double sum = 0, sq = 0, mx = -1e9, mn = 1e9, m0 = 0, gez = 0, tiefe = 0;
            int n = 0;
            double wf = 0, wg = 0, wfe = 0;
            for (double tt = t; tt < t + Double.parseDouble(System.getProperty("dauer", "600")); tt += 0.5) {
                double eta = o.euler(x, y, tt, p);
                if (!Double.isFinite(eta)) continue;
                sum += eta; sq += eta * eta; mx = Math.max(mx, eta); mn = Math.min(mn, eta);
                m0 += p.m0; gez += p.gezeichnet; tiefe = p.tiefe;
                wf = p.wFein; wg = p.wGrob; wfe = p.wFern;
                n++;
            }
            double mean = n > 0 ? sum / n : Double.NaN, var = n > 0 ? sq / n - mean * mean : Double.NaN;
            System.out.printf(Locale.GERMAN, "%8.0f %7.0f %7.0f %6.2f %10.2f %10.2f %12.2f %6.2f %5.2f %12.2f   %.2f/%.2f/%.2f%n",
                    s, x, y, tiefe, hsNah(grob, nf, x, y), 4 * Math.sqrt(m0 / Math.max(1, n)), 4 * Math.sqrt(Math.max(0, var)), mx, mn, 4 * Math.sqrt(gez / Math.max(1, n)), wf, wg, wfe);
        }
        if (System.getProperty("karte") != null) {
            String[] f = System.getProperty("karte").split(",");
            karte(o, ost, nord, t, Double.parseDouble(f[0]), Double.parseDouble(f[1]), Math.toRadians(Double.parseDouble(f[2])));
        }
    }

    /** Die Clipmap auf der Karte (wie in der Anwendung: 8 Stufen, 128 Stellen, 0,25 m) gegen die Referenz. */
    static void karte(Oberflaeche o, double ost, double nord, double t, double fernHs, double fernTp, double fernRichtung) {
        o.fernfeld = (x, y) -> new double[] {fernHs, fernTp, fernRichtung};
        com.dan.render.seegang.SeegangKarte k = com.dan.render.seegang.SeegangKarte.mitGeraet(o, Seegangsflaeche.STUFEN, Seegangsflaeche.N, Seegangsflaeche.D0);
        try {
            k.bezug(Math.floor(ost / 64) * 64, Math.floor(nord / 64) * 64);
            k.fernOst = ost;
            k.fernNord = nord;
            k.eingaben();
            int n = k.n, st = k.stufen;
            System.out.printf(Locale.GERMAN, "Karte: %d Stufen zu %d Stellen, %d Stützstellen aktiv%n", st, n, k.aktivZahl());
            double[] sum = new double[st], sq = new double[st], mx = new double[st], mn = new double[st], rs = new double[st], rq = new double[st], ab = new double[st], gz = new double[st];
            long[] zahl = new long[st];
            java.util.Arrays.fill(mx, -1e9);
            java.util.Arrays.fill(mn, 1e9);
            Oberflaeche.Punkt p = new Oberflaeche.Punkt();
            int zeiten = 6;
            for (int z = 0; z < zeiten; z++) {
                double tt = t + 37.0 * z;
                long a0 = System.nanoTime();
                k.zeit(tt);
                k.stufen(ost, nord, null);
                double ms = (System.nanoTime() - a0) / 1e6;
                for (int l = 0; l < st; l++) {
                    float[] v = k.verschiebung(l), au = k.aufgeloest(l);
                    double alt = o.aufloesung;
                    o.aufloesung = k.abstand(l);
                    for (int j = 2; j < n - 2; j += 5)
                        for (int i = 2; i < n - 2; i += 5) {
                            double eta = v[4 * (j * n + i) + 2];
                            if (!Double.isFinite(eta)) continue;
                            sum[l] += eta; sq[l] += eta * eta; mx[l] = Math.max(mx[l], eta); mn[l] = Math.min(mn[l], eta);
                            gz[l] += au[2 * (j * n + i) + 1];
                            double[] xy = k.ort(l, i, j);
                            o.punkt(xy[0], xy[1], tt, p, k.nah(l, i, j));
                            rs[l] += p.eta; rq[l] += p.eta * p.eta;
                            ab[l] = Math.max(ab[l], Math.abs(p.eta - eta));
                            zahl[l]++;
                        }
                    o.aufloesung = alt;
                }
                if (z == 0) System.out.printf(Locale.GERMAN, "  erstes Bild der Clipmap in %.0f ms (Software)%n", ms);
            }
            System.out.println("  Stufe  Abstand  Seite   Karte 4σ η   Kamm    Tal   Referenz 4σ η  größte Abweichung  gezeichnet 4σ (Karte)");
            for (int l = 0; l < st; l++) {
                double m = sum[l] / zahl[l], var = sq[l] / zahl[l] - m * m, rm = rs[l] / zahl[l], rv = rq[l] / zahl[l] - rm * rm;
                System.out.printf(Locale.GERMAN, "  %5d %7.2f m %5.0f m %10.2f %7.2f %6.2f %12.2f %16.3f %14.2f%n", l, k.abstand(l), k.abstand(l) * n, 4 * Math.sqrt(Math.max(0, var)), mx[l], mn[l],
                        4 * Math.sqrt(Math.max(0, rv)), ab[l], 4 * Math.sqrt(gz[l] / zahl[l]));
            }
        } finally {
            k.close();
        }
    }

    /**
     * Der Anlauf auf der Karte wie in der Anwendung (Stücke zu einer Runde), mit dem Gang alle 16 Runden: größte Änderung von
     * Hs einer Zelle seit der letzten Prüfung gegen die Grenze (Toleranz × 16 × größtes Hs), wo sie liegt, und wie viele
     * Zellen über der Grenze sind. -Drunden=n: höchstens so viele Runden.
     */
    static int anlaufKarte(String name, Nahfeld n, double[] rand) {
        int hoechstens = Integer.getInteger("runden", 3000);
        double tol = Double.parseDouble(System.getProperty("toleranz", "1e-5"));
        try (com.dan.physics.waves.gpu.NahfeldKarte k = com.dan.physics.waves.gpu.NahfeldKarte.mitGeraet(n)) {
            k.rand(rand);
            com.dan.physics.waves.gpu.NahfeldKarte.Anlauf a = k.anlaufInStuecken(hoechstens, tol, 600);
            long t0 = System.nanoTime();
            boolean fertig = false;
            double[] vor = k.hs();
            while (!fertig) {
                fertig = a.weiter(1);
                if (a.runden() % 16 == 0 || fertig) {
                    double[] h = k.hs();
                    double mx = 0, sum = 0, gr = 0;
                    int nan = 0, wo = -1, ueber = 0;
                    for (double v : h) { if (!Double.isFinite(v)) { nan++; continue; } mx = Math.max(mx, v); sum += v; }
                    double grenze = tol * 16 * Math.max(1e-9, mx);
                    for (int c = 0; c < h.length; c++) {
                        double d = Math.abs(h[c] - vor[c]);
                        if (d > gr) { gr = d; wo = c; }
                        if (d > grenze) ueber++;
                    }
                    vor = h;
                    System.out.printf(Locale.GERMAN, "  Karte %s: Runde %4d, Hs größtes %.3f m, Mittel %.3f m; größte Änderung %.5f m (Grenze %.5f m) bei (%.0f, %.0f), Tiefe %.2f m, Hs dort %.3f m; %d Zellen über der Grenze; %.1f s%s%n",
                            name, a.runden(), mx, sum / h.length, gr, grenze, wo >= 0 ? n.x(wo % n.nx) : Double.NaN, wo >= 0 ? n.y(wo / n.nx) : Double.NaN, wo >= 0 ? n.tiefe(wo) : Double.NaN,
                            wo >= 0 ? h[wo] : Double.NaN, ueber, (System.nanoTime() - t0) * 1e-9, fertig ? " – fertig" : "");
                }
            }
            k.runter();
            return a.runden();
        }
    }

    static String perioden(double[] om) {
        StringBuilder sb = new StringBuilder();
        for (double o : om) sb.append(String.format(Locale.GERMAN, "%.1f ", 2 * Math.PI / o));
        return sb.toString().trim();
    }

    static double hsNah(Nahfeld grob, Nahfeld fein, double x, double y) {
        Nahfeld n = x >= fein.x0 && x < fein.x0 + fein.nx * fein.dx && y >= fein.y0 && y < fein.y0 + fein.ny * fein.dx ? fein : grob;
        int i = (int) Math.floor((x - n.x0) / n.dx), j = (int) Math.floor((y - n.y0) / n.dx);
        if (i < 0 || j < 0 || i >= n.nx || j >= n.ny) return Double.NaN;
        return n.hs(j * n.nx + i);
    }
}
