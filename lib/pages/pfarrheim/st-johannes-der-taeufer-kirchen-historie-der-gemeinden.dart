import 'package:flutter/material.dart';

class StJohannesDerTaeuferKirchenHistorie extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kirchen und Historie der Gemeinden'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'St. Johannes der Täufer',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Die Pfarrei St. Johannes der Täufer wurde am 01. Januar 2020 gegründet und umfasst die Gemeinden St. Michael, St. Marien und St. Bonifatius.',
            ),
            SizedBox(height: 20),
            _buildChurchInfo(
              'St. Michael, Siegen',
              'Kampenstr. 46, 57072 Siegen',
              'Öffnungszeiten: zu den Gottesdienstzeiten und täglich außer montags von 9.30 Uhr – 17.30 Uhr bis zum Gitter',
              'Die St. Michael-Kirche wurde zwischen 1903 und 1906 im Stil einer dreischiffigen romanischen Basilika erbaut. Sie beeindruckt durch ihr Westwerk und die schlanken Kirchtürme, die das Stadtbild von Siegen bis heute prägen.',
            ),
            _buildChurchInfo(
              'St. Marien, Siegen Oberstadt',
              'Löhrstr. 23, 57072 Siegen',
              'Öffnungszeiten: täglich von 10.00 Uhr – 18.00 Uhr',
              'Die St. Marien-Kirche wurde am 22. Juni 1702 als erste katholische Kirche nach der Reformation errichtet. Sie zeichnet sich durch ihren lang gestreckten Rechteckbau und 12 markante Pfeiler im Innenraum aus.',
            ),
            _buildChurchInfo(
              'St. Bonifatius, Kaan-Marienborn',
              'Hauptstr. 83, 57074 Siegen Kaan-Marienborn',
              'Öffnungszeiten: zu den Gottesdienstzeiten und täglich von 10.00 Uhr – 18.00 Uhr bis zum Gitter',
              'Die 1932/1933 errichtete Kirche folgt dem Stil der Saalkirchen mit Elementen des Historismus, der Neugotik und der Neuromantik. Besonders auffällig sind die Sandstein-Elemente im Inneren.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChurchInfo(String name, String address, String openingHours, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          name,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Text('Adresse: $address'),
        Text('Öffnungszeiten: $openingHours'),
        SizedBox(height: 10),
        Text(description),
      ],
    );
  }
}
