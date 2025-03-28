import 'package:flutter/material.dart';

class KolumbariumskircheHeiligKreuzPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kolumbariumskirche Heilig Kreuz"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Dreiklang von Gemeindekirche, Urnenfriedhof und Ort der Trauerbegleitung",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Ostern 2021 wurde die Heilig Kreuz Kirche neu eröffnet als:",
            ),
            SizedBox(height: 10),
            Text(
              "• Gemeindekirche, Urnenfriedhof und Ort der Trauerbegleitung unter einem Dach\n"
              "• Offen für alle Menschen unabhängig von einer Konfessionszugehörigkeit\n"
              "• Geschützter Rückzugsort für Trauer und Gebet",
            ),
            SizedBox(height: 10),
            Text(
              "“Vom Tod zum Leben” – unter diesem Motto steht die Kolumbariumskirche im Siegerland. "
              "Die am Weidenauer Stockweg gelegene Heilig Kreuz Kirche konnte Ostern nach 14-monatiger Umbauphase ihre Pforten öffnen.",
            ),
            SizedBox(height: 10),
            Text(
              "Unter der Leitung von Architekt Norbert Sonntag und mit der künstlerischen Gestaltung von Professor Thomas Kesseler entstand ein Ort, "
              "wo Urnenbegräbnis, sonntäglicher Gottesdienst und Trauerseelsorge zusammenfinden. Den ersten Anstoß zu dieser zukunftsgerichteten Kirche "
              "gab bereits vor 5 Jahren die damalige Diözesanbaumeisterin Freifrau von Branca.",
            ),
            SizedBox(height: 10),
            Text(
              "Gerade der Aspekt der christlichen Hoffnung auf die Auferstehung spiegelt sich in dem Gotteshaus wider: Beim Betreten wird der Besucher am Weihwasserbecken an das Taufsakrament erinnert. "
              "Beim Gang durch das ehemalige Hauptschiff wird der Kirchenbesucher durch die Urnengräber an den Tod und die Vergänglichkeit des Lebens erinnert. "
              "Sein Blick geht aber schon durch die „Kathedralwand“, eine durchschimmernde Glaswand in den Farben Blau, Grün und Gelb, hin zum Auferstehungskreuz, welches über dem Altar im Chorraum Platz fand.",
            ),
            SizedBox(height: 10),
            Text(
              "Gemeindereferentin Irmtrud v. Plettenberg: „Die Kolumbariumskirche soll zu einer Trauerherberge werden. Trauernde begegnen Menschen mit offenen Herzen und Zeit zum Zuhören.“",
            ),
            SizedBox(height: 20),
            Text(
              "Öffnungszeiten:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Montag bis Freitag: 10.00 Uhr bis 17.00 Uhr"),
            Text("Samstag: 16.00 Uhr bis 18.00 Uhr"),
            Text("Sonntag: 14.00 Uhr bis 17.00 Uhr"),
            SizedBox(height: 20),
            Text(
              "Trauerbegleitung:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Irmtrud v. Plettenberg"),
            Text("Tel.: 0271 77006233"),
            Text("Email: Trauerpastoral.kolumbarium@pr-si-fr.de"),
            SizedBox(height: 20),
            Text(
              "Verwaltung:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("Monika Werthebach"),
            Text("Tel.: 0271 77008244"),
            Text("Email: Verwaltung.kolumbarium@pr-si-fr.de"),
            SizedBox(height: 5),
            Text("Bürozeiten:"),
            Text("Montag, Dienstag, Donnerstag: 10.00 Uhr bis 13.00 Uhr"),
            Text("Mittwoch: 14.00 Uhr bis 17.00 Uhr"),
            Text("Freitag: nur telefonische Bereitschaft von 10.00 bis 13.00 Uhr"),
            SizedBox(height: 20),
            Text(
              "Weitere Informationen:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("Website: www.kolumbariumskirche-siegen.de"),
            Text("Facebook: Kolumbariumskirche Siegen"),
          ],
        ),
      ),
    );
  }
}
