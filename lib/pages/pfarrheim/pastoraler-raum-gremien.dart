import 'package:flutter/material.dart';

class PastoralerRaumGremien extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gremien - Pastoraler Raum'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pastoraler Raum',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Das Leitungsteam',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Der Pastorale Raum Siegen-Freudenberg wird im Rahmen des Projekts „Gemeinsam leiten – Verantwortung teilen“ seit dem 1. September 2024 durch ein Dreierteam geleitet. Das sind:',
            ),
            SizedBox(height: 10),
            Text('- Pfarrer Karl-Hans Köhle (Leitender Pfarrer)'),
            Text('- Peter Grotmann (Verwaltungsleiter)'),
            Text('- Constanze Dette-Habscheid (Pastorale Koordinatorin)'),
            SizedBox(height: 10),
            Text(
              'Dieses Leitungsmodell ist zunächst bis Ende 2026 befristet. Dann soll nach Wunsch unseres Erzbischofs eine Auswertung geschehen, ehe neue Formen möglicherweise fest installiert werden.',
            ),
            SizedBox(height: 20),
            Text(
              'Der Pastoralverbundsrat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Der Leitende Pfarrer, weitere Mitglieder des Seelsorgeteams und Vertreter der Pfarrgemeinderäte bilden den Pastoralverbundsrat. Hier werden alle Fragen, die den gesamten Pastoralen Raum betreffen, beraten und koordiniert.',
            ),
            SizedBox(height: 10),
            Text('Mitglieder:'),
            Text('- Karl-Hans Köhle, Leitender Pfarrer'),
            Text('- Constanze Dette-Habscheid, Pastorale Koordinatorin'),
            Text('- Pater Anthony Padamattummal, Pastor'),
            Text('- N.N., PGR St. Johannes der Täufer'),
            Text('- Monika Becker, PGR Christkönig'),
            Text('- Francesca Rittinghaus, PGR Heilige Familie'),
            SizedBox(height: 20),
            Text(
              'Der Finanzausschuss',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Der Finanzausschuss ist das gemeinsame Beratungsgremium für alle Kirchenvorstände. Er wird vom Leitenden Pfarrer geleitet und berät ihn bei der Verwendung des Budgets.',
            ),
            SizedBox(height: 10),
            Text('Mitglieder:'),
            Text('- Karl-Hans Köhle, Leitender Pfarrer'),
            Text('- Peter Grotmann, Verwaltungsleiter'),
            Text('- Andreas Wagener, KV St. Johannes der Täufer'),
            Text('- Thomas Krämer, KV Christkönig'),
            Text('- Peter Ditsche, KV Heilige Familie'),
            Text('- Peter Engel'),
            Text('- Tillmann Güthing'),
            Text('- Dr. Joachim Nilges'),
          ],
        ),
      ),
    );
  }
}