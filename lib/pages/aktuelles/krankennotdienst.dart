import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class KrankennotdienstPage extends StatelessWidget {
  const KrankennotdienstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Krankennotdienst'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Der Krankennotdienst ist ein wöchentlich wechselnder Bereitschaftsdienst, '
              'der jeweils am Freitagabend um 20.00 Uhr wechselt.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              'Unter der Telefonnummer erreichen Sie einen Priester aus dem Pastoralen Raum '
              'Siegen-Freudenberg, wenn Sie in einem Notfall seelsorgliche Hilfe benötigen, '
              'etwa für den Empfang des Sakramentes der Krankensalbung.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            _buildPhoneNumber('Priester-Notdienst', '0171 62 54 016'),
            const SizedBox(height: 16),
            const Text(
              'Ist der diensthabende Geistliche unter der angegebenen Nummer nicht erreichbar, '
              'informieren Sie ihn bitte über das St. Marienkrankenhaus. Von dort wird er verständigt.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            _buildPhoneNumber('St. Marienkrankenhaus', '0271 2310'),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneNumber(String title, String number) {
    return Row(
      children: [
        const Icon(Icons.phone, color: Colors.blue),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '$title: $number',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.call, color: Colors.green),
          onPressed: () => _callNumber(number),
        ),
      ],
    );
  }

  Future<void> _callNumber(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    if (await canLaunch(uri.toString())) {
      await launch(uri.toString());
    } else {
      throw 'Could not launch $number';
    }
  }
}
