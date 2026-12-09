import com.dan.core.gitter.Gelaende;

import javax.imageio.ImageIO;
import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Sylt 2, U2a (Sylt Werkbuch 2, Abschnitt 9): das gebackene Gelände von Sylt gegen v1.0, ohne Fenster und ohne Grafikkarte.
 * Liest den Kachelstapel {@code <gebiet>/gelaende} über {@code com.dan.core.gitter.Gelaende} und prüft
 * <ol>
 * <li>den Stapel: Stufen und Höhen an den Ecken und in der Mitte von G3;</li>
 * <li>die Kante des Kliffs: Fuß und Kante je Meter Nord aus {@code daten/kliff/kante.csv} von v1.0 (DGM1 2024) gegen die
 * Stufe 1 m – dieselbe Quelle, also bis auf Rundung gleich;</li>
 * <li>drei Querprofile: Wasserlinie (0 m NHN, von See her) und Tiefe 8 km davor gegen die Werte, die v1.0 aus den
 * Küstenhöhen der BAW 2015–2021 las (anderer Stand der Quelle, darum weite Grenzen);</li>
 * <li>die Naht zwischen Land (1 m) und Grund (10 m) vor dem Kliff: kein Sprung zwischen Nachbarn im Meterabstand.</li>
 * </ol>
 * Die Grenzen standen fest, bevor gemessen wurde; [G] heißt gesetzt. Dazu ein Bild von G3 (20 m je Bildpunkt).
 * <pre>
 * java -Xmx4g -cp ..\Renderer\dist\Renderer.jar tools\U2Profile.java D:\Daten\Sylt\gebiet daten\kliff\kante.csv docs\status\Status_U2a.png
 * </pre>
 * Rückgabewert 0: alles in Ordnung; 1: Verstöße; 2: Aufruf.
 */
public final class U2Profile {
    /** G3 und G4 wie im Rezept (UTM 32). */
    static final double[] G3 = {448000, 6080000, 462000, 6097000}, G4 = {455600, 6088800, 457600, 6090800};
    /** Nord, Wasserlinie Ost, Tiefe 8 km davor (m NHN): v1.0, Planungsprompt vom 27.10.2026, Abschnitt 2.3. */
    static final double[][] PROFILE = {{6088000, 456000, -13.2}, {6089500, 456650, -13.3}, {6091000, 457200, -13.7}};
    /** Grenzen [G]. */
    static final double KANTE_M = 0.05, KANTE_ANTEIL = 0.99, LINIE_M = 150, TIEFE_M = 1.5, NAHT_M = 0.5;
    static int steine, verstoesse;

