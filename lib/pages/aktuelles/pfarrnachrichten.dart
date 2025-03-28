import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:url_launcher/url_launcher.dart';

class PfarrnachrichtenPage extends StatefulWidget {
  const PfarrnachrichtenPage({super.key});

  @override
  _PfarrnachrichtenPageState createState() => _PfarrnachrichtenPageState();
}

class _PfarrnachrichtenPageState extends State<PfarrnachrichtenPage> {
  String ausgabeLink = '';
  String ausgabeText = '';
  String beilageLink = '';
  String beilageText = '';

  @override
  void initState() {
    super.initState();
    _fetchLinks();
  }

  Future<void> _fetchLinks() async {
    final url = Uri.parse('https://pr-si-fr.de/pfarrnachrichten/');
    final response = await http.get(url);
    
    if (response.statusCode == 200) {
      final document = parser.parse(response.body);
      
      final ausgabeElement = document.querySelector('.et_pb_button_0');
      if (ausgabeElement != null) {
        ausgabeLink = ausgabeElement.attributes['href'] ?? '';
        ausgabeText = ausgabeElement.text.trim();
      }
      
      final beilageElement = document.querySelector('.et_pb_button_1_wrapper');
      if (beilageElement != null) {
        beilageLink = beilageElement.attributes['href'] ?? '';
        beilageText = beilageElement.text.trim();
      }
      
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pfarrnachrichten'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            const Text(
              'Pfarrnachrichten',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Mit Beginn des Kirchenjahres 2022/2023 veröffentlichen die Pfarreien des Pastoralen Raumes gemeinsame Pfarrnachrichten, die monatlich samstags erscheinen. Sie enthalten alle wichtigen Informationen zum gesamten Pastoralen Raum. Vergangene Pfarrnachrichten können Sie in unserem Archiv einsehen.',
            ),
            const SizedBox(height: 8),
            _buildLinkButton('Archiv', 'https://pr-si-fr.de/pfarrnachrichtenarchiv/'),
            const SizedBox(height: 16),
            const Text(
              'Gemeinsame Pfarrnachrichten Pastoraler Raum Siegen-Freudenberg',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('Redaktionsschluss ist jeweils am 2. Freitag des Monats vor der Veröffentlichung.'),
            _buildContactInfo('Die Redaktion erreichen Sie:', 'pfarrbuero@pr-si-fr.de', 'mailto:pfarrbuero@pr-si-fr.de'),
            const SizedBox(height: 16),
            if (ausgabeLink.isNotEmpty) _buildLinkButton(ausgabeText, ausgabeLink),
            const SizedBox(height: 16),
            const Text(
              'Pfarrei Heilige Familie',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('Alle zwei Monate erscheint eine Beilage zu den Pfarrnachrichten, in der Berichte über Ereignisse in der Pfarrei abgedruckt werden.'),
            _buildContactInfo('Die Redaktion erreichen Sie:', 'pfarrnachrichten-heilige-familie@pr-si-fr.de', 'mailto:pfarrnachrichten-heilige-familie@pr-si-fr.de'),
            const SizedBox(height: 16),
            if (beilageLink.isNotEmpty) _buildLinkButton(beilageText, beilageLink),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo(String label, String value, String url) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Row(
        children: [
          Text('$label '),
          InkWell(
            onTap: () => launchUrl(Uri.parse(url)),
            child: Text(
              value,
              style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkButton(String text, String url) {
    return ElevatedButton(
      onPressed: () => launchUrl(Uri.parse(url)),
      child: Text(text),
    );
  }
}