import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PraeventionPage extends StatelessWidget {
  const PraeventionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prävention & Kultur der Achtsamkeit'),
      ),
      body: ListView(
        children: [
          _buildTextSection(),
          _buildLinksSection(),
          _buildImageSection(),
        ],
      ),
    );
  }

  Widget _buildTextSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Die “Ordnung zur Prävention gegen sexualisierte Gewalt an Minderjährigen und schutz- oder hilfebedürftigen Erwachsenen für das Erzbistum Paderborn (Präventionsordnung) ist eine bindende Grundlage, den uns Anvertrauten eine sichere Lern- und Lebensumgebung in unseren Gemeinden, Einrichtungen und Gruppierungen zu ermöglichen.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Um den angebrachten Schutz vor sexualisierter Gewalt professionell und zielführend auszuführen, schreibt jeder kirchliche Rechtsträger, basierend auf einer Schutz- und Risikoanalyse, ein eigenes Institutionelles Schutzkonzept mit der Beschreibung der Schutzmechanismen fest.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'In unserem Pastoralverbund machte sich ein von den Kirchenvorständen beauftragtes Team mit Mitgliedern der drei Pfarreien auf den Weg, um ein solches Schutzkonzept zu entwickeln. Begleitet wurde das Team von Martina Schneider, ehemalige Gemeindereferentin, und Andy Trägner, Diplom-Psychologe. Beide sind auch von den Kirchenvorständen ernannte Präventionsfachkräfte für unseren Raum.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Die Kirchenvorstände danken der Arbeitsgruppe herzlich für die geleistete Arbeit und veröffentlichen hiermit das Konzept. In gedruckter Form ist es kostenlos im Gemeinsamen Pfarrbüro erhältlich.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Präventionsschulungen werden in unserem Kooperationsraum in Zusammenarbeit mit der kefb durchgeführt, für Jugendliche werden sie zudem über den Referenten für Jugend und Familie im Dekanat vermittelt. Auch die Priester, Diakone und Gemeindereferentinnen nehmen alle fünf Jahre an eine Präventionsschulung teil.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildLinksSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLink('Institutionelles Schutzkonzept des PR Siegen-Freudenberg', 'https://pr-si-fr.de/wp-content/uploads/2023/10/4.Broschuere-ISK.pdf'),
          _buildLink('Präventionsarbeit im Erzbistum', 'https://www.erzbistum-paderborn.de/beratung-hilfe/praeventionsarbeit/'),
          _buildLink('Beratung und Hilfe', 'https://www.erzbistum-paderborn.de/beratung-hilfe/hilfe-bei-missbrauch/'),
          _buildLink('Lokale Hilfsangebote', 'https://pr-si-fr.de/wp-content/uploads/2024/07/Hilfsangebote-lokal.pdf'),
        ],
      ),
    );
  }

  Widget _buildLink(String title, String url) {
    return InkWell(
      onTap: () => _launchURL(url),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          title,
          style: TextStyle(color: Colors.blue, fontSize: 16, decoration: TextDecoration.underline),
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset('assets/your_image.png'), // Replace with your image path
    );
  }

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
