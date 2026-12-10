#!/usr/bin/env python3
"""Sylt 2: zwei Ordner Datei fuer Datei vergleichen (SHA-256). Exit 0: gleich, 1: Unterschiede, 2: Aufruf.

    python tools/vergleich.py <ordner A> <ordner B>
"""
import hashlib
import os
import sys


def baum(wurzel):
    aus = {}
    for ordner, _, dateien in os.walk(wurzel):
        for name in dateien:
            pfad = os.path.join(ordner, name)
            h = hashlib.sha256()
            with open(pfad, "rb") as f:
                for block in iter(lambda: f.read(1 << 20), b""):
                    h.update(block)
            aus[os.path.relpath(pfad, wurzel).replace(os.sep, "/")] = (h.hexdigest(), os.path.getsize(pfad))
    return aus


def main():
    if len(sys.argv) != 3 or not all(os.path.isdir(p) for p in sys.argv[1:]):
        print("vergleich.py <ordner A> <ordner B> (beide muessen da sein)")
        return 2
    a, b = baum(sys.argv[1]), baum(sys.argv[2])
    nur_a, nur_b = sorted(set(a) - set(b)), sorted(set(b) - set(a))
    anders = sorted(k for k in set(a) & set(b) if a[k] != b[k])
    gleich = len(set(a) & set(b)) - len(anders)
    print(f"A {sys.argv[1]}: {len(a)} Dateien, {sum(v[1] for v in a.values())} Bytes")
    print(f"B {sys.argv[2]}: {len(b)} Dateien, {sum(v[1] for v in b.values())} Bytes")
    for titel, liste in (("nur in A", nur_a), ("nur in B", nur_b), ("verschieden", anders)):
        for k in liste[:20]:
            print(f"  {titel}: {k}")
        if len(liste) > 20:
            print(f"  {titel}: und {len(liste) - 20} weitere")
    ok = not (nur_a or nur_b or anders) and len(a) > 0
    print(f"{gleich} Dateien gleich, {len(anders)} verschieden, {len(nur_a)} nur in A, {len(nur_b)} nur in B. "
          + ("Byte fuer Byte gleich." if ok else "NICHT gleich."))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
