import 'package:flutter/material.dart';

class MarienHospizLouiseVonMarillacPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Marien Hospiz Louise von Marillac"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Marien Hospiz Louise von Marillac",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Das ehemalige Klarissenkloster ist heute ein Hospiz:",
            ),
            SizedBox(height: 10),
            Text(
              "• Ein Ort der Ruhe\n"
              "• Ein Ort für schwerkranke Gäste, deren Angehörige und Freunde\n"
              "• Ein Ort des Lebens\n"
              "• Ein Ort der Besinnung\n"
              "• Ein Ort des Abschiednehmens",
            ),
            SizedBox(height: 10),
            Text(
              "Im frühen Mittelalter beherbergten Hospize (von lat. Hospitium: Herberge) nicht nur Pilger. "
              "Sie boten auch Schutz, Unterkunft und Pflege, z. B. für alte und kranke Menschen. Diesen Gedanken griff die britische Ärztin, Krankenschwester und Sozialarbeiterin Cicely Saunders auf, "
              "als sie in den 60er-Jahren die moderne Hospizbewegung begründete. Sie entwickelte Grundlagen einer ganzheitlichen Betreuung und Begleitung schwerstkranker und sterbender Menschen. "
              "Saunders begriff das Sterben als Teil des Lebens.",
            ),
            SizedBox(height: 10),
            Text(
              "Im Mittelpunkt unserer Hospizarbeit stehen unheilbar kranke Menschen mit all ihren Sorgen, Ängsten, Schmerzen und Symptomen. "
              "Auch und gerade wenn eine Erkrankung nicht mehr zu heilen ist, kann viel für das körperliche und seelische Wohlbefinden getan werden:",
            ),
            SizedBox(height: 10),
            Text(
              "Sterbenden beistehen – Angehörige stützen – Trauernde trösten",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Die Begleitung von Sterbenden, Schwerkranken und deren Angehörigen ist eine Aufgabe, der zu allen Zeiten besondere Beachtung zugekommen ist. "
              "Mit unserem gesamten Handeln und unserer Pflege werden wir alles tun, dieser Aufgabe als Menschen und Christen im Sinne unserer Bewohner gerecht zu werden.",
            ),
            SizedBox(height: 10),
            Text(
              "Das christliche Marien Hospiz auf der Eremitage verfügt über 8 ebenerdige Zimmer mit jeweils einer Terrasse (Balkon) sowie 2 Gästezimmer. "
              "Jedes Zimmer hat eine behindertengerechte Nasszelle mit Dusche und WC. Zusätzlich gibt es ein Badezimmer mit behindertengerechter Badewanne mit Lifter. "
              "Der offene Küchen- und Essbereich wird gern genutzt von den Bewohnern und ihren Gästen.",
            ),
            SizedBox(height: 10),
            Text(
              "Auch ein Raum der Stille befindet sich im Haus. Und die Tür zur direkt nebenan gelegenen Klosterkirche ist für die Bewohner und Gäste jederzeit geöffnet.",
            ),
            SizedBox(height: 10),
            Text(
              "Die Pflegekräfte begleiten die Schwerstkranken und ihre Angehörigen und Freunde 24 Stunden lang, unterstützt von Seelsorgern, einer Sozialarbeiterin und ganz vielen Ehrenamtlichen.",
            ),
            SizedBox(height: 20),
            Text(
              "„Nicht dem Leben mehr Tage geben, sondern den Tagen mehr Leben“.",
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text("- Cicely Saunders"),
            ),
            SizedBox(height: 20),
            Text(
              "Kontakt:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("MARIEN Hospiz Louise von Marillac"),
            Text("Eremitage 11, 57234 Wilnsdorf"),
            Text("Leitung: Frau Juliane Schneider"),
            Text("Tel.: 0271 222960–0"),
            Text("Website: www.marien-hospiz.de"),
          ],
        ),
      ),
    );
  }
}
