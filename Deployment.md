# Deploynment guide

## Google Play store

### 1. Oppdater Versjonsnummer
* **Åpne pubspec.yaml:** Finn linjen som definerer versjonsnummeret.
* **Øk build-nummeret:** Dette nummeret brukes til å skille mellom ulike build av samme versjon. For eksempel, hvis du har versjon 1.0.0, kan du øke build-nummeret til 1.0.0+3.
* **Lagre endringene:** Dette sikrer at den nye versjonen blir identifisert korrekt.

```yaml
version: 1.0.0+3
```

### 2. Bygg App Bundle
* **Åpne Android Studio:** Gå til prosjektets root-mappe.
* **Bygg app bundle:** Velg **Build** -> **Flutter** -> **Build App Bundle**.
* **Velg utgivelseskanal:** Vanligvis velger du **release** for produksjonsklar build.

### 3. Forberedelser i Google Play Console
* **Logg inn:** Gå til [https://play.google.com/console](https://play.google.com/console) og logg inn med Google-kontoen din.
* **Velg appen:** Velg den spesifikke appen du ønsker å oppdatere.
* **Opprett ny utgivelse:** Gå til **Test and Release** -> **Production** og klikk på **Create new release**.

### 4. Last Opp App Bundle
* **Velg app bundle:** Klikk på **Browse** og velg den nyopprettede app bundle-filen.
* **Fyll ut detaljer:**
  * **Release name:** Gi utgivelsen et navn (f.eks. "Versjon 1.0.2").
  * **Release notes:** Skriv en kort beskrivelse av endringene i denne versjonen.
  * **In-app updates:** Konfigurer om du ønsker å bruke in-app oppdateringer.



## App Store

### 1. Oppdater Versjonsnumre i Xcode
* **Åpne Xcode:** Naviger til Runner -> Targets -> Runner -> General
* **Oppdater Versjon:** Sett versjonsnummeret til å matche din utgivelsesversjon (f.eks. 1.0.2)
* **Oppdater Build-nummer:** Øk build-nummeret
* **Merk:** Du må kanskje kjøre `pod install` etter disse endringene

### 2. Opprett Arkiv
* **Velg Enhetsmål:** Sørg for at "Any iOS Device (arm64)" er valgt
![alt text](assets/image.png)
* **Opprett Arkiv:** Naviger til Product -> Archive
* **Bygg Distribusjon:** Velg "Distribute App" og velg "App Store Connect"

### 3. App Store Connect Oppsett
* **Logg inn:** Gå til [App Store Connect](https://appstoreconnect.apple.com)
* **Velg App:** Naviger til Apps -> Din App
* **Opprett Ny Versjon:** Klikk på + knappen ved siden av iOS App og skriv inn versjonsnummeret

### 4. Send inn til review
* **Last opp Build:** Under build trykk + og velg buildet som er lastet opp (Merk: Det kan ta noen minutter før den vises)
* **Oppdater Informasjon:**
  * Fyll ut "What's New" seksjonen med utgivelsesnotater
  * Gjennomgå og oppdater annen nødvendig metadata
* **Send inn:** Lagre endringer og send inn til review

## App Signering

### iOS Distribusjonssertifikat
* **Krav:** Et distribusjonssertifikat må opprettes under Kvarterets utviklerkonto
* **Prosess:**
  * Generer nytt sertifikat i Apple Developer Portal
  * Last ned og installer sertifikatet i Keychain Access
  * Oppdater prosjektets signeringsinnstillinger i Xcode

### Android Utgivelsesnøkkel
* **Krav:** En ny utgivelsesnøkkel for app-signering ved overføring til Kvarteret
* **Fremgangsmåte:**
  * Generer ny keystore-fil for utgivelsessignering
  * Oppdater signeringskonfigurasjon i `build.gradle`
  * Koordiner med Google Play Store support for signaturendring under kontooverføring
* **Merk:** Sørg for sikker backup av keystore-fil og påloggingsinformasjon