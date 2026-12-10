import com.dan.core.gitter.Gebiet;
import com.dan.core.pruef.Pegel;
import com.dan.lauf.Archivquelle;
import com.dan.lauf.Lauf;
import com.dan.lauf.Pegelreihe;
import com.dan.tide.Tide;

import java.io.File;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Sylt 2, U4 (Sylt Werkbuch 2, Abschnitt 9, U4; F49 A bis F53 A): ein Lauf mit Archiv und seine Prüfung an Sylts Pegeln.
 * <pre>
 * java --enable-native-access=ALL-UNNAMED -Xmx16g -cp tools\klassen;lib\Renderer.jar U4Lauf --art sommer|oktober|xaver
 *      --gebiet daten\gebiet --archiv daten\_u4\archiv_sommer --start 2026-07-18T12:00:00Z --ab 2026-07-20T12:00:00Z
 *      --ende 2026-07-21T00:00:00Z [--fenster3 250,200,400,500] [--neu] [--nur-pruefung] [--prozessor]
 * </pre>
 * Rechnen (F50 A, F51 A): Kette G0 | G1 | G2 G3 auf der Karte, G3 als Fenster um Kampen, Tide (EOT20, Anlauf 3 h), Wind und
 * Druck aus ERA5 (Charnock), Seegang auf G2w und G3w ab 12 h vor dem Ablegen, ohne Sediment. Abgelegt ab --ab bis --ende
 * (G2, G3, Seegang). Liegt das Archiv schon (G3\lauf.txt), wird nur geprüft.
 * <p>
 * Prüfen (Grenzen vor dem Lauf gesetzt, [G]): Pegel Kampen (G3, tiefste Zelle in 300 m), List und Hörnum (G2, in 1000 m)
 * aus dem Archiv; gegen die Gezeitentafel von v1.0 (Tide.westerland, Kampen West) und gegen PEGELONLINE (pegel/ des Gebiets:
 * Reihen 12.10.–11.11.2026, Kennwerte und harmonische Vorhersage). Ausgabe in der Form der Prüfprogramme von Sylt; Exit 0
 * ohne Verstöße, 1 mit, 2 Aufruf oder Fehler.
 */
public final class U4Lauf {
    static int steine, verstoesse;
    // Grenzen [G]
    static final double HUB_TOL = 0.25, HW_ZEIT_MIN = 60, RMSE_MAX = 0.30, SCHEITEL_OKT = 0.40, SCHEITEL_XAVER = 0.50;
    static final double LIST_XAVER = 3.596, HOERNUM_XAVER = 3.553;     // HThw 2011–2020 aus PEGELONLINE, beide am 06.12.2013 (m NHN)
    static final double[] KAMPEN = {456300, 6089500, 300}, LIST = {464219, 6096776, 1000}, HOERNUM = {454698, 6068100, 1000};

    static String f(String s, Object... a) { return String.format(Locale.GERMAN, s, a); }

    static void pruefe(boolean ok, String was, String wert, String grenze) {
        steine++;
        if (!ok) verstoesse++;
        System.out.println((ok ? "  ok     " : "  FEHLT  ") + was + ": " + wert + "  [" + grenze + "]");
    }

    static void info(String was, String wert) { System.out.println("  info   " + was + ": " + wert); }

