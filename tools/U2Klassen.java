import com.dan.core.gitter.Gelaende;

import javax.imageio.ImageIO;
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
 * Sylt 2, U2b1 (Sylt Werkbuch 2, Abschnitt 9): die Rauheitsklassen des gebackenen Gebiets, ohne Fenster und ohne
 * Grafikkarte. Liest {@code <gebiet>/rauheit} (Stufe 1 m, {@code klassen.txt}) und {@code <gebiet>/gelaende} und prüft
 * <ol>
 * <li>die Liste: 13 Klassen, die acht der Hallig und Düne, Heide, Kliff, Wiese, Gehölz;</li>
 * <li>die Flächen je Klasse in G3: jede der fünf neuen kommt vor;</li>
 * <li>das Kliff (F32 A: die rote, kahle Wand aus der Karte von v1.0): wo die Wand nach {@code kante.csv} mindestens
 * 15 m hoch ist, liegt zwischen Fuß und Kante mindestens ein Pixel der Klasse Kliff; über alle Zeilen nur zur Kenntnis
 * (im Norden ist der Hang Düne und Heide);</li>
 * <li>den nassen Strand: an den drei Querprofilen ist das Pixel 5 m landwärts der Wasserlinie Sand, nicht Watt.</li>
 * </ol>
 * Die Grenzen standen fest, bevor gemessen wurde; [G] heißt gesetzt. Dazu zwei Bilder: G3 zu 10 m je Bildpunkt und der
 * Ausschnitt am hohen Kliff (600 × 600 m) zu 0,5 m.
 * <pre>
 * java -cp ..\Renderer\dist\Renderer.jar;tools\klassen U2Klassen D:\Daten\Sylt\gebiet daten\kliff\kante.csv docs\status\Status_U2b1
 * </pre>
 * Rückgabewert 0: alles in Ordnung; 1: Verstöße; 2: Aufruf.
 */
public final class U2Klassen {
    static final double[] G3 = {448000, 6080000, 462000, 6097000}, KLIFF = {456500, 6089700, 457100, 6090300};
    static final double[] PROFILE = {6088000, 6089500, 6091000};
    static final String[] NEU = {"Düne", "Heide", "Kliff", "Wiese", "Gehölz"};
    /** Grenzen [G]. */
    static final double FLAECHE_KM2 = 0.01, KLIFF_ANTEIL = 0.90, WAND_M = 15;
    static final int[] FARBE = {0x1e2838, 0xaaa082, 0xecdeaa, 0x78be5a, 0x96aa6e, 0x5a8c3c, 0xc85046, 0x4678be, 0x5a5a5a, 0xfaf078, 0x965a96, 0xc83c14, 0x78c86e, 0x146428};
    static int steine, verstoesse;

