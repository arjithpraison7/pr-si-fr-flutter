import 'package:flutter/material.dart';

class GeistlichesZentrumEremitagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Geistliches Zentrum Eremitage Franziskus"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Ein Ort des Willkommens",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Dort, wo einst jahrzehntelang die in Klausur lebenden Klarissen ihr Dasein im Sinne ihres Ordens verbracht haben, befindet sich nun die Eremitage Franziskus — ein pastoraler Ort zum Innehalten und Auftanken.",
            ),
            SizedBox(height: 10),
            Text(
              "Das neue Geistliche Zentrum, benannt nach dem Heiligen Franziskus, ist ein Ort, wo Menschen um Rat fragen, eine geistliche Begleitung erfahren und sich zum Gebet versammeln.",
            ),
            SizedBox(height: 10),
            Text(
              "Dass in jedem Raum ein anders gestaltetes Kreuz hängt, ist kein Zufall. Die Eremitage soll bewusst als spiritueller Ort wahrgenommen werden. Menschen mit ihren jeweils unterschiedlichen Lasten sind hier willkommen. Sie kommen in Berührung mit dem Glauben.",
            ),
            SizedBox(height: 10),
            Text(
              "Das Angebot des Geistlichen Zentrums orientiert sich an dem vorgegebenen Grundkonzept seiner Träger — dem Erzbistum Paderborn und dem Dekanat Siegen — und umfasst die Schwerpunktthemen Ethik, Gebet und Evangelisierung.",
            ),
            SizedBox(height: 10),
            Text(
              "Vor Ort wird besonders auf die Beweggründe und Anliegen der ankommenden Menschen geachtet: Was brauchen Menschen hier? Was ist ihnen wichtig und wo besteht noch Bedarf? Sie sollen Halt finden.",
            ),
            SizedBox(height: 20),
            Text(
              "Gottesdienste und Gebetszeiten",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Kontaktdaten:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Sr. M. Elisabeth Bäbler"),
            Text("Email: sr.elisabeth@eremitage-franziskus.de"),
            Text("Adresse: Eremitage 11, 57234 Wilnsdorf"),
            Text("Tel.: 0271 22296052"),
            Text("Website: www.eremitage-franziskus.de"),
          ],
        ),
      ),
    );
  }
}
