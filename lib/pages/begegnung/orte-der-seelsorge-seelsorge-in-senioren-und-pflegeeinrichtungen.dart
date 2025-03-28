import 'package:flutter/material.dart';

class SeelsorgeInSeniorenUndPflegeeinrichtungen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Seelsorge in Senioren- und Pflegeeinrichtungen'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Seelsorge in Senioren- und Pflegeeinrichtungen',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Marienheim (Marien Pflege gGmbH)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Weidenauer Str. 28'),
            Text('57078 Siegen'),
            Text('Tel.: 0271 77530'),
            InkWell(
              onTap: () {}, // Add URL launcher functionality
              child: Text(
                'www.mariengesellschaft.de',
                style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Das Marienheim in Weidenau, als katholische Wohn- und Pflegeeinrichtung der Marien Pflege, hat eine fest angestellte seelsorgliche Begleitung. Sie zeichnet verantwortlich für die Seelsorge für Bewohnerinnen und Bewohner, ihre Angehörigen, sowie für die Mitarbeitenden: „Da sein“, Gespräche, Unterstützung und Netzwerkarbeit.',
            ),
            SizedBox(height: 10),
            Text(
              'Ein wichtiger Schwerpunkt ist die Begleitung Sterbender im Rahmen des Konzeptes Abschiedskultur der Einrichtung. Würde bis zuletzt und über den Tod hinaus ist das Fundament des Handelns aller Mitarbeitenden.',
            ),
            SizedBox(height: 10),
            Text(
              'In der Hauskapelle finden regelmäßig Gottesdienste beider Konfessionen sowie weitere gottesdienstliche Angebote statt. Die Seelsorgerinnen und Seelsorger beider Konfessionen, die in der Hauskapelle Gottesdienste feiern, sind über eine regelmäßig stattfindende Seelsorger-Konferenz vernetzt.',
            ),
            SizedBox(height: 20),
            Text(
              'Kontakt',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Frau Pia Biehl'),
            Text('Seelsorgliche Begleitung Marien Pflege, Marienheim'),
            Text('Tel.: 0271 7753172'),
            Text('Mail: p.biehl@mariengesellschaft.de'),
            SizedBox(height: 20),
            Text(
              'Weitere Senioren- und Pflegeeinrichtungen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Auch andere Senioren- und Pflegeeinrichtungen innerhalb des Pastoralen Raumes Siegen-Freudenberg werden seelsorglich betreut.'),
            SizedBox(height: 10),
            Text('Beispiele dafür sind die regelmäßigen Gottesdienste und die Besuchsdienste durch Mitglieder der Caritas-Konferenzen.'),
          ],
        ),
      ),
    );
  }
}
