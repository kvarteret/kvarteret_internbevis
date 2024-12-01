- # Kvarteret Internbevis

Kvarteret Internbevis

## Om Flutter

Flutter er et rammeverk for å bygge apper på tvers av plattformer. Med Flutter skriver du kode én gang og kan deretter kompilere den til native apper for Android, iOS, Web og Desktop. Dette sparer tid og ressurser sammenlignet med å utvikle separate apper for hvert operativsystem.

Fordeler med Flutter:

- **Enkel kodebase:** Skriv kode én gang og kompilér til flere plattformer.
- **Hot reload:** Se endringer i appen din umiddelbart uten å måtte starte den på nytt.
- **Rik UI:** Bygg vakre og responsive brukergrensesnitt.
- **Stort økosystem:** Flutter har et stort og aktivt økosystem av plugins og verktøy.

## Komme i gang

Denne delen hjelper deg med å sette opp utviklingsmiljøet for å bygge Flutter-apper.

### Forutsetninger

- En datamaskin med operativsystem som støtter Flutter (Windows, macOS eller Linux)

### Installasjon

Følg instruksjonene på Flutters offisielle nettside for å installere Flutter og eventuelt tilhørende verktøy for Android Studio eller Xcode: [Lenke til Flutter installasjonsguide](https://docs.flutter.dev/get-started/install)

#### Fedora

**Installer Flutter**
```bash
- sudo dnf update
- sudo dnf install bash curl file git unzip which xz zip mesa-libGLU clang cmake ninja-build pkg-config libgtk-3-dev
- wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.24.3-stable.tar.xz
- sudo tar xvf $pwd/flutter_linux_*-stable.tar.xz
- sudo mv flutter /
- gedit ~/.bashrc
# Legg til følgende linje i bunnen av filen:
- export PATH="$PATH:/flutter/bin"
- source ~/.bashrc
- echo $PATH # Sjekk at flutter er i $PATH
- which flutter # sjekk at terminalkommandoen funker
```

**Installer Android Studio**

```bash
- sudo dnf install zlib.i686 ncurses-libs.i686 bzip2-libs.i686
- wget https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2024.2.1.11/android-studio-2024.2.1.11-linux.tar.gz
- tar xvf android-studio-*-linux.tar.gz
- sudo mv android-studio /opt/
- /opt/android-studio/bin/./studio.sh # Start Android Studio og følg instruksjonene
```

**Installer Android SDK**

- I Android Studio, gå til *Fil > settings > Languages & Frameworks > Android SDK > SDK Tools*
- Marker av *Android SDK Command-line Tools*
- Trykk *Apply*

```bash
- gedit ~/.bashrc
# Legg til følgende linje i bunnen av filen:
- export PATH=$PATH:~/Android/Sdk/cmdline-tools/latest/bin
- source ~/.bashrc
```

- Åpne terminalen i flutter-prosjektet (altså denne mappen) og kjør `flutter doctor --android-licenses`

- kjør `flutter pub get && flutter pub upgrade`


### Teknologier brukt i applikasjonen

- **Personaldatabasen:** Personaldatabasen brukes til å kontrollere brukerens tilgang.

### Environment variables

env.json filen inneholder API nøkler og er ikke i prosjektet.
Spør Andreas eller noen som har den om du trenger denne filen.

For å bruke filen må vi også endre på build config.

#### I android studio

Trykk øverst der det står main.dart
Trykk Edit Configurations
I Additional run args, skriv inn:

```
--dart-define-from-file=env.json
```

#### I VS Code

1. Åpne terminal og kjør `flutter run -d web-server --web-port=3000`
2. En browser vil nå åpne seg med appen
