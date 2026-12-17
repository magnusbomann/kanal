# Kanal 1.0 · 17. desember 2026

[App Store Connect](https://appstoreconnect.apple.com/apps/6804264400/distribution) viste WAITING_FOR_REVIEW for iOS og tvOS kl. 15.29 norsk tid. Begge bruker bygg 202612171450 med manuell lansering. iOS-innsendingen inkluderer abonnementsgruppen, måned, år og livstid.

## Klargjort

- App Privacy er publisert med søkehistorikk og omtrentlig posisjon knyttet til brukeren for funksjonalitet og analyse, uten sporing. Vurderingen tar høyde for mulige eksterne logger. TheTVDBs konkrete lagringstid for API-kall er ikke bekreftet.


- Business viste aktive avtaler for gratisapper og betalte apper frem til 8. januar 2027. Bank, begge amerikanske skatteskjemaer og DSA var aktive ved kontrollen 17. desember.
- Simulatorene besto 11 UI-tester på iPhone, 11 på iPad og én på Apple TV. Pakketestene besto med 472 Swift Testing-tester og tre XCTest-tester.

- Apple har registrert 174 tilgjengelige markeder. Fastlands-Kina er utelatt, og nye markeder blir ikke lagt til automatisk. Nedlasting er gratis.
- Utgiver bekreftet TheTVDB-rettigheter. Innholdsrettigheter er registrert som tredjepartsinnhold. Begge arkivene har TheTVDB konfigurert uten TMDB-nøkkel. YouTube-oppslag og avspilling er fjernet.
- Apple beregnet 4+ uten overstyring. Skjemaet beskriver appens egne funksjoner med foreldrekontroll. Kontroller også vurderingen av metadata og innhold som kan åpnes via eksterne spillelister før innsending.
- 36 butikkbilder er lastet opp fra tidligere Debug-bygg. Se contact.jpg. Kontroller samsvar med TestFlight før innsending.
- [Support](https://kanal-site.vercel.app/support) bruker GitHub Issues. Privat kontakt går til utviklerens Gmail. Ikke legg inn passord eller spillelister i offentlige saker.
- [Demo](https://kanal-site.vercel.app/review/demo.m3u) bruker egenproduserte bilder og 180 sekunders HLS. Behold Site/review under senere publisering.

## Før manuell lansering

- Kontroller utfallet av begge vurderinger og alle tre produkter.
- Test kjøp, prøveperiode, avbrudd, gjenoppretting, Familiedeling, Ask to Buy og refusjon på fysiske enheter i TestFlight. Lokal StoreKitTest feilet med SKInternalErrorDomain 3.
- Verifiser avspilling, barneprofil, AirPlay, paring og iCloud mellom enheter.
- Samordne innebygd personverntekst med [nettsiden](https://kanal-site.vercel.app/privacy) ved neste bygg.
