import 'package:flutter/material.dart';

class KirchenmusikPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kirchenmusik')),
      body: ListView(
        children: [
          _buildExpansionTile(
            'Kontakt',
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dekanatskirchenmusikerin: Frau Helga Maria Lange'),
                Text('Adresse: Weidenauer Str. 24, 57078 Siegen'),
                Text('Tel.: 0160 4113355'),
                Text('Mail: helga.maria.lange@t-online.de'),
              ],
            ),
          ),
          _buildExpansionTile('Aktuelles Halbjahresprogramm', Text('Informationen zum aktuellen Programm.')),
          _buildExpansionTile('Chöre', Text('Übersicht über Chöre im Pastoralen Raum.')),
          _buildExpansionTile('Konzerte, kirchenmusikalische Andachten', Text('Details zu Konzerten und Andachten.')),
          _buildExpansionTile('Orgelspiel und Kantorendienst in den Gemeinden', Text('Informationen zum Orgeldienst.')),
          _buildExpansionTile('C-Kurse/Orgelunterricht', Text('Angebote für Orgelunterricht und Kurse.')),
          _buildExpansionTile('Klavierspiel und Gitarrenmusik in Gottesdiensten', Text('Musikalische Begleitung durch Klavier und Gitarre.')),
          _buildExpansionTile('Förderkreis Kirchenmusik St. Joseph Siegen-Weidenau e.V.', Text('Informationen zum Förderkreis.')),
          _buildExpansionTile('Klangraum Kirche — Die Kirchenmusik im Erzbistum Paderborn', Text('Musikalische Initiativen im Erzbistum Paderborn.')),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, Widget content) {
    return ExpansionTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: content,
        )
      ],
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: KirchenmusikPage(),
  ));
}
