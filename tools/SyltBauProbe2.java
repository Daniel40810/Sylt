package com.dan.lauf;

import com.dan.core.gpu.Geraet;
import com.dan.core.gpu.Konto;
import com.dan.core.raum.Blick;

import java.io.File;
import java.nio.file.Path;
import java.util.List;
import java.util.Locale;

/** Sylt U5b-2: die Höhen der Clipmap je Stufe zu späteren Zeiten und mit dem Gewicht des Nahfelds (wie die Anwendung nach dem Einsetzen). */
public final class SyltBauProbe2 {
    public static void main(String[] a) throws Exception {
        Geraet g = new Geraet();
        Konto k = g.konto("probe", 2L << 30);
        Blick b = new Blick();
        b.ost = Double.parseDouble(a[2]);
        b.nord = Double.parseDouble(a[3]);
        b.richtung = Double.parseDouble(a[4]);
        double t = Double.parseDouble(a[5]);
        Seegangsflaeche f = Seegangsflaeche.baue(g, k, new File(a[0]), Path.of(a[1]), List.of(), b, t, null, an -> { while (!an.weiter(8)) { } });
        System.out.println(f.bericht);
        for (float nah : new float[] {1f, 0.5f, 0f})
            for (double dt : new double[] {0, 9, 60, 600}) {
                f.karte.nahGewicht = nah;
                f.karte.zeit(t + dt);
                f.karte.stufen(b.ost, b.nord, null);
                StringBuilder sb = new StringBuilder(String.format(Locale.GERMAN, "nah %.1f, t + %3.0f s:", nah, dt));
                int n = f.karte.n;
                for (int l = 0; l < f.karte.stufen; l++) {
                    float[] v = f.karte.verschiebung(l);
                    double s = 0, q = 0, mx = -1e9, mn = 1e9;
                    for (int i = 0; i < n * n; i++) { double e = v[4 * i + 2]; s += e; q += e * e; mx = Math.max(mx, e); mn = Math.min(mn, e); }
                    double m = s / (n * n);
                    sb.append(String.format(Locale.GERMAN, "  %d: %.2f (%+.2f %+.2f)", l, 4 * Math.sqrt(Math.max(0, q / (n * n) - m * m)), mx, mn));
                }
                System.out.println(sb);
            }
        f.close();
        System.exit(0);
    }
}
