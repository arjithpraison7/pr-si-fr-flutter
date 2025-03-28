import 'package:flutter/material.dart';

class PfarrheimePage extends StatelessWidget {
  const PfarrheimePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pfarrheime & Gemeindehäuser'),
      ),
      body: ListView(
        children: [
          _buildPfarreiSection('Pfarrei St. Johannes der Täufer', [
            _buildPfarrheim(
              'Pfarrheim St. Marien, Siegen',
              'Häutebachweg 5\n57072 Siegen',
              'Nähere Informationen erhalten Sie im Pfarrbüro St. Marien bei Frau Karin Kringe\nTel.: 0271 53226',
            ),
            _buildPfarrheim(
              'Pfarrheim St. Michael, Siegen',
              'Sankt-Michael-Straße 5\n57072 Siegen',
              'Nähere Informationen erhalten Sie im Pfarrbüro St. Michael\nTel.: 0271 41977',
            ),
            _buildPfarrheim(
              'Pfarrheim St. Bonifatius, Kaan-Marienborn',
              'Karlstr. 14\n57074 Siegen',
              'Tel.: 0271 2504120\n+ Download Flyer\nHausmeister: Familie Hillebrand\nTel.: 0271 64242\nMobil: 0171 8474734',
              hasFlyer: true,
            ),
          ]),
          _buildPfarreiSection('Pfarrei Christkönig', [
            _buildPfarrheim(
              'Pfarrheim St. Peter und Paul',
              'Kreutzstr. 10\n57074 Siegen',
              'Hausmeisterin: Frau Barbara Schröder\nTel.: 0271 58600991',
            ),
            _buildPfarrheim(
              'Pfarrheim St. Marien, Eiserfeld',
              'Lindenstr. 17\n57080 Siegen',
              'Hausmeisterin: Frau Corina Schom\nTel.: 0271 2381453',
            ),
            _buildPfarrheim(
              'Pfarrheim Heilig Geist, Seelbach',
              'Bubergstr. 83\n57074 Siegen',
              '',
            ),
            _buildPfarrheim(
              'Pfarrheim St. Liborius, Niederschelden',
              'Maccostr. 11\n57080 Siegen',
              'Hausmeister: Herr Dirk Schlemper\nTel.: 0171 4777951',
            ),
            _buildPfarrheim(
              'Pfarrheim St. Lukas, Fischbacherberg',
              'Gleiwitzerstr. 38\n57072 Siegen',
              '',
            ),
          ]),
          _buildPfarreiSection('Pfarrei Heilige Familie', [
            _buildPfarrheim(
              'Pfarrheim St. Joseph, Weidenau',
              'Weidenauer Str. 23\n57078 Siegen',
              'Vermietung: Frau Tosic\nTel.: +49 176 57077192\nHausmeister: Herr Rainer Schlabach\nTel.: 0271 7753182',
            ),
            _buildPfarrheim(
              'Gemeindehaus St. Marien, Freudenberg',
              'Friedenshortstraße 15 a\n57258 Freudenberg',
              '',
            ),
            _buildPfarrheim(
              'Gemeindehaus St. Marien, Geisweid',
              'Hans-Böckler-Platz 12\n57078 Siegen',
              'Vermietung: N.N\nTel.: -',
            ),
            _buildPfarrheim(
              'Gemeindehaus Hl. Kreuz, Weidenau',
              'Im Kalten Born 1\n57076 Siegen',
              'Vermietung: Kontakt über das Pfarrbüro',
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildPfarreiSection(String title, List<Widget> pfarrheime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        ...pfarrheime,
      ],
    );
  }

  Widget _buildPfarrheim(String title, String address, String additionalInfo, {bool hasFlyer = false}) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(address),
                const SizedBox(height: 8),
                if (additionalInfo.isNotEmpty) Text(additionalInfo),
                const SizedBox(height: 8),
                if (hasFlyer) _buildDownloadFlyer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadFlyer() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.download),
          onPressed: () {
            // Add functionality for downloading the flyer here
          },
        ),
        const Text('Download Flyer'),
      ],
    );
  }
}
