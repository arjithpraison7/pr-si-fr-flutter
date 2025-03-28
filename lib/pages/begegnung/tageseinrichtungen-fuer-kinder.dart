import 'package:flutter/material.dart';

class TageseinrichtungenFuerKinder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tageseinrichtungen für Kinder'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildExpansionTile(
              title: 'Familienzentrum St. Joseph, Weidenau',
              address: 'Weidenauer Straße 28, 57078 Siegen',
              phone: '0271 82842',
              email: 'st-joseph-weidenau@kath-kitas-olpe.de',
              web: 'st-joseph-weidenau.kath-kitas-olpe.de',
              contactPerson: 'Frau Andrea Wagner',
              description: 'Das Familienzentrum bietet vielfältige Programme für Kinder und Familien, mit Schwerpunkt auf gesunder Ernährung, Sprachförderung und Bewegung.',
            ),
            _buildExpansionTile(
              title: 'Familienzentrum St. Marien, Eiserfeld',
              address: 'Lindenstraße 17, 57080 Siegen',
              phone: '0271 385737',
              web: 'kita-st-marien-eiserfeld.kath-kitas-olpe.de',
              contactPerson: 'Frau Anja Dürrwächter',
              description: 'Betreuung von Kindern zwischen 2-6 Jahren mit Fokus auf Partizipation, Sprachförderung und offener Pädagogik.',
            ),
            _buildExpansionTile(
              title: 'Familienzentrum St. Peter und Paul, Siegen',
              address: 'Kreutzstraße 10, 57074 Siegen',
              phone: '0271 23821133',
              email: 'St-Peter-und-Paul-Siegen@kath-kitas-olpe.de',
              contactPerson: 'Frau Silke Hoffmann',
              description: 'Ein multiprofessionelles Team betreut 50 Kinder im Alter von 3-6 Jahren, mit besonderem Fokus auf Sprachförderung und Inklusion.',
            ),
            _buildExpansionTile(
              title: 'KITA Maria Rast, Siegen',
              address: 'Am Sender 32, 57072 Siegen',
              phone: '0271 42908',
              email: 'maria-rast-siegen@kath-kitas-olpe.de',
              contactPerson: 'Frau Beate Göttert',
              description: 'Eine altersgemischte Gruppe mit Fokus auf soziale Erfahrungen, christliche Werte und ganzheitliche Pädagogik.',
            ),
            _buildExpansionTile(
              title: 'KITA St. Michael, Siegen',
              address: 'Kampenstraße 46, 57072 Siegen',
              phone: '0271 45456',
              email: 'st-michael-siegen@kath-kitas-olpe.de',
              contactPerson: 'Frau Sylvia Schulze',
              description: 'Eine eingruppige Einrichtung für Kinder von 1-6 Jahren mit Fokus auf emotionale und soziale Kompetenz sowie inklusive Arbeit.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionTile({
    required String title,
    required String address,
    required String phone,
    String? email,
    String? web,
    required String contactPerson,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: ExpansionTile(
          title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          children: [
            ListTile(
              title: Text('Adresse:'),
              subtitle: Text(address),
            ),
            ListTile(
              title: Text('Telefon:'),
              subtitle: Text(phone),
            ),
            if (email != null)
              ListTile(
                title: Text('E-Mail:'),
                subtitle: Text(email),
              ),
            if (web != null)
              ListTile(
                title: Text('Webseite:'),
                subtitle: Text(web),
              ),
            ListTile(
              title: Text('Ansprechpartner/in:'),
              subtitle: Text(contactPerson),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(description),
            ),
          ],
        ),
      ),
    );
  }
}
