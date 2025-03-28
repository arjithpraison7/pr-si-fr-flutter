import 'package:flutter/material.dart';

class SeelsorgeInKliniken extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Seelsorge in Kliniken'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Seelsorge in Kliniken',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Betritt man die Kapelle, so wirkt sie zunächst dunkel, fast abweisend. Es wird angedeutet, dass eben nicht alles im Leben hell ist; schwere Krankheiten werden in dem Haus durchlitten.',
            ),
            SizedBox(height: 10),
            Text(
              'Das Dunkel wird zerrissen von der leuchtend weißen Altarwand, die nach oben hin immer breiter und ausladender wird und schließlich in der strahlend weißen Decke aufgeht. Dabei ist sie nicht einfach glatt, vielmehr kann man in ihr eine Vielzahl verschiedener, ineinander verschachtelter Kreuze entdecken. Sie stehen dafür, dass das Wort Jesu von der Kreuzaufnahme und der Nachfolge nicht niederdrücken möchte, sondern Mut schenken will. Gottes Verheißungen sind nicht dunkle Bilder, sondern lichtvolle Zusagen.',
            ),
            SizedBox(height: 10),
            Text(
              'Das Bronzekreuz über dem Altar zeigt keinen leidenden Jesus, sondern den schon von Gott erhöhten Christus. Seine ausgestreckten Arme scheinen die Besucher der Kapelle umgreifen und in seine Gemeinschaft einladen zu wollen.',
            ),
            SizedBox(height: 10),
            Text(
              'Es lohnt sich ein Blick zur Glaswand auf der rechten Seite. Dargestellt ist Maria, die vom Engel Gabriel die Botschaft erhält, dass ihr ein Sohn geschenkt wird. Betrachtet man diese Wand tagsüber von außen, so wirkt sie unscheinbar und farblos. Erst vom Inneren der Kapelle erschließt sich die bunte Farbenvielfalt, die umso leuchtender ist, je mehr die Sonne in die Kapelle scheint. Abends ist es genau umgekehrt: Die Kapelle als Gebetsraum strahlt erhöht wie ein Leuchtfeuer aus dem Krankenhaus hinaus.',
            ),
            SizedBox(height: 10),
            Text(
              'Noch viele andere Dinge kann der Betrachter in der Kapelle entdecken: Den Kreuzweg mit der 15. Station des Auferstandenen, die vom Leiden und Mitleiden sprechende Pietà, den Tabernakel als Aufbewahrungsort der Eucharistie, in dem sich das eigene Gesicht widerspiegelt. Die Kapelle ist ein Ort der Begegnung, der Begegnung mit Gott.',
            ),
            SizedBox(height: 20),
            Text(
              'Dr. Christian Stoffers',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
