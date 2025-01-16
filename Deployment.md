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



## App store

Logg inn i på apple developer kontoen og velg Apps -> kvarteret internbevis
Ved IoS app til høyre trykk + og legg inn versjonskoden f.eks 1.0.2



## App signing

Når appen overføres til kvarteret vil vi trenge ny app signing.
I App store trengs det distribution certificate, som må opprettes på developer brukeren til kvarteret.

I play store trengs det en releasekey for å signere appen. Dette kan genereres og legges til i build settings.
Her må det også oppklares med google play at signaturen skal endres når kvarteret tar over appen i sin developer account.