    public static void main(String[] a) throws Exception {
        if (a.length < 1) {
            System.out.println("U2Profile <gebiet> [kante.csv] [bild.png]");
            System.exit(2);
        }
        File gebiet = new File(a[0]), kante = a.length > 1 ? new File(a[1]) : null, bild = a.length > 2 ? new File(a[2]) : null;
        System.out.println("U2Profile – Sylt 2, U2a: Gelände von " + gebiet);
        Gelaende g = Gelaende.ordner(new File(gebiet, "gelaende"));
        System.out.println("  Stapel: " + g.beschreibe());

        System.out.println("1 Stapel");
        List<String> stufen = new ArrayList<>();
        for (Gelaende.Stufe s : g.stufen()) stufen.add(s.name);
        pruefe(stufen.contains("1m") && stufen.contains("10m") && stufen.contains("100m"), "Stufen 1 m, 10 m und 100 m", stufen.toString(), "alle drei");
        double[][] orte = {{G3[0] + 50, G3[1] + 50}, {G3[2] - 50, G3[1] + 50}, {G3[0] + 50, G3[3] - 50}, {G3[2] - 50, G3[3] - 50}, {0.5 * (G3[0] + G3[2]), 0.5 * (G3[1] + G3[3])}};
        StringBuilder sb = new StringBuilder();
        boolean endlich = true;
        for (double[] o : orte) {
            float z = g.hoehe(o[0], o[1], 10);
            endlich &= Float.isFinite(z) && z > -60 && z < 80;
            sb.append(String.format(Locale.GERMAN, "%.2f ", z));
        }
        pruefe(endlich, "Höhen an den vier Ecken und in der Mitte von G3 (m NHN)", sb.toString().strip(), "endlich, −60 … 80 m");

        System.out.println("2 Kante des Kliffs (v1.0, kante.csv)");
        double[][] zeilen = kante != null && kante.isFile() ? kante(kante) : new double[0][];
        if (zeilen.length == 0) info("kante.csv", "nicht angegeben oder nicht gefunden – Teil 2 und 4 ohne Kante");
        else {
            int gutK = 0, gutF = 0;
            double maxK = 0, maxF = 0, hoch = -1e9, hochN = 0;
            for (double[] z : zeilen) {
                double dk = Math.abs(g.hoehe(z[3], z[0], 1) - z[4]), df = Math.abs(g.hoehe(z[1], z[0], 1) - z[2]);
                if (dk <= KANTE_M) gutK++;
                if (df <= KANTE_M) gutF++;
                if (Double.isFinite(dk)) maxK = Math.max(maxK, dk);
                if (Double.isFinite(df)) maxF = Math.max(maxF, df);
                if (z[4] > hoch) {
                    hoch = z[4];
                    hochN = z[0];
                }
            }
            double ak = gutK / (double) zeilen.length, af = gutF / (double) zeilen.length;
            pruefe(ak >= KANTE_ANTEIL, String.format(Locale.GERMAN, "Kante: Stufe 1 m gegen h_kante an %d Stellen", zeilen.length),
                    String.format(Locale.GERMAN, "%.2f %% innerhalb %.2f m, größte Abweichung %.2f m", 100 * ak, KANTE_M, maxK), "≥ 99 % [G]");
            pruefe(af >= KANTE_ANTEIL, String.format(Locale.GERMAN, "Fuß: Stufe 1 m gegen h_fuss an %d Stellen", zeilen.length),
                    String.format(Locale.GERMAN, "%.2f %% innerhalb %.2f m, größte Abweichung %.2f m", 100 * af, KANTE_M, maxF), "≥ 99 % [G]");
            info("höchste Kante", String.format(Locale.GERMAN, "%.2f m NHN bei N %.1f; im Stapel dort %.2f m", hoch, hochN, g.hoehe(ostBei(zeilen, hochN, 3), hochN, 1)));
        }

        System.out.println("3 Querprofile gegen v1.0 (Küstenhöhen der BAW 2015–2021)");
        double[] linie = new double[PROFILE.length];
        for (int i = 0; i < PROFILE.length; i++) {
            double n = PROFILE[i][0];
            linie[i] = wasserlinie(g, n);
            double tief = g.hoehe(PROFILE[i][1] - 8000, n, 10);
            pruefe(Math.abs(linie[i] - PROFILE[i][1]) <= LINIE_M, String.format(Locale.GERMAN, "N %.0f: Wasserlinie (0 m NHN, von See)", n),
                    String.format(Locale.GERMAN, "O %.0f, v1.0 O %.0f, Unterschied %+.0f m", linie[i], PROFILE[i][1], linie[i] - PROFILE[i][1]), "± 150 m [G]");
            pruefe(Math.abs(tief - PROFILE[i][2]) <= TIEFE_M, String.format(Locale.GERMAN, "N %.0f: Tiefe 8 km vor der Wasserlinie von v1.0", n),
                    String.format(Locale.GERMAN, "%.2f m NHN, v1.0 %.1f m", tief, PROFILE[i][2]), "± 1,5 m [G]");
            double hoechst = -1e9, wo = 0;
            for (double x = linie[i]; x <= linie[i] + 400; x += 1) {
                float z = g.hoehe(x, n, 1);
                if (z > hoechst) {
                    hoechst = z;
                    wo = x;
                }
            }
            info(String.format(Locale.GERMAN, "N %.0f: höchster Punkt bis 400 m landwärts", n), String.format(Locale.GERMAN, "%.2f m NHN bei O %.0f", hoechst, wo));
        }

        System.out.println("4 Naht zwischen Land (1 m) und Grund (10 m) vor dem Kliff");
        for (int i = 0; i < PROFILE.length; i++) {
            double n = PROFILE[i][0], bis = zeilen.length > 0 ? ostBei(zeilen, n, 1) - 20 : linie[i] + 20, groesster = 0, wo = 0;
            float vor = g.hoehe(linie[i] - 300, n, 1);
            for (double x = linie[i] - 299; x <= bis; x += 1) {
                float z = g.hoehe(x, n, 1);
                if (Math.abs(z - vor) > groesster) {
                    groesster = Math.abs(z - vor);
                    wo = x;
                }
                vor = z;
            }
            pruefe(groesster <= NAHT_M, String.format(Locale.GERMAN, "N %.0f: größter Sprung je Meter von 300 m vor der Wasserlinie bis 20 m vor dem Fuß (O %.0f)", n, bis),
                    String.format(Locale.GERMAN, "%.2f m bei O %.0f", groesster, wo), "≤ 0,5 m [G]");
        }

        if (bild != null) {
            bild(g, zeilen, linie, bild);
            info("Bild", bild.getPath());
        }
        System.out.println(steine + " Prüfsteine. " + (verstoesse == 0 ? "Alles in Ordnung." : verstoesse + " Verstöße."));
        System.exit(verstoesse == 0 ? 0 : 1);
    }

    /** Von See her (Westrand von G3) nach Osten der erste Punkt ab 0 m NHN, dem 20 m lang nichts unter 0 folgt. */
    static double wasserlinie(Gelaende g, double nord) {
        for (double x = G3[0] + 5; x < G3[2] - 30; x += 1) {
            if (!(g.hoehe(x, nord, 1) >= 0)) continue;
            boolean bleibt = true;
            for (int k = 1; k <= 20 && bleibt; k++) bleibt = g.hoehe(x + k, nord, 1) >= 0;
            if (bleibt) return x;
        }
        return Double.NaN;
    }

