# Bloomee TV 1.2.2

Tutti gli album di un artista si raggiungono con il telecomando, senza tornare al titolo della fila.

## Cosa cambia

- **«Vedi tutti» in fondo alle file.** Nella pagina di un artista YouTube Music manda solo i primi elementi di ogni fila, per esempio 10 album. Arrivati all'ultimo il cursore si fermava, e l'elenco completo si apriva solo salendo su «Album › Tutti». Ora ogni fila che ha un elenco completo finisce con una card «Vedi tutti»: un'ultima pressione a destra e OK aprono tutte le uscite. Vale per album, singoli, video, artisti simili e brani più famosi.

## Installazione

APK **ARMv7**, per dispositivi Android TV/Google TV con compatibilità ARM a 32 bit, Android 7.0/API 24 o successivo.

Scarica `BloomeeTV-1.2.2-armeabi-v7a.apk` e installalo come aggiornamento. Package: `it.fabiodalez.bloomeetv`. Versione app: **1.2.2**, build base **9**, versionCode ARMv7 **1009**.

Firma SHA-256 attesa: `5c:d3:c7:38:20:31:22:c0:e5:73:20:31:cc:3e:10:23:17:d6:7d:c9:d3:4a:7c:cf:f3:41:da:34:c5:30:03:5f`, uguale alle release precedenti: l’aggiornamento in place conserva i dati. Non disinstallare la versione esistente.

## Verifiche

- 103 test Flutter passati con Flutter 3.35.4, compresi due nuovi in `test/tv/row_see_all_test.dart`: dal primo album, dieci pressioni a destra portano su «Vedi tutti» e OK apre l'elenco; una fila senza elenco completo non ha la card.
- Analisi statica senza errori o warning (restano segnalazioni informative di stile).
- Provata su un Chromecast con Google TV, installata sopra la 1.2.1: nella pagina di Matia Bazar la fila Album mostra 10 album e poi «Vedi tutti», che apre «Album · Matia Bazar · 34 uscite».

Licenza GPL-2.0; Bloomee originale di HemantKArya.
