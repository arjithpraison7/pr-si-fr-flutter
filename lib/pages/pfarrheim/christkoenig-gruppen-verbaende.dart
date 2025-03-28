import 'package:flutter/material.dart';

class ChristkoenigGruppenVerbaende extends StatelessWidget {
  final List<Map<String, dynamic>> groups = [
    {
      'title': 'Caritas-Konferenzen der Pfarrei Christkönig',
      'description': 'Beschreibung und Informationen über die Caritas-Konferenzen folgen hier.'
    },
    {
      'title': 'Chöre',
      'description': 'Hier finden Sie Informationen zu den verschiedenen Chören der Pfarrei Christkönig.'
    },
    {
      'title': 'DPSG St. Peter und Paul',
      'description': 'Details zur Deutschen Pfadfinderschaft St. Georg (DPSG) in St. Peter und Paul.'
    },
    {
      'title': 'Frauenkreis St. Lukas',
      'description': 'Der Frauenkreis St. Lukas bietet regelmäßige Treffen und Aktivitäten für Frauen.'
    },
    {
      'title': 'Gebetskreis Laien – Zönakel, St. Lukas',
      'description': 'Der Gebetskreis Laien – Zönakel lädt zum gemeinsamen Gebet und Austausch ein.'
    },
    {
      'title': 'kfd – Katholische Frauengemeinschaft Deutschlands',
      'description': 'Die kfd setzt sich für Frauen in der Kirche und Gesellschaft ein.'
    },
    {
      'title': 'Krabbelgruppen',
      'description': 'Die Krabbelgruppen sind für Eltern mit Kleinkindern zum Austausch und Spielen.'
    },
    {
      'title': 'Missionskreis St. Peter und Paul',
      'description': 'Der Missionskreis unterstützt verschiedene missionarische Projekte.'
    },
    {
      'title': 'Seniorenkreise',
      'description': 'Die Seniorenkreise bieten regelmäßige Treffen und Veranstaltungen für ältere Gemeindemitglieder.'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gruppen und Verbände - Christkönig'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              groups[index]['title']!,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(groups[index]['description']!),
              ),
            ],
          );
        },
      ),
    );
  }
}