    public static void main(String[] args) {
        String art = null, gebiet = null, archiv = null, start = null, ab = null, ende = null, f3 = "250,200,400,500";
        boolean neu = false, nurPruefung = false, prozessor = false;
        for (int i = 0; i < args.length; i++) {
            switch (args[i]) {
                case "--art" -> art = args[++i];
                case "--gebiet" -> gebiet = args[++i];
                case "--archiv" -> archiv = args[++i];
                case "--start" -> start = args[++i];
                case "--ab" -> ab = args[++i];
                case "--ende" -> ende = args[++i];
                case "--fenster3" -> f3 = args[++i];
                case "--neu" -> neu = true;
                case "--nur-pruefung" -> nurPruefung = true;
                case "--prozessor" -> prozessor = true;
                default -> { System.out.println("U4Lauf: unbekannt " + args[i]); System.exit(2); }
            }
        }
        if (art == null || gebiet == null || archiv == null || start == null || ab == null || ende == null) {
            System.out.println("U4Lauf --art sommer|oktober|xaver --gebiet <g> --archiv <a> --start <t> --ab <t> --ende <t> [--fenster3 i,j,ni,nj] [--neu] [--nur-pruefung] [--prozessor]");
            System.exit(2);
        }
        File gb = new File(gebiet), ar = new File(archiv);
        try {
            System.out.println("U4Lauf – Sylt 2, U4: Lauf " + art + ", Archiv " + ar.getAbsolutePath());
            boolean liegt = new File(ar, "G3" + File.separator + "lauf.txt").isFile();
            if (nurPruefung || (liegt && !neu)) info("Lauf", liegt ? "Archiv liegt schon, nur Prüfung" : "nur Prüfung");
            else {
                if (liegt) throw new IllegalStateException(ar + ": dort liegt ein Archiv; bitte erst wegräumen");
                rechne(gb, ar, art, Instant.parse(start), Instant.parse(ab), Instant.parse(ende), Arrays.stream(f3.split(",")).mapToInt(Integer::parseInt).toArray(), prozessor);
            }
            pruefe(gb, ar, art);
        } catch (Throwable e) {
            System.out.println("  FEHLER " + e);
            e.printStackTrace(System.out);
            System.exit(2);
        }
        System.out.println(steine + " Pruefsteine. " + (verstoesse == 0 ? "Alles in Ordnung." : verstoesse + " Verstoesse."));
        System.exit(verstoesse == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ Rechnen

    static void rechne(File gb, File ar, String art, Instant start, Instant ab, Instant ende, int[] f3, boolean prozessor) throws Exception {
        double dauer = (ende.toEpochMilli() - start.toEpochMilli()) / 1000.0;
        Lauf.Einstellung e = new Lauf.Einstellung();
        e.gebiet = gb;
        e.start = start;
        e.stufen("G0 | G1 | G2 G3");
        e.karte = !prozessor;                                   // --prozessor: die Referenz auf dem Prozessor (Probe ohne Grafikkarte)
        e.fenster3 = f3;
        e.anlauf = 3 * 3600;
        e.archiv = ar;
        e.archivAb = Math.max(0, (ab.toEpochMilli() - start.toEpochMilli()) / 1000.0);
        e.name = "Sylt U4 " + art + " " + start;
        e.seegang = prozessor ? Lauf.Einstellung.Seegang.PROZESSOR : Lauf.Einstellung.Seegang.KARTE;
        e.seegangStuetzen = new int[] {28, 36};
        e.seegangAb = Math.floor(Math.max(0, e.archivAb - 12 * 3600) / e.seegangKopplung) * e.seegangKopplung;
        long n0 = System.nanoTime();
        try (Lauf l = Lauf.bauen(e)) {
            info("Lauf", l + f("; Aufbau %.1f s", (System.nanoTime() - n0) / 1e9));
            info("Hinweise beim Verdrahten", l.hinweise.isEmpty() ? "keine" : String.join("; ", l.hinweise));
            info("Plan", f("%s bis %s (%.0f h), abgelegt ab %s, Seegang ab %s, Fenster G3 %s", start, ende, dauer / 3600, ab, l.zeitpunkt(e.seegangAb), Arrays.toString(f3)));
            long n1 = System.nanoTime();
            for (double t = Math.min(3600, dauer); ; t = Math.min(t + 3600, dauer)) {
                l.bis(t);
                String hs = l.waves == null ? "–" : Arrays.toString(Arrays.stream(l.waves.hsMax()).map(x -> Math.round(x * 100) / 100.0).toArray());
                System.out.println(f("  %s: %.0f min gerechnet; Hs bis %s m", l.zeitpunkt(l.zeit()), (System.nanoTime() - n1) / 6e10, hs));
                if (t >= dauer) break;
            }
            double s = (System.nanoTime() - n1) / 1e9;
            pruefe(l.bus.ausserhalb() == 0, "Lauf: außerhalb der Stände gelesen", String.valueOf(l.bus.ausserhalb()), "0");
            info("Rechenzeit", f("%.1f h Modellzeit in %.1f min; Archiv %d Stände des Wassers, %d des Seegangs, %.0f MB", dauer / 3600, s / 60,
                    l.archiv.staende, l.archiv.seeStaende, l.archiv.bytes / 1e6));
        }
    }

    // ------------------------------------------------------------------ Prüfen

    record Reihe(String name, double[] t, double[] eta, Instant start, List<Pegelreihe.Marke> marken) { }

    static Reihe reihe(Archivquelle q, Gebiet ge, String name, double[] o) {
        Pegelreihe p = Pegelreihe.aus(q, q.start, ge, name, o[0], o[1], o[2]);
        double[] t = p.zeiten(), eta = p.pegel();
        boolean[] nass = p.nassAlle();
        for (int i = 0; i < eta.length; i++) if (!nass[i]) eta[i] = Double.NaN;
        double mn = Double.POSITIVE_INFINITY, mx = Double.NEGATIVE_INFINITY;
        int nn = 0;
        for (double v : eta) if (!Double.isNaN(v)) { mn = Math.min(mn, v); mx = Math.max(mx, v); nn++; }
        info("Pegel " + name, f("%s, Grund %.2f m; %d Stände, %d nass; %.2f bis %.2f m NHN; %d Hoch- und Niedrigwasser", p.gitter.name, p.grund, t.length, nn, mn, mx, p.marken().size()));
        return new Reihe(name, t, eta, q.start, p.marken());
    }

    static double max(double[] a) { double m = Double.NEGATIVE_INFINITY; for (double v : a) if (!Double.isNaN(v)) m = Math.max(m, v); return m; }

    static int argmax(double[] a) { int k = -1; for (int i = 0; i < a.length; i++) if (!Double.isNaN(a[i]) && (k < 0 || a[i] > a[k])) k = i; return k; }

    static Instant zeit(Reihe r, int i) { return r.start.plusMillis(Math.round(r.t[i] * 1000)); }

    static Pegel pegel(Map<String, Pegel> m, String teil) {
        for (Map.Entry<String, Pegel> x : m.entrySet()) if (x.getKey().toUpperCase(Locale.ROOT).contains(teil)) return x.getValue();
        return null;
    }

    static void pruefe(File gb, File ar, String art) throws Exception {
        Gebiet ge;
        try {
            ge = Gebiet.lies(gb);
        } catch (Exception x) {
            ge = null;
            info("Gebiet", "nicht lesbar (" + x.getMessage() + "): je Pegel gilt die Zelle am Ort statt der tiefsten im Umkreis");
        }
        Map<String, Pegel> po = Pegel.lies(gb);
        Pegel pList = pegel(po, "LIST"), pHoe = pegel(po, "RNUM");
        Tide tafel = Tide.westerland();
        try (Archivquelle q = new Archivquelle(ar.toPath())) {
            double[] z = q.zeiten();
            info("Archiv", f("%d Stände, %s bis %s; %s", q.staende(), q.start.plusMillis(Math.round(z[0] * 1000)), q.start.plusMillis(Math.round(z[z.length - 1] * 1000)), q.kopf.antrieb));
            Reihe k = reihe(q, ge, "Kampen", KAMPEN), l = reihe(q, ge, "List", LIST), h = reihe(q, ge, "Hörnum", HOERNUM);
            // Windstau: gegen die Tafel von v1.0 (Kampen) und gegen die harmonische Vorhersage von PEGELONLINE (List, Hörnum)
            double[] stauK = new double[k.t.length];
            for (int i = 0; i < stauK.length; i++) stauK[i] = k.eta[i] - tafel.astronomical(zeit(k, i).toEpochMilli() / 3.6e6);
            info("Kampen gegen die Tafel von v1.0", f("Stau bis %+.2f m, im Mittel %+.2f m", max(stauK), mittel(stauK)));
            if (pList != null && pHoe != null) for (Object[] x : new Object[][] {{l, pList}, {h, pHoe}}) {
                Reihe r = (Reihe) x[0];
                Pegel p = (Pegel) x[1];
                double[] st = new double[r.t.length];
                for (int i = 0; i < st.length; i++) st[i] = r.eta[i] - p.vorhersage(zeit(r, i));
                info(r.name + " gegen die Vorhersage von PEGELONLINE", f("Stau bis %+.2f m, im Mittel %+.2f m", max(st), mittel(st)));
            }
            switch (art) {
                case "sommer" -> sommer(k, tafel);
                case "oktober" -> oktober(l, h, pList, pHoe);
                case "xaver" -> xaver(k, l, h, stauK);
                default -> throw new IllegalArgumentException("--art " + art);
            }
        }
    }

    static double mittel(double[] a) { double s = 0; int n = 0; for (double v : a) if (!Double.isNaN(v)) { s += v; n++; } return n > 0 ? s / n : Double.NaN; }

    /** Hub als Mittel der Differenzen aufeinanderfolgender Hoch- und Niedrigwasser. */
    static double hub(List<double[]> m) {
        double s = 0;
        int n = 0;
        for (int i = 1; i < m.size(); i++) if (m.get(i)[2] != m.get(i - 1)[2]) { s += Math.abs(m.get(i)[1] - m.get(i - 1)[1]); n++; }
        return n > 0 ? s / n : Double.NaN;
    }

    static void sommer(Reihe k, Tide tafel) {
        List<double[]> mk = new ArrayList<>();          // {Stunden seit 1970, Pegel, 1 Hoch / 0 Niedrig}
        // Hoch- und Niedrigwasser im Archiv: hoechster bzw. tiefster Stand in +- 30 min (U4a: die Marken von Pegelreihe
        // brauchen mehr Rand und verlieren das Niedrigwasser kurz vor dem Ende des 12-h-Archivs)
        int w = 0;
        while (w + 1 < k.t.length && k.t[w + 1] - k.t[0] <= 1800) w++;
        for (int i = Math.max(1, w); i < k.t.length - Math.max(1, w); i++) {
            if (Double.isNaN(k.eta[i])) continue;
            boolean hoch = true, tief = true;
            for (int j = i - Math.max(1, w); j <= i + Math.max(1, w); j++) {
                if (j == i || Double.isNaN(k.eta[j])) continue;
                if (k.eta[j] > k.eta[i] || (j < i && k.eta[j] == k.eta[i])) hoch = false;
                if (k.eta[j] < k.eta[i] || (j < i && k.eta[j] == k.eta[i])) tief = false;
            }
            if (hoch || tief) mk.add(new double[] {k.start.plusMillis(Math.round(k.t[i] * 1000)).toEpochMilli() / 3.6e6, k.eta[i], hoch ? 1 : 0});
        }
        double h0 = k.start.plusMillis(Math.round(k.t[0] * 1000)).toEpochMilli() / 3.6e6, h1 = k.start.plusMillis(Math.round(k.t[k.t.length - 1] * 1000)).toEpochMilli() / 3.6e6;
        List<double[]> mt = new ArrayList<>();
        double dt = 1 / 60.0;
        for (double x = h0 + dt; x < h1 - dt; x += dt) {
            double a = tafel.astronomical(x - dt), b = tafel.astronomical(x), c = tafel.astronomical(x + dt);
            if (b > a && b >= c) mt.add(new double[] {x, b, 1});
            if (b < a && b <= c) mt.add(new double[] {x, b, 0});
        }
        pruefe(mk.size() >= 2, "Kampen: Hoch- und Niedrigwasser im Archiv", mk.size() + " (Tafel " + mt.size() + ")", ">= 2");
        double hk = hub(mk), ht = hub(mt);
        pruefe(!Double.isNaN(hk) && Math.abs(hk - ht) <= HUB_TOL * ht, "Kampen: Tidenhub gegen die Tafel von v1.0", f("%.2f gegen %.2f m (%+.0f %%)", hk, ht, 100 * (hk - ht) / ht), f("+- %.0f %% [G]", 100 * HUB_TOL));
        List<Double> dz = new ArrayList<>();
        for (double[] a : mk) {
            double best = Double.NaN;
            for (double[] b : mt) if (b[2] == a[2] && (Double.isNaN(best) || Math.abs(b[0] - a[0]) < Math.abs(best))) best = b[0] - a[0];
            if (!Double.isNaN(best)) dz.add(-best * 60);
        }
        dz.sort(Double::compare);
        double med = dz.isEmpty() ? Double.NaN : dz.get(dz.size() / 2);
        pruefe(!Double.isNaN(med) && Math.abs(med) <= HW_ZEIT_MIN, "Kampen: Zeit der Hoch- und Niedrigwasser gegen die Tafel (Median, Archiv minus Tafel)", f("%+.0f min über %d", med, dz.size()), f("+- %.0f min [G]", HW_ZEIT_MIN));
        for (double[] a : mk) info("Kampen " + (a[2] == 1 ? "Hochwasser" : "Niedrigwasser"), f("%s  %+.2f m NHN", Instant.ofEpochMilli(Math.round(a[0] * 3.6e6)), a[1]));
    }

    static void oktober(Reihe l, Reihe h, Pegel pList, Pegel pHoe) {
        if (pList == null || pHoe == null) { pruefe(false, "PEGELONLINE List und Hörnum in pegel/", "fehlt", "da"); return; }
        for (Object[] x : new Object[][] {{l, pList}, {h, pHoe}}) {
            Reihe r = (Reihe) x[0];
            Pegel p = (Pegel) x[1];
            double s = 0;
            int n = 0;
            double mm = Double.NEGATIVE_INFINITY;
            Instant tm = null;
            for (int i = 0; i < r.t.length; i++) {
                double g = p.wert(zeit(r, i));
                if (Double.isNaN(g) || Double.isNaN(r.eta[i])) continue;
                s += (r.eta[i] - g) * (r.eta[i] - g);
                n++;
                if (g > mm) { mm = g; tm = zeit(r, i); }
            }
            double rmse = n > 0 ? Math.sqrt(s / n) : Double.NaN;
            pruefe(n > 100 && rmse <= RMSE_MAX, r.name + ": Pegel gegen PEGELONLINE über das Archiv (RMSE)", f("%.2f m über %d Stände", rmse, n), f("<= %.2f m [G]", RMSE_MAX));
            int k = argmax(r.eta);
            double sm = k < 0 ? Double.NaN : r.eta[k];
            pruefe(!Double.isNaN(sm) && Math.abs(sm - mm) <= SCHEITEL_OKT, r.name + ": Scheitel gegen PEGELONLINE",
                    f("%.2f m (%s) gegen %.2f m (%s)", sm, k < 0 ? "-" : zeit(r, k), mm, tm), f("+- %.2f m [G]", SCHEITEL_OKT));
        }
    }

    static void xaver(Reihe k, Reihe l, Reihe h, double[] stauK) {
        for (Object[] x : new Object[][] {{l, LIST_XAVER}, {h, HOERNUM_XAVER}}) {
            Reihe r = (Reihe) x[0];
            double soll = (Double) x[1];
            int i = argmax(r.eta);
            double sm = i < 0 ? Double.NaN : r.eta[i];
            pruefe(!Double.isNaN(sm) && Math.abs(sm - soll) <= SCHEITEL_XAVER, r.name + ": Scheitel Xaver gegen PEGELONLINE (HThw 06.12.2013)",
                    f("%.2f m (%s) gegen %.2f m", sm, i < 0 ? "-" : zeit(r, i), soll), f("+- %.2f m [G]", SCHEITEL_XAVER));
        }
        int i = argmax(k.eta);
        info("Kampen: Scheitel Xaver", i < 0 ? "–" : f("%.2f m NHN (%s); Stau gegen die Tafel zur selben Zeit %+.2f m, größter Stau %+.2f m", k.eta[i], zeit(k, i), stauK[i], max(stauK)));
    }
}
