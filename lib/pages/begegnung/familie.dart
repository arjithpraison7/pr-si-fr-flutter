import 'package:flutter/material.dart';

class FamiliePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Familien')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Oft entsteht der erste Kontakt zur Kirchengemeinde, wenn Eltern um die Taufe ihres Kindes bitten. Auch nach der Taufe wollen wir Familien weiter begleiten und unterstützen. Dazu machen wir in allen Pfarreien verschiedene Angebote, die Treffen und Austausch ermöglichen. Neben den regelmäßigen Angeboten finden weitere Veranstaltungen statt, die rechtzeitig angekündigt werden.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              _buildSectionTitle('Krabbelgruppen'),
              _buildSectionContent('Die Krabbelgruppen bieten den Kindern Raum zum Spielen und Toben und den Eltern die Möglichkeit zum gemeinsamen Austausch. Eingeladen sind alle Mütter und Väter mit Babys und Kleinkindern bis 3 Jahre. Jede Pfarrei veröffentlicht ihre Angebote im Bereich “Gruppen und Verbände”.'),
              SizedBox(height: 16),
              _buildSectionTitle('Kleinkindergottesdienste / Krabbelgottesdienste'),
              _buildSectionContent('Entfallen zurzeit'),
              SizedBox(height: 16),
              _buildSectionTitle('Familiengottesdienste'),
              _buildSectionContent('In allen Pfarreien finden regelmäßig Gottesdienste statt, die Kindern durch die Art der Gestaltung Raum geben aktiv mitzuwirken. Erfahren Sie hier, wann die nächsten Gottesdienste stattfinden.'),
              SizedBox(height: 16),
              _buildSectionTitle('Angebote der Familienzentren'),
              _buildSectionContent('Familienzentren bieten nicht nur Kindern Betreuung und Bildung, sondern unterstützen durch ihr Netzwerk Eltern in Alltags‑, Erziehungs- und Bildungsfragen. Mit familien- und kinderunterstützenden Angeboten bieten Familienzentren Eltern und ihren Kindern eine Anlaufstelle für frühe Beratung, Betreuung, Bildung sowie Erziehungs- und Lebenshilfe.'),
              SizedBox(height: 16),
              Text(
                'Innerhalb des Pastoralen Raumes Siegen-Freudenberg gibt es drei Familienzentren, die diese Angebote machen:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              _buildBulletPoint('Familienzentrum St. Joseph in Weidenau'),
              _buildBulletPoint('Familienzentrum St. Marien in Eiserfeld'),
              _buildBulletPoint('Familienzentrum St. Peter und Paul in Siegen'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSectionContent(String content) {
    return Text(
      content,
      style: TextStyle(fontSize: 16),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('• ', style: TextStyle(fontSize: 16)),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}