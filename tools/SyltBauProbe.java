package com.dan.lauf;

import com.dan.core.gpu.Geraet;
import com.dan.core.gpu.Konto;
import com.dan.core.raum.Blick;

import java.io.File;
import java.nio.file.Path;
import java.util.List;
import java.util.Locale;

/** Sylt U5b-2: der Bau der Fläche wie in der Anwendung (mit Takt), Bericht und Höhen der Clipmap je Stufe. */
public final class SyltBauProbe {
    public static void main(String[] a) throws Exception {
        Geraet g = new Geraet();
        Konto k = g.konto("probe", 2L << 30);
        Blick b = new Blick();
        b.ost = Double.parseDouble(a[2]);
        b.nord = Double.parseDouble(a[3]);
        b.richtung = Double.parseDouble(a[4]);
        double t = Double.parseDouble(a[5]);
        double[] fein = a.length > 7 ? new double[] {Double.parseDouble(a[6]), Double.parseDouble(a[7])} : null;
        boolean mitTakt = !"ohne".equals(System.getProperty("takt"));
        long t0 = System.nanoTime();
        Seegangsflaeche f = Seegangsflaeche.baue(g, k, new File(a[0]), Path.of(a[1]), List.of(), b, t, fein, mitTakt ? an -> { while (!an.weiter(8)) { } } : null);
        System.out.printf(Locale.GERMAN, "Bau in %.1f s: %s%n", (System.nanoTime() - t0) * 1e-9, f.bericht);
        f.karte.zeit(t);
        f.karte.stufen(b.ost, b.nord, null);
        int n = f.karte.n;
        for (int l = 0; l < f.karte.stufen; l++) {
            float[] v = f.karte.verschiebung(l);
            double s = 0, q = 0, mx = -1e9, mn = 1e9;
            for (int i = 0; i < n * n; i++) { double e = v[4 * i + 2]; s += e; q += e * e; mx = Math.max(mx, e); mn = Math.min(mn, e); }
            double m = s / (n * n);
            System.out.printf(Locale.GERMAN, "  Stufe %d: 4σ η %.4f m, Kamm %.4f, Tal %.4f%n", l, 4 * Math.sqrt(Math.max(0, q / (n * n) - m * m)), mx, mn);
        }
        f.close();
        System.exit(0);
    }
}
