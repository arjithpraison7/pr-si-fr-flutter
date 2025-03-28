import 'package:flutter/material.dart';

class K3KatholischeKircheInDerStadt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('K3 — Katholische Kirche in der Stadt'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'K3 — Katholische Kirche in der Stadt',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Das „K3“ – Katholische Kirche in der Stadt“ ist ein Ort der Begegnung für alle Menschen, die rund um die Themen Glaube und Kirche interessiert sind. Die Abkürzung K3 steht für Kontakt – Kultur – Kirche. Der zentrale Standort in der Siegener Innenstadt lädt zum Einkehren und Verweilen ein.',
            ),
            SizedBox(height: 10),
            Text(
              'Das „K3“ möchte sich dieser Herausforderung stellen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Die zentrale Lage der Einrichtung schenkt interessierten Menschen die Möglichkeit, ohne Anmeldung, zu den Öffnungszeiten, das „K3“ zu besuchen. Im Eingangsbereich besteht die Möglichkeit zum Gespräch mit unseren Mitarbeiterinnen und Mitarbeitern oder aber für eine kurze Pause bei einem Kaffee, Wasser oder Tee auszuruhen.',
            ),
            SizedBox(height: 10),
            Text(
              'Der „Raum der Stille“ lädt zu Stille, Entspannung und Gebet ein. Regelmäßig werden dort auch gestaltete Gebetszeiten angeboten.',
            ),
            SizedBox(height: 10),
            Text(
              'In spirituellen Angeboten wie Bibelteilen, Exerzitien im Alltag oder unserer offenen Meditationsrunde unterstützen wir die Glaubensweitergabe und schenken Orientierung.',
            ),
            SizedBox(height: 10),
            Text(
              'In kulturellen Angeboten wie Lesungen oder musikalischen Abenden schlagen wir die Brücke zwischen Kirche und Kultur. Auch Fachvorträge finden ihren Platz in unserem Programm.',
            ),
            SizedBox(height: 10),
            Text(
              'Über eine Unterstützung in unserem ehrenamtlichen Team würden wir uns sehr freuen. Sprechen Sie uns einfach an. Ansprechpartner und Öffnungszeiten finden Sie unter www.k3-siegen.de',
            ),
            SizedBox(height: 20),
            Text(
              'Öffnungszeiten',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Di.: 14 — 19 Uhr'),
            Text('Mi. und Do.: 11 — 14 Uhr und 15 — 17 Uhr'),
            Text('Fr.: 14 — 18 Uhr'),
            Text('Sa.: 11 — 15 Uhr'),
            SizedBox(height: 20),
            Text(
              'Adresse',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Koblenzer Str. 5'),
            Text('57072 Siegen'),
          ],
        ),
      ),
    );
  }
}