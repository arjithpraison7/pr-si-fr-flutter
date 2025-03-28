import 'package:flutter/material.dart';

class EhrenamtPage extends StatelessWidget {
  const EhrenamtPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ehrenamt im Pastoralen Raum Siegen-Freudenberg'),
      ),
      body: ListView(
        children: [
          _buildImageSection(),
          _buildTextSection(),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset('assets/your_image.png'), // Replace with your image path
    );
  }

  Widget _buildTextSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Sie sind aus dem Leben der Gemeinden im Pastoralen Raum Siegen-Freudenberg nicht wegzudenken: Menschen, die sich ehrenamtlich engagieren. Sie sorgen, gemeinsam mit den hauptamtlichen Mitarbeiterinnen und Mitarbeitern, für ein ausgewogenes und vielfältiges Leben in den Gemeinden und Einrichtungen unseres Pastoralen Raumes.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Die Möglichkeiten des Engagements sind dabei sehr breit gefächert. Jede und jeder soll bei der Einbringung der je eigenen Charismen und Begabungen unterstützt und gefördert werden. In einem gemeinsamen Miteinander von Ehrenamt und Hauptamt kann und wird das kirchliche Leben in unserem Pastoralen Raum in eine gute Zukunft geführt.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Im „Zukunftsbild“ des Erzbistums Paderborn heißt es: „Ehrenamtliches Engagement kann eine Möglichkeit sein, die eigenen Talente zu entfalten und auf diese Weise der eigenen Berufung nachzuspüren und diese zu entdecken. Dazu gehört, dass sie ihre eigene Kreativität, Vorstellungen und Bedürfnisse realisieren und Verantwortung übernehmen wollen.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Der Pastorale Raum Siegen-Freudenberg möchte dafür die Möglichkeiten und die Unterstützung anbieten.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
