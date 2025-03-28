import 'package:flutter/material.dart';

class PastoralerRaumEntstehung extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Der Pastorale Raum Siegen-Freudenberg'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Die Errichtung des Pastoralen Raumes',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Im Jahr 2010 legte der Erzbischof von Paderborn, Hans-Josef Becker, die territoriale Fortschreibung der „pastoralen Räume“ im Erzbistum Paderborn per Dekret fest.',
            ),
            SizedBox(height: 10),
            Text(
              'Die katholischen Kirchengemeinden in der Stadt Siegen und in Freudenberg haben zum 1. Januar 2020 mit neuen Strukturen den Pastoralen Raum Siegen-Freudenberg auf den Weg gebracht.',
            ),
            SizedBox(height: 10),
            Text(
              'Errichtete Pfarreien:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('- Pfarrei Christkönig'),
            Text('- Pfarrei St. Johannes der Täufer'),
            Text('- Pfarrei Heilige Familie'),
            SizedBox(height: 10),
            Text(
              'Pastoralvereinbarung',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Mit der Errichtung des Pastoralen Raumes begann eine Steuerungsgruppe die Erarbeitung einer Pastoralvereinbarung.',
            ),
            SizedBox(height: 10),
            Text(
              'Der Pastorale Raum — ein Netzwerk von Gemeinden, pastoralen Orten und Gelegenheiten',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Neben den territorialen Pfarreien gibt es seelsorgliche Orte wie die Katholische Hochschulseelsorge, die Krankenhausseelsorge und die Trauerpastoral an der Kolumbariumskirche Heilig Kreuz.',
            ),
            SizedBox(height: 10),
            Text(
              'Auch die Pilgerseelsorge in Freudenberg, das Geistliche Zentrum Eremitage Franziskus und das Hospiz Louise von Marillac spielen als pastorale Orte eine Rolle.',
            ),
          ],
        ),
      ),
    );
  }
}
