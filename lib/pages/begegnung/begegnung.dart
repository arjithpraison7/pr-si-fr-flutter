import 'package:flutter/material.dart';
import 'familie.dart';
import 'kinder-jugendliche.dart';
import 'erwaschene.dart';
import 'kirchenmusik.dart';
import 'tageseinrichtungen-fuer-kinder.dart';
import 'caritative_einrichtungen.dart';
import 'seelsorge_in_anderen_sprachen.dart';
import 'orte-der-seelsorge-geistliches-zentrum-eremitage-franziskus.dart';
import 'orte-der-seelsorge-k3-katholische-kirche-in-der-stadt.dart';
import 'orte-der-seelsorge-katholische-hochschulgemeinde.dart';
import 'orte-der-seelsorge-kolumbariumskirche-heilig-kreuz.dart';
import 'orte-der-seelsorge-marienhospiz-louise-von-marillac.dart';
import 'orte-der-seelsorge-pilgerseelsorge.dart';
import 'orte-der-seelsorge-seelsorge-in-kliniken.dart';
import 'orte-der-seelsorge-seelsorge-in-senioren-und-pflegeeinrichtungen.dart';
import 'orte-der-seelsorge-wallfahrtsanlage-eremitage.dart';


class BegegnungPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Begegnung')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Begegnung Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ExpansionTile(
              title: Text('Weitere Orte der Seelsorge'),
              children: [
                ListTile(
                  title: Text('Geistliches Zentrum Eremitage Franziskus'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  GeistlichesZentrumEremitagePage()),
                    );
                  },
                ),
                ListTile(
                  title: Text('K3 Katholische Kirche in der Stadt'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  K3KatholischeKircheInDerStadt()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Katholische Hochschulgemeinde'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  KatholischeHochschulgemeindePage()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Kolumbariumskirche Heilig Kreuz'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  KolumbariumskircheHeiligKreuzPage()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Marienhospiz Louise von Marillac'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  MarienHospizLouiseVonMarillacPage()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Wallfahrtsanlage Eremitage'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  WallfahrtsanlageEremitagePage()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Pilgerseelsorge'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  Pilgerseelsorge()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Seelsorge in Senioren- und Pflegeeinrichtungen'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  SeelsorgeInSeniorenUndPflegeeinrichtungen()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Seelsorge in Kliniken'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  SeelsorgeInKliniken()),
                    );
                  },
                ),
              ],
            ),
            ListTile(
              title: Text('Familie'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FamiliePage()),
                );
              },
            ),
            ListTile(
              title: Text('Kinder und Jugendliche'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KinderJugendlichePage()),
                );
              },
            ),
            ListTile(
              title: Text('Erwachsene'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ErwachsenePage()),
                );
              },
            ),
            ListTile(
              title: Text('Kirchen Musik'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KirchenmusikPage()),
                );
              },
            ),
            ListTile(
              title: Text('Tageseinrichtungen für Kinder'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TageseinrichtungenFuerKinder()),
                );
              },
            ),
            ListTile(
              title: Text('Caritative Einrichtungen'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CaritativeEinrichtungenPage()),
                );
              },
            ),
            ListTile(
              title: Text('Seelsorge in anderen Sprachen'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SeelsorgeInAnderenSprachenPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text('Welcome to the Begegnung Page! Choose a category from the sidebar.'),
      ),
    );
  }

  ListTile _buildMenuItem(BuildContext context, String title) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PlaceholderPage(title: title)),
        );
      },
    );
  }

  ListTile _buildSubMenuItem(BuildContext context, String title) {
    return ListTile(
      title: Text(title, style: TextStyle(fontSize: 14)),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PlaceholderPage(title: title)),
        );
      },
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;
  PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Content for $title')),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: BegegnungPage(),
  ));
}
