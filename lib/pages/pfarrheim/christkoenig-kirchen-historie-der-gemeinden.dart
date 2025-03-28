import 'package:flutter/material.dart';

class ChristkoenigKirchenHistorieDerGemeinden extends StatelessWidget {
  final List<Map<String, String>> churches = [
    {
      'title': 'St. Peter und Paul, Siegen',
      'address': 'Peter-Paul-Str. 9, 57074 Siegen',
      'openingHours': 'zu den Gottesdienstzeiten und täglich von 9.00 Uhr — 18.00 Uhr',
      'description': 'In den 20er und 30er Jahren des 20. Jahrhunderts war, bedingt durch die Industrialisierung und den Bau der Kasernen, die Einwohnerzahl der Stadt Siegen und damit auch die Zahl der Katholiken von St. Marien rapide gestiegen...',
    },
    {
      'title': 'Heilig-Geist-Kirche, Seelbach',
      'address': 'Bubergstr. 83, 57074 Siegen-Seelbach',
      'openingHours': 'zu den Gottesdienstzeiten',
      'description': 'In den Nachkriegsjahren zogen viele Vertriebene und Flüchtlinge katholischen Glaubens nach Trupbach und Seelbach. Die neue Kirche wurde 1967 geweiht und unter das Patronat des Heiligen Geistes gestellt...',
    },
    {
      'title': 'St. Lukas, Fischbacherberg',
      'address': 'Gleiwitzer Str. 38, 57072 Siegen',
      'openingHours': 'vorübergehend geschlossen',
      'description': 'Nach dem 2. Weltkrieg wurde eine ehemalige Kaserne mit Flüchtlingen und Ausgebombten belegt. Bereits 1946 wurde an Heiligabend die erste Messe in einem Behelfsraum gefeiert...',
    },
    {
      'title': 'St. Marien, Eiserfeld',
      'address': 'Eichertstr. 7, 57080 Siegen-Eiserfeld',
      'openingHours': 'zu den Gottesdienstzeiten',
      'description': 'Im Jahr 1836 wurden erstmals katholische Christen in Eiserfeld erwähnt. Zur Andacht und Christenlehre trafen sie sich zunächst in Privathaushalten und ab 1858 dann in der neu errichteten Kapellenschule...',
    },
    {
      'title': 'St. Liborius, Niederschelden',
      'address': 'Maccostr. 11, 57080 Siegen-Niederschelden',
      'openingHours': 'zu den Gottesdienstzeiten',
      'description': 'Bis 1946 gehörten die wenigen katholischen Bürger von Niederschelden zur Pfarrgemeinde St. Marien Eiserfeld. Nach dem Krieg wuchs die Gemeinde stark, und 1956 wurde die Kuratie Niederschelden zur Pfarrvikarie erhoben...',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kirchen und Historie der Gemeinden'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: churches.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              churches[index]['title']!,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Adresse: ${churches[index]['address']}'),
                    Text('Öffnungszeiten: ${churches[index]['openingHours']}'),
                    SizedBox(height: 10),
                    Text(churches[index]['description']!),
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
