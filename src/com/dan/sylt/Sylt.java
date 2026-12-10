package com.dan.sylt;

import com.dan.steuerhaus.buehne.Szenenapp;

import java.io.File;

/**
 * Sylt 2 – die Anwendung (Sylt Werkbuch 2, Stufe U3): eine Szenen-App im Steuerhaus. Was Sylt ausmacht, steht in
 * {@code src/szenen/Sylt.steuerhaus} (Titel, Logo, Thema, Quellen, Katalog) und {@code src/szenen/Sylt.szenen} (Gebiet,
 * Pegel, Ansichten, Szenarien). Bild, Physik und Zeit liefert {@code com.dan.lauf} im Renderer, Fenster und Bedienung das
 * Steuerhaus ({@link Szenenapp}). Sylt klassisch (v1.0) bleibt {@code com.dan.sylt.app.SyltApp} (Ant-Ziel {@code klassisch},
 * {@code Sylt_klassisch.bat}).
 * <pre>
 * java --enable-native-access=ALL-UNNAMED -Xmx12g -Dorg.lwjgl.system.stackSize=256 -jar dist\Sylt.jar [--szenario sommerabend] [--sekunden 60]
 * </pre>
 * Alle Aufrufoptionen: README von {@code com.dan.steuerhaus}.
 */
public final class Sylt {
    /** Das Manifest, relativ zum Projektordner (Start aus NetBeans, Sylt.bat und die Läufe arbeiten dort). */
    static final File MANIFEST = new File("src" + File.separator + "szenen" + File.separator + "Sylt.steuerhaus");

    private Sylt() { }

    public static void main(String[] args) throws Exception {
        Szenenapp.starten(MANIFEST, args);
    }
}
