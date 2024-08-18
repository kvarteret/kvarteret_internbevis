# Kvarteret Internbevis

Kvarteret Internbevis

## Om Flutter

Flutter er et rammeverk for å bygge apper på tvers av plattformer. Med Flutter skriver du kode én gang og kan deretter kompilere den til native apper for Android, iOS, Web og Desktop. Dette sparer tid og ressurser sammenlignet med å utvikle separate apper for hvert operativsystem. 

Fordeler med Flutter:

* **Enkel kodebase:** Skriv kode én gang og kompilér til flere plattformer.
* **Hot reload:** Se endringer i appen din umiddelbart uten å måtte starte den på nytt.
* **Rik UI:** Bygg vakre og responsive brukergrensesnitt.
* **Stort økosystem:** Flutter har et stort og aktivt økosystem av plugins og verktøy.

## Komme i gang

Denne delen hjelper deg med å sette opp utviklingsmiljøet for å bygge Flutter-apper.

### Forutsetninger

* En datamaskin med operativsystem som støtter Flutter (Windows, macOS eller Linux)

### Installasjon

Følg instruksjonene på Flutters offisielle nettside for å installere Flutter og eventuelt tilhørende verktøy for Android Studio eller Xcode: [Lenke til Flutter installasjonsguide](https://docs.flutter.dev/get-started/install)

### Teknologier brukt i applikasjonen

* **Supabase:** Backend-løsningen vi bruker til autentisering.
* **Sendgrid:** E-posttjenesteleverandør for å sende e-poster for verifisering.
* **Personaldatabasen:** Personaldatabasen brukes til å kontrollere brukerens tilgang.


### Environemnt variables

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