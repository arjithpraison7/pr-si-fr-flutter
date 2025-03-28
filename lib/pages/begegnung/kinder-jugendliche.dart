import 'package:flutter/material.dart';

class KinderJugendlichePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kinder & Jugendliche')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Deutsche Pfadfinderschaft Sankt Georg — DPSG',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                'Mehr als ein Abenteuer: Pfadfinden bei der Deutschen Pfadfinderschaft Sankt Georg (DPSG) bietet Kindern und Jugendlichen viele Abenteuer:',
              ),
              SizedBox(height: 10),
              Text('- Mit Freundinnen und Freunden Spaß haben'),
              Text('- In der Natur unterwegs sein'),
              Text('- Neues entdecken und ausprobieren'),
              Text('- Gemeinsam in der Gruppe das eigene Umfeld gestalten'),
              SizedBox(height: 10),
              Text(
                'Unser Verständnis für die Welt beruht auf den Grundsätzen des christlichen Glaubens. Selbstverständlich übernehmen Pfadfinderinnen und Pfadfinder auch Verantwortung für die Natur und setzen sich für die Umwelt ein.',
              ),
              SizedBox(height: 20),
              Text(
                'DPSG St. Michael',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text('Informationen unter: www.dpsg-st-michael-siegen.de/uber-uns/'),
              SizedBox(height: 10),
              Text(
                'DPSG St. Peter und Paul',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text('Kontakt: dpsgpeterpaulsiegen@web.de'),
              SizedBox(height: 20),
              Text(
                'Messdienerinnen und Messdiener',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text('Nach der Erstkommunion sind alle eingeladen, als Messdiener zu dienen.'),
              SizedBox(height: 20),
              Text(
                'Nightfever',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                'Nightfever ist eine Initiative junger Christen zwischen 16 und 35 Jahren. Es findet mehrmals im Jahr entweder in St. Marien/ Oberstadt oder in St. Peter-und-Paul, Siegen statt.',
              ),
              SizedBox(height: 20),
              Text(
                'GIG (God is good) — Festival',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text('Ein katholisches Musikfestival für junge Menschen, organisiert von Pater Paulus-Maria Tautz.'),
              SizedBox(height: 20),
              Text(
                'Jugendgruppe Magnificat',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text('Die Jugendgruppe trifft sich jeden Sonntag nach der Abendmesse um 18:00 Uhr in St. Peter und Paul.'),
              Text('Weitere Infos: jugendgruppe.magnificat (Facebook, Instagram) oder magnificat.siegen@gmail.com'),
            ],
          ),
        ),
      ),
    );
  }
}
