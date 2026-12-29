#!/bin/bash
# klucz.jks (klucz podpisu) nie jest w repozytorium. Skopiuj go tutaj przed budowaniem.
# Haslo podaj w zmiennej: KLUCZ_HASLO=... ./build.sh
# wymaga: aapt apksigner zipalign dalvik-exchange libandroid-23-java, JDK
set -e; cd "$(dirname "$0")"
J=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
rm -rf out; mkdir -p out/c
javac -nowarn -source 8 -target 8 -bootclasspath "$J" -d out/c src/pl/quiz/bron/*.java
dalvik-exchange --dex --min-sdk-version=24 --output=out/classes.dex out/c
aapt package -f -0 arsc -M AndroidManifest.xml -S res -A assets -I "$J" -F out/u.apk
(cd out && aapt add u.apk classes.dex >/dev/null)
zipalign -f -p 4 out/u.apk out/a.apk
[ -f klucz.jks ] || { echo "Brak klucz.jks: bez niego aktualizacja sie nie zainstaluje." >&2; exit 1; }
: "${KLUCZ_HASLO:?Podaj haslo w zmiennej KLUCZ_HASLO}"
export KLUCZ_HASLO
apksigner sign --ks klucz.jks --ks-pass env:KLUCZ_HASLO --out Quiz_Pozwolenie_na_bron.apk out/a.apk
