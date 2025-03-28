import 'package:flutter/material.dart';

class KatholischeHochschulgemeindePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Katholische Hochschulgemeinde"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Katholische Hochschulgemeinde",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Als Katholische Hochschulgemeinde sind wir Kirche in studentischer Welt und christlicher Gemeinschaft. "
              "Wir möchten im Umfeld der Universität Siegen christliche Gemeinde erlebbar machen und sind davon überzeugt, "
              "dass Denken, Glauben, Diskutieren, Gemeinschaft haben und Handeln auf tiefe Weise zusammengehören. "
              "Deshalb feiern wir Gottesdienste, laden zum Lernen ein oder sind einfach entspannt miteinander unterwegs. "
              "Ebenso darf der Dialog zwischen den Religionen nicht fehlen. Den Herausforderungen unserer Zeit können wir "
              "uns auf beste Weise gemeinsam stellen.",
            ),
            SizedBox(height: 10),
            Text(
              "Es ist uns wichtig, Räume der Begegnung, der Besinnung und der Auseinandersetzung mit Lebens- und Glaubensfragen "
              "zu schaffen. Hierfür bieten wir seit Frühjahr 2019 mit unseren neuen Räumlichkeiten in der Bahnhofstraße 3 mit "
              "Lounge, Teeküche und Lernzimmer die idealen Voraussetzungen.",
            ),
            SizedBox(height: 10),
            Text(
              "Wir öffnen unsere Räume für jeden Menschen – unabhängig von Religion, Konfession, Nationalität … – kommt einfach vorbei, "
              "wir freuen uns auf Euch!",
            ),
            SizedBox(height: 20),
            Text(
              "Kontakt",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Jochen Maiworm"),
            Text("KHG-Referent"),
            SizedBox(height: 5),
            Text("Katholische Hochschulgemeinde Siegen"),
            Text("Bahnhofstraße 3, 57072 Siegen"),
            Text("Tel.: 0271 25008632"),
            Text("Website: www.khg-siegen.de"),
          ],
        ),
      ),
    );
  }
}
