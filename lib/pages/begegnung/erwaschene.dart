import 'package:flutter/material.dart';

class ErwachsenePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Erwachsene')),
      body: ListView(
        children: [
          _buildExpansionTile(
            'KAB Katholische Arbeitnehmer-Bewegung',
            "Die KAB Deutschlands steht für die Gestaltung einer gerechten und solidarischen Gesellschaft...",
          ),
          _buildExpansionTile(
            'kfd – Katholische Frauengemeinschaft Deutschlands',
            "Die kfd setzt sich für die Interessen von Frauen in Kirche, Politik und Gesellschaft ein...",
          ),
          _buildExpansionTile(
            'Kolping',
            "Das Kolpingwerk Deutschland ist ein katholischer Sozialverband mit mehr als 225.000 Mitgliedern...",
          ),
          _buildExpansionTile(
            'Sozial engagierte Gruppen',
            "Informationen zu Eine-Welt-Laden, Arbeitskreis Leprahilfe, Missionskreis und weiteren sozialen Gruppen...",
          ),
          _buildExpansionTile(
            'Chöre',
            "Gesangverein Concordia 1882 Eiserfeld, Kammerchor Weidenau, Kirchenchor Hl. Kreuz/ St. Bonifatius und weitere...",
          ),
          _buildExpansionTile(
            'Gruppe “Come and See”',
            "Internationale Gruppe zur Förderung des Zusammenlebens und gemeinsamen Glaubens...",
          ),
          _buildExpansionTile(
            'Seniorenkreise/Seniorennachmittage',
            "Treffen und Aktivitäten für Senioren in verschiedenen Pfarreien und Gemeinden...",
          ),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, String description) {
    return ExpansionTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(description),
        ),
      ],
    );
  }
}
