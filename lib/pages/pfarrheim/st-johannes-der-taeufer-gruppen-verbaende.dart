import 'package:flutter/material.dart';

class StJohannesDerTaeuferGruppenVerbaende extends StatelessWidget {
  final List<String> groups = [
    'Bastelgruppe, St. Marien Oberstadt',
    'Blumengruppe, St. Bonifatius',
    'Caritas-Konferenzen',
    'DPSG St. Michael Siegen',
    'Eine-Welt-Laden, St. Michael',
    'Gemeinde- und Ferienwanderung',
    'Gruppe “COME and SEE”',
    'KAB Katholische Arbeitnehmer — Bewegung',
    'Kirchenchor Hl. Kreuz/St. Bonifatius',
    'Kolpingsfamilie Siegen',
    'Küstergruppe, St. Bonifatius',
    'Liturgiekreis',
    'Messdienerinnen und Messdiener',
    'Seniorenkreise',
    'Verein “St. Josef” e.V., St. Bonifatius',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gruppen und Verbände'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              groups[index],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Hier kommt der Inhalt für ${groups[index]}.'),
              ),
            ],
          );
        },
      ),
    );
  }
}
