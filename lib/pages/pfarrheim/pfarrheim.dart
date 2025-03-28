import 'package:flutter/material.dart';
import 'pastoraler-raum-entstehung.dart';
import 'pastoraler-raum-gremien.dart';
import 'st-johannes-der-taeufer-kirchen-historie-der-gemeinden.dart';
import 'st-johannes-der-taeufer-gremien.dart';
import 'st-johannes-der-taeufer-gruppen-verbaende.dart';
import 'heilige-familie-gremien.dart';
import 'heilige-familie-gruppen-verbaende.dart';
import 'heilige-familie-kirchen-historie-der-gemeinden.dart';
import 'christkoenig-gremien.dart';
import 'christkoenig-gruppen-verbaende.dart';
import 'christkoenig-kirchen-historie-der-gemeinden.dart';

// Pages for each subcategory
class EntstehungPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Entstehung')),
      body: Center(child: Text('Content for Entstehung')),
    );
  }
}

class GremienPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gremien')),
      body: Center(child: Text('Content for Gremien')),
    );
  }
}

// Repeat for other subcategories...

class PfarrheimPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pfarrheim')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Pfarrheim Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ExpansionTile(
              title: Text('Pastoraler Raum'),
              children: [
                ListTile(
                  title: Text('Entstehung'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PastoralerRaumEntstehung()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gremien'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PastoralerRaumGremien()),
                    );
                  },
                ),
              ],
            ),
            ExpansionTile(
              title: Text('St. Johannes der Täufer'),
              children: [
                ListTile(
                  title: Text('Kirchen & Historie der Gemeinden'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StJohannesDerTaeuferKirchenHistorie()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gremien'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StJohannesDerTaeuferGremien()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gruppen & Verbände'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StJohannesDerTaeuferGruppenVerbaende()),
                    );
                  },
                ),
              ],
            ),
            ExpansionTile(
              title: Text('Christ König'),
              children: [
                ListTile(
                  title: Text('Kirchen & Historie der Gemeinden'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ChristkoenigKirchenHistorieDerGemeinden()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gremien'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ChristkoenigGremien()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gruppen & Verbände'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ChristkoenigGruppenVerbaende()),
                    );
                  },
                ),
              ],
            ),
            ExpansionTile(
              title: Text('Heilige Familie'),
              children: [
                ListTile(
                  title: Text('Kirchen & Historie der Gemeinden'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HeiligeFamilieKirchenHistorie()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gremien'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HeiligeFamilieGremien()),
                    );
                  },
                ),
                ListTile(
                  title: Text('Gruppen & Verbände'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HeiligeFamilieGruppenVerbaende()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: Center(
        child: Text('Welcome to the Pfarrheim! Choose a category from the sidebar.'),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: PfarrheimPage(),
  ));
}
