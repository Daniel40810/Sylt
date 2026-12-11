import com.dan.lauf.Nachlauf;
import com.dan.physics.aeolian.Aeolian;

import java.io.File;
import java.nio.file.Path;

/**
 * Sylt 2, U6 (Sylt Werkbuch 2): atmos mit Regen und Flugsand (physics.aeolian) im Nachlauf über abgelegte Läufe, abgelegt ins
 * Archiv ({@code atmos_G3}, {@code luft_G3s}, {@code aeolian_G3}); die App zeigt den Flugsand daraus (Sandfegen).
 * {@code --gebiet <ordner> --archive <a>,<b>,… [--vorlauf <s>]}
 */
public final class U6Flugsand {
    public static void main(String[] args) throws Exception {
        File gebiet = null;
        String[] archive = new String[0];
        double vorlauf = 86400;
        for (int i = 0; i < args.length; i++) {
            if (args[i].equals("--gebiet")) gebiet = new File(args[++i]);
            if (args[i].equals("--archive")) archive = args[++i].split(",");
            if (args[i].equals("--vorlauf")) vorlauf = Double.parseDouble(args[++i]);   // s, ganze Tage; 0 für Archive unter einem Tag
        }
        int fehler = 0;
        for (String a : archive) {
            long t0 = System.nanoTime();
            Nachlauf.Einstellung e = new Nachlauf.Einstellung();
            e.gebiet = gebiet;
            e.archiv = Path.of(a.strip());
            e.regen = true;
            e.aeolian = true;
            e.pruefen = true;
            e.vorlauf = vorlauf;
            try (Nachlauf n = Nachlauf.bauen(e)) {
                System.out.printf("U6 %s: %s bis %s, %d Stände; Hinweise: %s%n", e.archiv.getFileName(), n.antrieb.zeit(n.erste), n.antrieb.zeit(n.letzte),
                        n.speiser.archiv.staende(), n.hinweise.isEmpty() ? "keine" : n.hinweise);
                n.rechne();
                Aeolian ae = n.flugsand.aeolian;
                double pos = 0, neg = 0;
                for (double d : ae.dz) { if (d > 0) pos += d; else neg += d; }
                double zelle = ae.dx * ae.dy;
                System.out.printf("U6 %s fertig in %.1f min: Abtrag %.1f, Auftrag %.1f, ausgeflogen %.1f, ins Wasser %.1f (Einheiten von Aeolian); "
                                + "Boden −%.0f / +%.0f m³ ; Bilanz %.3e%n", e.archiv.getFileName(), (System.nanoTime() - t0) / 6e10, ae.abtrag, ae.auftrag, ae.ausflug,
                        ae.insWasser, -neg * zelle, pos * zelle, ae.abtrag - ae.auftrag - ae.ausflug);
            } catch (Exception x) {
                fehler++;
                System.out.println("U6 " + a + " FEHLT: " + x);
                x.printStackTrace(System.out);
            }
        }
        System.out.println(fehler == 0 ? "Alles in Ordnung." : fehler + " Archive mit Fehler.");
        System.exit(fehler == 0 ? 0 : 1);
    }
}
