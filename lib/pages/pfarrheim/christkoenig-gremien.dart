import 'package:flutter/material.dart';

class ChristkoenigGremien extends StatelessWidget {
  final List<Map<String, dynamic>> committees = [
    {
      'title': 'Kirchenvorstand',
      'description': 'Der Kirchenvorstand ist ein Instrument der Mitbestimmung und Selbstverwaltung durch die Gemeindemitglieder.',
      'details': [
        'Wird für sechs Jahre gewählt; von drei zu drei Jahren scheidet die Hälfte der gewählten Mitglieder aus.',
        'Verwaltet und vertritt die Kirchengemeinde und das Vermögen.',
        'Dient der Kirchengemeinde zur Erfüllung ihrer seelsorglichen und caritativen Aufgaben.',
        'Ist verantwortlich für:\n • Haushalte der Gemeinde und ihrer Einrichtungen\n • Personalangelegenheiten\n • Finanzierung und Durchführung von Bau- und Investitionsmaßnahmen.',
        'Rechtsgrundlage: Gesetz über die Verwaltung des katholischen Kirchenvermögens vom 24. Juli 1924.',
      ],
      'contact': {
        'position': 'Vorsitzender',
        'name': 'Pfarrer Karl-Hans Köhle',
        'phone': 'Tel.: 0271 880630',
      },
      'deputy': {
        'position': 'Stellvertretender Vorsitzender',
        'name': 'Herr Thomas Krämer',
      }
    },
    {
      'title': 'Pfarrgemeinderat',
      'description': 'Der Pfarrgemeinderat trägt und gestaltet als Gremium der pastoralen Mitverantwortung das Leben der Pfarrgemeinde.',
      'details': [
        'Zusammen mit dem Pfarrer, den pastoralen Mitarbeitern und dem Kirchenvorstand nimmt er die Herausforderungen im Lebensraum der Pfarrgemeinde wahr.',
        'Führt alle Kräfte zur gemeinsamen Verantwortung zusammen.',
        'Verfolgt die gemeinsamen Aufgaben im Pastoralen Raum durch Mitwirkung in den Gremien des Pastoralen Raumes.',
        '(Quelle: Statut der Pfarrgemeinderäte im Erzbistum Paderborn, §2,2)',
      ],
      'contact': {
        'position': 'Vorsitzende',
        'name': 'Frau Elisabeth Zöller',
        'phone': 'Tel.: 0271 2508370',
      }
    },
    {
      'title': 'Gemeindeteam',
      'description': 'Die Gemeindeteams tragen die Verantwortung für das Leben aus dem Wort Gottes und dem Geist Jesu vor Ort.',
      'details': [
        'Weiß um die Bedarfe der Menschen vor Ort.',
        'Ermutigt Menschen, ihre Fähigkeiten einzusetzen und schafft die Rahmenbedingungen.',
        'Koordiniert Angebote und Aktivitäten in Absprache mit dem Pastoralteam.',
        'Reflektiert regelmäßig die Bedarfe und Angebote.',
        'Ist mit den anderen Teams der Pfarrei vernetzt.',
        'Legt seinen Tätigkeitsumfang selbst fest.',
      ],
      'contact': {
        'position': 'Sprecherin',
        'name': 'Frau Annemarie Herrmann',
      }
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gremien - Christkönig'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: committees.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              committees[index]['title']!,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(committees[index]['description']!),
                    SizedBox(height: 10),
                    ...committees[index]['details'].map<Widget>((detail) => Text('• $detail')).toList(),
                    if (committees[index].containsKey('contact')) ...[
                      SizedBox(height: 10),
                      Text(
                        '${committees[index]['contact']['position']}: ${committees[index]['contact']['name']}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      if (committees[index]['contact'].containsKey('phone'))
                        Text(committees[index]['contact']['phone']!)
                    ],
                    if (committees[index].containsKey('deputy')) ...[
                      SizedBox(height: 10),
                      Text(
                        '${committees[index]['deputy']['position']}: ${committees[index]['deputy']['name']}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ]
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