    /** kante.csv von v1.0: nord; ost_fuss; h_fuss; ost_kante; h_kante; … (Zeilen ohne Kante übergangen). */
    static double[][] kante(File f) throws Exception {
        List<double[]> l = new ArrayList<>();
        for (String z : Files.readAllLines(f.toPath(), StandardCharsets.UTF_8)) {
            String[] t = z.split(";");
            if (z.startsWith("#") || t.length < 5 || t[0].isBlank() || !Character.isDigit(t[0].strip().charAt(0))) continue;
            try {
                l.add(new double[] {Double.parseDouble(t[0]), Double.parseDouble(t[1]), Double.parseDouble(t[2]), Double.parseDouble(t[3]), Double.parseDouble(t[4])});
            } catch (NumberFormatException e) {
                // Zeile ohne alle fünf Zahlen
            }
        }
        return l.toArray(new double[0][]);
    }

    /** Spalte {@code spalte} der Zeile, deren Nord {@code nord} am nächsten liegt. */
    static double ostBei(double[][] zeilen, double nord, int spalte) {
        double[] b = zeilen[0];
        for (double[] z : zeilen) if (Math.abs(z[0] - nord) < Math.abs(b[0] - nord)) b = z;
        return b[spalte];
    }

    /** G3 zu 20 m je Bildpunkt: Tiefen blau, Land nach Höhe, dazu G4, die Kante und die drei Profile. */
    static void bild(Gelaende g, double[][] kante, double[] linie, File datei) throws Exception {
        int w = (int) ((G3[2] - G3[0]) / 20), h = (int) ((G3[3] - G3[1]) / 20);
        BufferedImage b = new BufferedImage(w, h + 40, BufferedImage.TYPE_INT_RGB);
        Gelaende.Abfrage q = g.abfrage();
        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x++) b.setRGB(x, y + 40, farbe(q.hoehe(G3[0] + (x + 0.5) * 20, G3[3] - (y + 0.5) * 20, 20)));
        Graphics2D p = b.createGraphics();
        p.setColor(new Color(12, 18, 24));
        p.fillRect(0, 0, w, 40);
        p.setColor(Color.WHITE);
        p.setFont(new Font(Font.SANS_SERIF, Font.BOLD, 15));
        p.drawString("Sylt 2, U2a: Gelände im Stapel, G3 448–462 × 6 080–6 097 km (20 m je Bildpunkt)", 10, 17);
        p.setFont(new Font(Font.SANS_SERIF, Font.PLAIN, 12));
        p.drawString("gelb: G4 · rot: Kante des Kliffs aus v1.0 · weiß: Querprofile mit Wasserlinie", 10, 34);
        p.translate(0, 40);
        p.setStroke(new BasicStroke(1.5f));
        p.setColor(new Color(255, 220, 60));
        p.drawRect((int) ((G4[0] - G3[0]) / 20), (int) ((G3[3] - G4[3]) / 20), (int) ((G4[2] - G4[0]) / 20), (int) ((G4[3] - G4[1]) / 20));
        p.setColor(new Color(230, 40, 40));
        for (double[] z : kante) p.fillRect((int) ((z[3] - G3[0]) / 20), (int) ((G3[3] - z[0]) / 20), 1, 1);
        p.setColor(Color.WHITE);
        for (int i = 0; i < PROFILE.length; i++) {
            int y = (int) ((G3[3] - PROFILE[i][0]) / 20);
            p.drawLine(0, y, w, y);
            if (Double.isFinite(linie[i])) p.fillOval((int) ((linie[i] - G3[0]) / 20) - 4, y - 4, 8, 8);
            p.drawString(String.format(Locale.GERMAN, "N %.0f", PROFILE[i][0]), 6, y - 4);
        }
        p.dispose();
        if (datei.getParentFile() != null) datei.getParentFile().mkdirs();
        ImageIO.write(b, "png", datei);
    }

    static int farbe(float z) {
        if (!Float.isFinite(z)) return 0x400000;
        if (z < 0) {
            double t = Math.max(0, Math.min(1, -z / 15));
            return rgb(150 - 120 * t, 200 - 130 * t, 230 - 90 * t);
        }
        if (z < 3) return rgb(225 - 10 * z, 210 - 12 * z, 160 - 15 * z);       // Strand
        double t = Math.max(0, Math.min(1, (z - 3) / 45));
        return rgb(120 + 110 * t, 150 - 40 * t, 80 - 20 * t);                   // Land: grün bis rotbraun
    }

    static int rgb(double r, double g, double b) { return ((int) r << 16) | ((int) g << 8) | (int) b; }

    static void info(String was, String wert) { System.out.println("  info   " + was + ": " + wert); }

    static void pruefe(boolean ok, String was, String wert, String grenze) {
        steine++;
        if (!ok) verstoesse++;
        System.out.println((ok ? "  ok     " : "  FEHLT  ") + was + ": " + wert + "  [" + grenze + "]");
    }
}
