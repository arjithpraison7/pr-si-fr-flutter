import 'package:flutter/material.dart';

class HeiligeFamilieGremien extends StatelessWidget {
  final List<Map<String, dynamic>> gremien = [
    {
      'title': 'Kirchenvorstand',
      'description':
          'Der Kirchenvorstand ist ein Instrument der Mitbestimmung und Selbstverwaltung durch die Gemeindemitglieder. Er wird für sechs Jahre gewählt; von drei zu drei Jahren scheidet die Hälfte der gewählten Mitglieder aus. Er verwaltet und vertritt die Kirchengemeinde und das Vermögen.',
      'responsibilities': [
        'Haushalte der Gemeinde und ihrer Einrichtungen',
        'Personalangelegenheiten',
        'Finanzierung und Durchführung von Bau und Investitionsmaßnahmen'
      ],
      'legal':
          'Rechtsgrundlage: Gesetz über die Verwaltung des katholischen Kirchenvermögens vom 24. Juli 1924.',
      'contacts': [
        {'role': 'Vorsitzender', 'name': 'Pfarrer Karl-Hans Köhle', 'phone': '0271 880630'},
        {'role': 'Geschäftsführender Vorsitzender', 'name': 'Herr Peter Ditsche', 'phone': ''}
      ]
    },
    {
      'title': 'Pfarrgemeinderat',
      'description':
          'Der Pfarrgemeinderat trägt und gestaltet als Gremium der pastoralen Mitverantwortung das Leben der Pfarrgemeinde im Rahmen des Pastoralen Raumes mit.',
      'legal':
          'Statut der Pfarrgemeinderäte im Erzbistum Paderborn, § 2,2 Auftrag des Pfarrgemeinderates.',
      'contacts': [
        {'role': '1. Vorsitzende', 'name': 'Frau Annette Schöttler', 'email': 'a.schoettler@pr-si-fr.de'},
        {'role': '2. Vorsitzende', 'name': 'Frau Marie Ungruh', 'email': ''}
      ]
    },
    {
      'title': 'Gemeindeteams',
      'description':
          'Die Gemeindeteams tragen in gegenseitigem Vertrauen die Verantwortung für das Leben aus dem Wort Gottes und dem Geist Jesu vor Ort.',
      'responsibilities': [
        'Erkennen der Bedarfe der Menschen vor Ort',
        'Ermutigung zur Nutzung von Fähigkeiten',
        'Koordination von Angeboten und Aktivitäten',
        'Regelmäßige Reflexion der Bedarfe und Angebote',
        'Vernetzung mit anderen Teams der Pfarrei'
      ],
      'contacts': [
        {'role': 'St. Marien, Geisweid', 'name': 'Herr Ulrich Gödde', 'phone': '0271 43603'},
        {'role': 'St. Joseph', 'name': 'Sprecher nicht angegeben', 'phone': ''},
        {'role': 'Heilig Kreuz', 'name': 'Sprecherin nicht angegeben', 'phone': ''},
        {'role': 'St. Marien, Freudenberg', 'name': 'Frau Lükewille', 'phone': ''}
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gremien der Heiligen Familie'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: gremien.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              gremien[index]['title'],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(gremien[index]['description']),
                    if (gremien[index].containsKey('responsibilities')) ...[
                      SizedBox(height: 10),
                      Text('Verantwortlichkeiten:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      ...gremien[index]['responsibilities'].map((resp) => Text('- $resp')).toList(),
                    ],
                    if (gremien[index].containsKey('legal')) ...[
                      SizedBox(height: 10),
                      Text('Rechtsgrundlage:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(gremien[index]['legal']),
                    ],
                    if (gremien[index].containsKey('contacts')) ...[
                      SizedBox(height: 10),
                      Text('Kontakte:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      ...gremien[index]['contacts'].map((contact) => Text('${contact['role']}: ${contact['name']} ${contact['phone'] ?? contact['email'] ?? ''}')).toList(),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
