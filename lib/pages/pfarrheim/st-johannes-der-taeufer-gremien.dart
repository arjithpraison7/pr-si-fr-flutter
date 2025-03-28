import 'package:flutter/material.dart';

class StJohannesDerTaeuferGremien extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gremien - St. Johannes der Täufer')),
      body: ListView(
        children: [
          ExpansionTile(
            title: Text('Kirchenvorstand', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              ListTile(
                title: Text(
                  'Der Kirchenvorstand ist ein Instrument der Mitbestimmung und Selbstverwaltung durch die Gemeindemitglieder. '
                  'Er wird für sechs Jahre gewählt, wobei alle drei Jahre die Hälfte der gewählten Mitglieder ausscheidet. '
                  'Er verwaltet und vertritt die Kirchengemeinde und das Vermögen und dient der Erfüllung seelsorglicher und caritativer Aufgaben.',
                ),
              ),
              ListTile(
                title: Text('Vorsitzender: Pfarrer Karl-Hans Köhle'),
                subtitle: Text('Tel.: 0271 880630'),
              ),
              ListTile(
                title: Text('1. Stellvertreter: Herr Andreas Wagener'),
                subtitle: Text('Tel.: 0271 3177581'),
              ),
              ListTile(
                title: Text('2. Stellvertreter: Herr Jürgen Stettner'),
                subtitle: Text('Tel.: 0271 63774'),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('Pfarrgemeinderat', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              ListTile(
                title: Text(
                  'Der Pfarrgemeinderat trägt und gestaltet als Gremium der pastoralen Mitverantwortung das Leben der Pfarrgemeinde im Pastoralen Raum. '
                  'Zusammen mit dem Pfarrer und dem Kirchenvorstand nimmt er die Herausforderungen der Gemeinde wahr.',
                ),
              ),
              ListTile(
                title: Text('Vorsitzender: N.N.'),
                subtitle: Text('Tel.: -'),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('Gemeindeteams', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              ListTile(
                title: Text(
                  'Die Gemeindeteams tragen in gegenseitigem Vertrauen die Verantwortung für das Leben aus dem Wort Gottes und dem Geist Jesu vor Ort. '
                  'Sie reflektieren regelmäßig die Bedarfe der Menschen und koordinieren Angebote.',
                ),
              ),
              ListTile(
                title: Text('Sprecher für St. Marien: Herr Peter Kolbe'),
                subtitle: Text('Tel.: 0271 21717'),
              ),
              ListTile(
                title: Text('Sprecher für St. Michael: Frau Heike Faulhaber'),
                subtitle: Text('Tel.: 0271 65613'),
              ),
              ListTile(
                title: Text('Herr Wolfgang Burk'),
                subtitle: Text('Tel.: 0271 72101'),
              ),
              ListTile(
                title: Text('Sprecher für St. Bonifatius: Frau Ilse Zalewski'),
                subtitle: Text('Tel.: -'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}