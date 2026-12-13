# Kanal 1.0 · 13. desember 2026

[App Store Connect](https://appstoreconnect.apple.com/apps/6804264400/distribution) · bygg 202612132127 · iOS og tvOS. Begge byggene er VALID og valgt i versjonsutkastene. Ingen versjon er sendt til App Review.

## Utkast hos Apple

- Norsk og engelsk er registrert for begge plattformer med tekst, søkeord, support, markedsføring og personvern. Kategoriene er Entertainment og Utilities. Instruksjonene i metadata.md ligger i begge review-utkastene.
- Apple rapporterte COMPLETE for 36 skjermbilder, seks per språk og enhet. Se contact.jpg og manifest.txt. De seks kjøpsbildene i review/ bruker simulerte priser og er reservebilder. Opptakene er gjort med tidligere Debug-bygg. Sammenlign med TestFlight før innsending.
- Pluss måned, år og livstid står som READY_TO_SUBMIT. Årsabonnementet har én ukes introduksjonstilbud. Legg abonnementsgruppen, begge abonnementene og livstidskjøpet i samme utkast som den første appversjonen. Begge abonnementsbildene hos Apple har status COMPLETE. [Apples veiledning](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-in-app-purchase/).

## Før innsending

1. Kontaktfeltene for App Review er fylt ut fra utviklerkontoen. Avklar en fungerende privat kontaktadresse for support, personvern og rettigheter. Domenet kanalplayer.com mangler DNS. GitHub-rapporter er offentlige.
2. Fyll ut aldersskjemaet, bekreft innholdsrettigheter og fullfør App Privacy. Velg land for lansering og kontroller avtaler. Gratis nedlasting er satt i 175 prisområder. Apple TV har fått personverntekst på begge språk. Sjekk [Apples retningslinjer om innhold](https://developer.apple.com/app-store/review/guidelines/#intellectual-property). Ikke bekreft rettigheter uten dokumentasjon.
3. Installer TestFlight på fysiske enheter. Test nytt kjøp, avbrudd, prøveperiode, gjenoppretting, utløp og refusjon med testkonto. Kontroller at vannmerke og påminnelser følger kjøpsstatus. Test AirPlay, paring, synkronisering, barneprofil og avspilling etter bakgrunn.
4. Sjekk prisvisning og eksterne lenker fra de ferdige byggene. Gjennomgå utgivelsesvalget i Connect. Begge versjonene var satt til automatisk lansering etter godkjenning.

## Tester og demo

470 pakketester besto. 11 UI-tester besto på iPhone 17e og 11 på iPad mini ved separate kjøringer. Fjernkontrolltesten besto på Apple TV. Lokale StoreKit-transaksjoner ble blokkert av SKInternalErrorDomain 3 på iOS 26.3 og 26.5. UI-testene bruker eksempelpriser.

[Demo for App Review](https://kanal-site.vercel.app/review/demo.m3u) ligger i Site/review. HLS varer 180 sekunder. Kortere klipp enn to minutter behandles som feilmelding på direktekanaler. MP4-testen ga HTTP 206. Bildene og klippene er egenprodusert. Den lokale testpakken review-demo.zip bruker domenet som Scripts/test-ui.sh erstatter med localhost. Kjør skriptet med -destination id=SIMULATOR_UUID.

Alle sju publiserte sider ble testet i Chromium på 375, 820 og 1440 piksler for horisontal rulling og manglende bilder uten utsatt lasting. Behold Site/review ved neste produksjonsdeploy fra main.
