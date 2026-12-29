# Quiz Pozwolenie na broń

Aplikacja na Androida (7.0 lub nowszy) do nauki na teoretyczny egzamin na pozwolenie na broń. Działa bez internetu.

- Test ma 10 losowych pytań z zestawu 200.
- Pytania 1–4 są krytyczne (bezpieczeństwo): bez błędów.
- Pytania 5–10: dozwolony jeden błąd.

Do instalacji służy `Quiz_Pozwolenie_na_bron.apk`.

## Pliki

- `assets/index.html`: wygląd i zasady quizu
- `assets/pytania.js`: pytania, odpowiedzi i wyjaśnienia
- `src/`, `res/`, `AndroidManifest.xml`: część androidowa
- `build.sh`: budowanie APK

## Budowanie

Na Ubuntu: `apt install aapt apksigner zipalign dalvik-exchange libandroid-23-java default-jdk-headless`.
Skopiuj `klucz.jks` do tego folderu, a potem uruchom `KLUCZ_HASLO=... ./build.sh`.
Przed wydaniem nowej wersji zwiększ `versionCode` w `AndroidManifest.xml`.

Klucza podpisu nie wolno dodawać do repozytorium.

Odpowiedzi ustalono na podstawie przepisów. To nie jest oficjalny klucz Policji.