    public static void main(String[] a) throws Exception {
        if (a.length < 1) {
            System.out.println("U2Klassen <gebiet> [kante.csv] [bild ohne Endung]");
            System.exit(2);
        }
        File gebiet = new File(a[0]), kante = a.length > 1 ? new File(a[1]) : null;
        System.out.println("U2Klassen – Sylt 2, U2b1: Rauheitsklassen von " + gebiet);
        List<String> namen = new ArrayList<>(List.of(""));
        for (String z : Files.readAllLines(new File(gebiet, "rauheit/klassen.txt").toPath(), StandardCharsets.UTF_8)) {
            String[] p = z.strip().split("\\s+", 3);
            if (z.isBlank() || z.startsWith("#") || p.length < 3) continue;
            while (namen.size() <= Integer.parseInt(p[0])) namen.add("");
            namen.set(Integer.parseInt(p[0]), p[2] + " (n " + p[1] + ")");
        }
        Gelaende.Stufe r1 = Gelaende.Stufe.lies(new File(gebiet, "rauheit/1m"));
        Gelaende g = Gelaende.ordner(new File(gebiet, "gelaende"));

        System.out.println("1 Liste der Klassen");
        boolean alle = namen.size() == 14;
        for (int i = 0; i < NEU.length && alle; i++) alle = namen.get(9 + i).startsWith(NEU[i] + " ");
        pruefe(alle, "13 Klassen, 9–13 Düne, Heide, Kliff, Wiese, Gehölz", String.join(" · ", namen.subList(1, namen.size())), "genau so");

        System.out.println("2 Flächen in G3 (Stufe 1 m)");
        long[] zahl = new long[Math.max(namen.size(), 14)];
        int n = r1.kachelZellen;
        int bw = (int) ((G3[2] - G3[0]) / 10), bh = (int) ((G3[3] - G3[1]) / 10), kw = (int) ((KLIFF[2] - KLIFF[0]) * 2), kh = (int) ((KLIFF[3] - KLIFF[1]) * 2);
        BufferedImage bild = new BufferedImage(bw, bh, BufferedImage.TYPE_INT_RGB), nah = new BufferedImage(kw, kh, BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < bh; y++) for (int x = 0; x < bw; x++) bild.setRGB(x, y, FARBE[0]);
        for (int ty = 0; ty < r1.kachelnNord; ty++)
            for (int tx = 0; tx < r1.kachelnOst; tx++) {
                if (!r1.hat(tx, ty)) continue;
                float[] k = r1.kachel(tx, ty);
                double x0 = r1.suedwestOst + tx * r1.kachel(), yN = r1.suedwestNord + (r1.kachelnNord - ty) * r1.kachel();
                for (int r = 0; r < n; r++)
                    for (int c = 0; c < n; c++) {
                        float v = k[r * n + c];
                        if (Float.isNaN(v)) continue;
                        int q = (int) v;
                        if (q < zahl.length) zahl[q]++;
                        double x = x0 + (c + 0.5) * r1.zelle, y = yN - (r + 0.5) * r1.zelle;
                        if (r % 10 == 5 && c % 10 == 5) {
                            int px = (int) ((x - G3[0]) / 10), py = (int) ((G3[3] - y) / 10);
                            if (px >= 0 && py >= 0 && px < bw && py < bh) bild.setRGB(px, py, FARBE[Math.min(q, FARBE.length - 1)]);
                        }
                        if (x >= KLIFF[0] && x < KLIFF[2] && y >= KLIFF[1] && y < KLIFF[3]) {
                            int px = (int) ((x - KLIFF[0]) * 2), py = (int) ((KLIFF[3] - y) * 2), f = FARBE[Math.min(q, FARBE.length - 1)];
                            for (int j = 0; j < 2; j++) for (int i = 0; i < 2; i++) if (px + i < kw && py + j < kh) nah.setRGB(px + i, py + j, f);
                        }
                    }
            }
        StringBuilder sb = new StringBuilder();
        for (int q = 1; q < namen.size(); q++) sb.append(String.format(Locale.GERMAN, "%s %.2f km²%s", namen.get(q).replaceAll(" \\(n.*", ""), zahl[q] / 1e6, q + 1 < namen.size() ? " · " : ""));
        info("Fläche je Klasse", sb.toString());
        for (int i = 0; i < NEU.length; i++)
            pruefe(zahl[9 + i] / 1e6 >= FLAECHE_KM2, NEU[i] + " kommt vor", String.format(Locale.GERMAN, "%.2f km²", zahl[9 + i] / 1e6), "≥ 0,01 km² [G]");

        System.out.println("3 Kliff an der Kante von v1.0 (kante.csv)");
        Gelaende.Stufe.Leser l = r1.leser();
        if (kante == null || !kante.isFile()) info("kante.csv", "nicht angegeben oder nicht gefunden – Teil 3 entfällt");
        else {
            int zeilen = 0, mit = 0, hoch = 0, hochMit = 0;
            long breite = 0;
            for (String z : new String(Files.readAllBytes(kante.toPath()), StandardCharsets.ISO_8859_1).split("\\R")) {
                String[] t = z.split(";");
                if (t.length < 5 || t[0].isBlank() || !Character.isDigit(t[0].strip().charAt(0))) continue;
                double nord, fuss, kant, wand;
                try {
                    nord = Double.parseDouble(t[0]);
                    fuss = Double.parseDouble(t[1]);
                    kant = Double.parseDouble(t[3]);
                    wand = Double.parseDouble(t[4]) - Double.parseDouble(t[2]);
                } catch (NumberFormatException e) {
                    continue;
                }
                zeilen++;
                int w = 0;
                for (double x = Math.min(fuss, kant) - 5; x <= Math.max(fuss, kant) + 5; x += 1) if (l.imPixel(x, nord) == 11) w++;
                if (w > 0) mit++;
                breite += w;
                if (wand >= WAND_M) {
                    hoch++;
                    if (w > 0) hochMit++;
                }
            }
            double anteil = hoch == 0 ? 0 : hochMit / (double) hoch;
            pruefe(anteil >= KLIFF_ANTEIL, String.format(Locale.GERMAN, "Zeilen von kante.csv mit einer Wand ab 15 m (%d von %d), darin Kliff zwischen Fuß und Kante (± 5 m)", hoch, zeilen),
                    String.format(Locale.GERMAN, "%.1f %%", 100 * anteil), "≥ 90 % [G]");
            info("alle Zeilen", String.format(Locale.GERMAN, "%.1f %% mit Kliff, mittlere Breite des Kliffs dort %.1f m", zeilen == 0 ? 0 : 100.0 * mit / zeilen, mit == 0 ? 0 : breite / (double) mit));
        }

        System.out.println("4 Nasser Strand an den Querprofilen");
        for (double nord : PROFILE) {
            double wl = Double.NaN;
            for (double x = G3[0] + 5; x < G3[2] - 30 && Double.isNaN(wl); x += 1) {
                if (!(g.hoehe(x, nord, 1) >= 0)) continue;
                boolean bleibt = true;
                for (int k = 1; k <= 20 && bleibt; k++) bleibt = g.hoehe(x + k, nord, 1) >= 0;
                if (bleibt) wl = x;
            }
            int q = Double.isNaN(wl) ? 0 : Math.round(l.imPixel(wl + 5, nord)), see = Double.isNaN(wl) ? 0 : Math.round(l.imPixel(wl - 30, nord));
            pruefe(q == 2, String.format(Locale.GERMAN, "N %.0f: Klasse 5 m landwärts der Wasserlinie (O %.0f)", nord, wl),
                    name(namen, q) + String.format(Locale.GERMAN, "; 30 m seewärts %s bei %.2f m NHN", name(namen, see), g.hoehe(wl - 30, nord, 1)), "Sand [G]");
        }

        if (a.length > 2) {
            File f1 = new File(a[2] + "_klassen.png"), f2 = new File(a[2] + "_kliff.png");
            if (f1.getParentFile() != null) f1.getParentFile().mkdirs();
            Graphics2D p = bild.createGraphics();
            p.setFont(new Font(Font.SANS_SERIF, Font.BOLD, 14));
            p.setColor(new Color(0, 0, 0, 150));
            p.fillRect(6, 6, 250, 22 + 18 * (namen.size() - 1));
            for (int q = 1; q < namen.size(); q++) {
                p.setColor(new Color(FARBE[Math.min(q, FARBE.length - 1)]));
                p.fillRect(12, 14 + 18 * (q - 1), 16, 13);
                p.setColor(Color.WHITE);
                p.drawString(q + " " + namen.get(q).replaceAll(" \\(n.*", ""), 36, 26 + 18 * (q - 1));
            }
            p.setColor(new Color(255, 220, 60));
            p.drawRect((int) ((KLIFF[0] - G3[0]) / 10), (int) ((G3[3] - KLIFF[3]) / 10), (int) ((KLIFF[2] - KLIFF[0]) / 10), (int) ((KLIFF[3] - KLIFF[1]) / 10));
            p.dispose();
            ImageIO.write(bild, "png", f1);
            ImageIO.write(nah, "png", f2);
            info("Bilder", f1.getPath() + " (G3, 10 m je Bildpunkt; gelb der Ausschnitt), " + f2.getPath() + " (600 × 600 m am hohen Kliff, 0,5 m)");
        }
        System.out.println(steine + " Prüfsteine. " + (verstoesse == 0 ? "Alles in Ordnung." : verstoesse + " Verstöße."));
        System.exit(verstoesse == 0 ? 0 : 1);
    }

    static String name(List<String> namen, int q) { return q > 0 && q < namen.size() ? namen.get(q).replaceAll(" \\(n.*", "") : "ohne Klasse"; }

    static void info(String was, String wert) { System.out.println("  info   " + was + ": " + wert); }

    static void pruefe(boolean ok, String was, String wert, String grenze) {
        steine++;
        if (!ok) verstoesse++;
        System.out.println((ok ? "  ok     " : "  FEHLT  ") + was + ": " + wert + "  [" + grenze + "]");
    }
}
