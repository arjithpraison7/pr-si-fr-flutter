import 'package:flutter/material.dart';

class WallfahrtsanlageEremitagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Wallfahrtsanlage Eremitage"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Die Eremitage — ein Ort mit Tradition",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Vier Kilometer außerhalb Siegens liegt an der B 54 in Richtung Wilnsdorf die kleine, der Mutter Gottes geweihte Wallfahrtskapelle Eremitage, "
              "welche im Jahre 1684 im Auftrag der Siegener Jesuiten erbaut und von Bruder Anton Hülse als sogenannte Rotunde konzipiert wurde. "
              "Sie ist Nachfolgerin einer im Dreißigjährigen Krieg zerstörten Marienkapelle, welche einst zwischen Rödgen und Oberdielfen bestand.",
            ),
            SizedBox(height: 10),
            Text(
              "Unter der Kuppel der Kapelle Eremitage befindet sich seit 1707 das Grab des vier Jahre zuvor in jugendlichem Alter verstorbenen letzten katholischen Erbprinzen Franz Joseph zu Nassau-Siegen, Sohn des Fürsten Wilhelm Hyazinth. "
              "Zunächst wurde die Kapelle von dem Jesuitenbruder Konrad Manz (+1733) betreut, der dort als Eremit lebte, woraus sich der Name 'Eremitage' ergab. Sein Grab befindet sich nahe dem Heiligenhäuschen mit der Figur des hl. Ignatius von Loyola."
            ),
            SizedBox(height: 10),
            Text(
              "Der Barockaltar der Gnadenkapelle stammt aus dem Jahre 1736 und befand sich ursprünglich in der Klosterkirche Dalheim. "
              "Er gelangte im Jahre 1961 an den jetzigen Standort, wo traditionell jeden Donnerstag um 15.00 Uhr die hl. Messe gefeiert wird.",
            ),
            SizedBox(height: 10),
            Text(
              "Die Eremitage — Zentrum christlichen Lebens und Ankerplatz für die Seele",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Die Kreuzweganlage hinter der Kapelle wurde auf Initiative von Pfarrer Ochse bis 1933 als ein Zentrum für die Siegerländer Katholiken errichtet. "
              "Bis heute finden dort Gottesdienste wie Kreuzweg- und Maiandachten, die KAB-Familienwallfahrt und Prozessionen an Karfreitag sowie zu Maria-Heimsuchung am Sonntag nach dem 2. Juli statt."
            ),
            SizedBox(height: 10),
            Text(
              "Von 1953 bis 2014 bereicherte der Konvent der Klarissen das geistliche Leben auf der Eremitage. Die Schwestern zogen 1966 in ein neu erbautes Kloster, "
              "welches nach dessen Auflösung zunächst Geflüchtete beherbergte. 2018 wurde dort das Marien Hospiz und ein geistliches Zentrum eröffnet."
            ),
            SizedBox(height: 10),
            Text(
              "Seit 1993 befindet sich zudem eine Caritas-Tagespflegeeinrichtung in den Gebäuden neben der Kapelle. Schon vor und nach dem Zweiten Weltkrieg führte die Caritas St. Marien "
              "auf dem Gelände Stadtranderholungen für Mütter und Kinder durch. So ist die Eremitage seit vielen Generationen ein Zentrum christlichen Lebens, "
              "ein Ort caritativer Begegnung und ein Ankerplatz für die Seele."
            ),
            SizedBox(height: 20),
            Text(
              "Kontakt:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Wallfahrtsanlage Eremitage"),
            Text("Eremitage 11, 57234 Wilnsdorf-Rödgen"),
          ],
        ),
      ),
    );
  }
}
