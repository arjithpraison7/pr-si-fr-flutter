import 'package:flutter/material.dart';

class Pilgerseelsorge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pilgerseelsorge'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pilgerseelsorge',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Seit jeher sind Menschen auf der Suche nach Gott unterwegs. Pilger unternehmen dazu eine Reise zu einem heiligen Ort und sind dabei mehrere Tage oder Wochen unterwegs, oftmals zu Fuß. Auf ihrer Wanderung möchten sie den Alltag vergessen und sich auf ihren Glauben besinnen.',
            ),
            SizedBox(height: 10),
            Text(
              'Pilgern durch Siegen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Einer der Wege vom Osten Richtung Frankreich führte auch durch Siegen und Freudenberg. Die rund 165 km lange Etappe von Marburg nach Köln erreicht das Siegerland auf der Haincher Höhe und führt über Niederdielfen durch Siegen nach Hohenhain.',
            ),
            SizedBox(height: 10),
            Text(
              'Pilgerunterkunft in St. Michael',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'Pilger können in St. Michael in einem Raum mit Kühlschrank und Teekocher übernachten. Toilette und Waschmöglichkeit sind vorhanden. Anmeldung erfolgt über das zentrale Pfarrbüro: 0271 / 330770.',
            ),
            SizedBox(height: 10),
            Text(
              'Pilgerunterkunft in St. Marien, Freudenberg',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'In Freudenberg gibt es einen Raum mit Schrankbetten, Dusche und Waschmaschine. Die neue Gemeindehausküche darf genutzt werden. Die Unterbringung ist kostenlos, Spenden sind willkommen.',
            ),
            SizedBox(height: 20),
            Text(
              'Kontakt',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Telefon: 0271 / 330770'),
            Text('¡Buen Camino!'),
          ],
        ),
      ),
    );
  }
}
