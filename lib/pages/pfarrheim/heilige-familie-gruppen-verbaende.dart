import 'package:flutter/material.dart';

class HeiligeFamilieGruppenVerbaende extends StatelessWidget {
  final List<Map<String, dynamic>> groups = [
    {'title': 'Biblische Orientierung im Alltag'},
    {'title': 'BLUMENSCHMUCK'},
    {'title': 'Caritas und Senioren'},
    {'title': 'Deutsche Pfadfinderschaft St. Georg'},
    {'title': 'DJK – Deutsche Jugendkraft Weidenau 1914 e.V.'},
    {'title': 'Eine-Welt-Kreis (EWK)'},
    {'title': 'EWS'},
    {'title': 'Familienliturgiekreis'},
    {'title': 'FFT Frauen-Frühstücks-Treff'},
    {'title': 'Frauentreff St. Marien Geisweid'},
    {'title': 'Junge Familien'},
    {'title': 'KAB – Katholische Arbeitnehmer Bewegung'},
    {'title': 'kfd – Katholische Frauengemeinschaft Deutschlands'},
    {'title': 'KIRCHENBUSFAHRER'},
    {'title': 'Kirchenmusik'},
    {'title': 'KLEIDERKAMMER'},
    {'title': 'Kolpingsfamilie'},
    {'title': 'KRIPPENSPIEL'},
    {'title': 'Literaturkreis'},
    {'title': 'LITURGISCHE DIENSTE'},
    {'title': 'Messdienerinnen und Messdiener'},
    {'title': 'Schularbeitenhilfe Zinsenbach'},
    {'title': 'Stadtteilkonferenz Weidenau e.V.'},
    {'title': 'STERNSINGER'},
    {'title': '60+, wir wandern'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gruppen und Verbände - Heilige Familie'),
      ),
      body: ListView(
        children: groups.map((group) {
          return ExpansionTile(
            title: Text(group['title'], style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Weitere Informationen zu ${group['title']}'),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}