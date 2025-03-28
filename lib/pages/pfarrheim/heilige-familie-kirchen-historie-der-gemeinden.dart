import 'package:flutter/material.dart';

class HeiligeFamilieKirchenHistorie extends StatelessWidget {
  final List<Map<String, dynamic>> churches = [
    {
      'title': 'Heilige Familie',
      'description':
          'Die Pfarrei Heilige Familie wurde im Zusammenhang mit der Errichtung des Pastoralen Raumes Siegen-Freudenberg am 01. Januar 2020 gegründet. Sie umfasste zunächst drei Gemeinden des Pastoralverbunds Hüttental-Freudenberg. Zum 01. Januar 2022 erfolgte der Beitritt der Pfarrei St. Marien Freudenberg, was der Paderborner Erzbischof mit Urkunde vom 19. November 2021 bestätigte.',
    },
    {
      'title': 'St. Joseph',
      'address': 'Weidenauer Str. 21, 57078 Siegen-Weidenau',
      'openingHours':
          'Öffnungszeiten: zu den Gottesdienstzeiten und täglich von 10.00 Uhr — 18.00 Uhr bis zur Glastür',
      'description':
          'Die katholische Kirche St. Joseph in Weidenau ist nach der Marienkirche die zweitälteste Kirche Siegens. Von der Gewerken-Familie Weber wurde 1863 eine Marien-Kapelle gebaut. Nach dem Tod von Catharina Weber erbte die Gemeinde Grundbesitz und Geld. Jetzt konnte der Bau einer Kirche geplant werden, da die Gemeinde auf über 1000 Katholiken gewachsen war.',
      'extra': 'Sanierung 2022–2023',
    },
    {
      'title': 'Heilig Kreuz, Weidenau',
      'address': 'Morgenstr. 2, 57076 Siegen-Weidenau',
      'openingHours':
          'Öffnungszeiten: zu den Gottesdienstzeiten und Montag bis Freitag: 10.00 Uhr bis 17.00 Uhr, Samstag: 16.00 Uhr bis 18.00 Uhr, Sonntag: 14.00 Uhr bis 17.00 Uhr',
      'description':
          'Die Hl. Kreuz Kirche in Weidenau wurde im Jahre 1956/57 als Filialkirche der Pfarrgemeinde St. Joseph, Weidenau, unter Pfarrer Villis erbaut. Die Planung und Bauleitung oblag dem Siegener Architektur-Büro Aloys Sonntag. 1957 wurde die Kirche durch den Paderborner Erzbischof Dr. Lorenz Jaeger feierlich konsekriert. 1960 erfolgte die Erhebung zur selbständigen Pfarrei. Der erste Pfarrer war Karl-Ernst Jelkmann.',
      'extra': 'Chronik 50 Jahre Heilig Kreuz',
    },
    {
      'title': 'St. Marien, Geisweid',
      'address': 'Hans-Böckler-Platz 12, 57078 Siegen-Geisweid',
      'openingHours':
          'Öffnungszeiten: zu den Gottesdienstzeiten und täglich von 10.00 Uhr — 18.00 Uhr bis zur Glastür',
      'description':
          'Die Entstehung der Gemeinde ist eng verknüpft mit dem Bau ihrer Kirche. Sie reicht zurück in die 50-er Jahre, als damals die Wenscht-Siedlung entstand. Der erste Spatenstich erfolgte am 22. Juni 1958, die Grundsteinlegung am 28.10.1958. Und schon ein Jahr später am 25. Oktober 1959 wurde die Kirche vom damaligen Erzbischof von Paderborn Dr. Lorenz Kardinal Jaeger konsekriert.',
    },
    {
      'title': 'St. Marien, Freudenberg',
      'address': 'Friedenshortstraße 13, 57258 Freudenberg',
      'openingHours':
          'Öffnungszeiten: zu den Gottesdienstzeiten und täglich von 10.00 Uhr — 17.00 Uhr bis zur Glastür',
      'description':
          'Am 11. November 1859 wurde durch die bischöfliche Behörde in Paderborn eine Seelsorgestelle in Freudenberg eingerichtet. Der Geistliche führte den Titel “Missionarius”, die Gemeinde hieß Missionspfarrei. Sie umfasste das gesamte Gebiet des Amtes Freudenberg mit 22 politischen Gemeinden und den drei Kirchspielen Freudenberg, Oberfischbach und Oberholzklau.',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kirchen & Historie der Gemeinden'),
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
                    if (churches[index].containsKey('description'))
                      Text(churches[index]['description']!),
                    if (churches[index].containsKey('address')) ...[
                      SizedBox(height: 10),
                      Text(
                        'Adresse: ${churches[index]['address']}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                    if (churches[index].containsKey('openingHours')) ...[
                      SizedBox(height: 10),
                      Text(
                        churches[index]['openingHours']!,
                        style: TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                    if (churches[index].containsKey('extra')) ...[
                      SizedBox(height: 10),
                      Text(
                        churches[index]['extra']!,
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
