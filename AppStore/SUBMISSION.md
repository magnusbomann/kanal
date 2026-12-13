# Kanal 1.0 · 13. desember 2026

App Store Connect 6804264400, kun GET. Se apple.txt og status.mjs.
iOS og tvOS står i PREPARE_FOR_SUBMISSION. Begge har bare en-US med tomme versjonsfelt, ingen skjermbildesett eller valgt bygg. To gyldige opplastinger med nummer 202611152137 er registrert. Kontroller plattform og funksjoner i TestFlight før valg. Opptakene bruker eksisterende lokale Debug-bygg fra november.

## Opplastingsplan

- Bruk listing/ med 01–06 i rekkefølge. en tilsvarer en-US og nb tilsvarer no. Opprett norsk lokalisering for begge plattformer. Legg iPhone og iPad under iOS. Bruk tv under tvOS. Eldre screenshots/ og capture-screenshots.sh viser en annen demo.
- contact.jpg viser iPad, iPhone og tvOS med engelsk først i hvert par. Kolonne 7 er kun for kjøpskontroll. qa.py kontrollerer oppløsning og lager manifest med SHA-256. Alle 42 PNG er RGB. Spilleren viser et stillbilde med svarte felt på stående enheter.
- Pluss måned 6808904010, år 6808903782 og livstid 6808904056 er READY_TO_SUBMIT. Årsproduktet har 175 registrerte tilbud om én ukes gratis prøveperiode. Kontroller kobling til første innsending og eksisterende kjøpsbilder før innsending. review/ inneholder reservebilder med simulerte NOK-priser.
- metadata.md har tekstutkast. Bekreft kontaktinfo, innholdsrettigheter, personvern og aldersgrense med ansvarlig før innsending. Eksisterende navn Kanal er beholdt.

## Demo og blokkere

review-demo.zip er en separat pakke for roten av kanalplayer.com. DNS-oppslag feilet lokalt. Ingenting er publisert. Avklar vert og eventuell konflikt med eksisterende demo.m3u før hosting. Ved nytt domene må både spilleliste og metadata oppdateres. Test HTTPS, byteområder for MP4, HLS, /support, /privacy og alle review-steg fra ekstern enhet.

demo.py viser hvordan de fiktive titlene og fjellillustrasjonene ble laget (Pillow, krever tom demo/-mappe). Videoen er et 90 sekunders utsnitt av 6.png med stille lydspor. HLS gjentar samme motiv uten lyd i 180 sekunder, slik at appen ikke tolker strømmen som et kort feilmeldingsklipp. Ingen eksterne filmklipp, musikk eller plakater. Lokal MP4-avspilling kontrollert på alle tre simulatorene. HLS og offentlig hosting er ikke sluttprøvd.
