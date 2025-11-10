import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/ui_components.dart';

class SeelsorgeteamPage extends StatefulWidget {
  @override
  _SeelsorgeteamPageState createState() => _SeelsorgeteamPageState();
}

class _SeelsorgeteamPageState extends State<SeelsorgeteamPage> {
  final List<SeelsorgeMember> leitung = [
    SeelsorgeMember(
      name: "Karl-Hans Köhle",
      role: "Leitender Pfarrer",
      phone: "0271 880630",
      email: "k.h.koehle@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pfarrer_Koehle.jpg",
    ),
    SeelsorgeMember(
      name: "Peter Grotmann",
      role: "Verwaltungsleiter",
      phone: "0271 3307715",
      email: "verwaltungsleitung@pr-si-fr.de",
      imageUrl: "assets/images/team/Grotmann-2-e1716901143299.jpg",
    ),
    SeelsorgeMember(
      name: "Constanze Dette-Habscheid",
      role: "Gemeindereferentin, Pastorale Koordinatorin",
      phone: "0173 8132074",
      email: "c.habscheid@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Gemeindereferentin_Habschied.jpg",
    ),
  ];


  final List<SeelsorgeMember> inDenPfarreien = [
    SeelsorgeMember(
      name: "Matthias Bauer",
      role: "Diakon",
      phone: "0177 7202717",
      email: "m.bauer@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Diakon_Bauer.jpg",
    ),
    SeelsorgeMember(
      name: "Constanze Dette-Habscheid",
      role: "Gemeindereferentin, Pastorale Koordinatorin",
      phone: "0173 8132074",
      email: "c.habscheid@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Gemeindereferentin_Habschied.jpg",
    ),
    SeelsorgeMember(
      name: "Karl-Hans Köhle",
      role: "Leitender Pfarrer",
      phone: "0271 880630",
      email: "k.h.koehle@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pfarrer_Koehle.jpg",
    ),
    SeelsorgeMember(
      name: "Dr. Janusz Misiewicz",
      role: "Pastor, Seelsorge in polnischer Sprache",
      phone: "0271 2384667",
      email: "j.misiewicz@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Miesiewicz.jpg",
    ),
    SeelsorgeMember(
      name: "Pater Antony Padamattummal, OCarm",
      role: "Pastor",
      phone: "02734 2708011",
      email: "pater.antony@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pater_Padamattummal.jpg",
    ),
    SeelsorgeMember(
      name: "Pater Ruben Pinheiro, OCARM",
      role: "Pastor",
      phone: "02734 2708010",
      email: "pater.ruben@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Pinheiro.jpg",
    ),
    SeelsorgeMember(
      name: "Irmtrud von Plettenberg",
      role: "Gemeindereferentin, Trauerpastoral",
      phone: "0271 77006233",
      email: "i.v.plettenberg@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Gemeindereferentin_von_Plettenberg.jpg",
    ),
    SeelsorgeMember(
      name: "Alexandra Podstawa, OFS",
      role: "Gemeindereferentin",
      phone: "0163 8049416",
      email: "a.podstawa@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Gemeindereferentin_Podstawa.jpg",
    ),
    SeelsorgeMember(
      name: "Ludwig Reffelmann",
      role: "Pfarrer",
      phone: "0271 330770",
      email: "l.reffelmann@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pfarrer_Reffelmann.jpg",
    ),
    SeelsorgeMember(
      name: "Matthias Weissner",
      role: "Diakon",
      phone: "0271 56980",
      email: "m.weissner@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Diakon_Weissner.jpg",
    ),
    SeelsorgeMember(
      name: "Wolfgang Winkelmann",
      role: "Pfarrer im Ruhestand, Geistl. Rat",
      phone: "0271 77005833",
      email: "w.winkelmann@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pfarrer_Winkelmann.jpg",
    ),
  ];

  final List<SeelsorgeMember> Krankenhausseelsorge = [
    SeelsorgeMember(
      name: "Wilfried Loik",
      role: "Pastor, Seelsorge St. Marienkrankenhaus",
      phone: "0271 2312627",
      email: "W.Loik@mariengesellschaft.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Loik.jpg",
    ),
  ];

  final List<SeelsorgeMember> Trauerpastoral = [
    SeelsorgeMember(
      name: "Irmtrud von Plettenberg",
      role: "Gemeindereferentin, Trauerpastoral",
      phone: "0271 77006233",
      email: "i.v.plettenberg@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Gemeindereferentin_von_Plettenberg.jpg",
    ),
  ];

  final List<SeelsorgeMember> SeelsorgeInPolnischerSprache
 = [
    SeelsorgeMember(
      name: "Dr. Janusz Misiewicz",
      role: "Pastor, Seelsorge in polnischer Sprache",
      phone: "0271 2384667",
      email: "j.misiewicz@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Miesiewicz.jpg",
    ),
  ];

  final List<SeelsorgeMember> SeelsorgeInKroatischerSprache = [
    SeelsorgeMember(
      name: "Dr. Ante Komadina",
      role: "Pastor, Seelsorge in kroatischer Sprache",
      phone: "n. v.",
      email: "a.komadina@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Komadina.jpg",
    ),
  ];

  final List<SeelsorgeMember> KatholischeHochschulgemeinde = [
    SeelsorgeMember(
      name: "Jochen Maiworm",
      role: "Referent, Katholische Hochschulgemeinde",
      phone: "0160 4560909",
      email: "info@khg-siegen.de",
      imageUrl: "assets/images/team/PRSF_Referent_Maiworm.jpg",
    ),
  ];

  final List<SeelsorgeMember> EremitageFranziskus = [
    SeelsorgeMember(
      name: "Sr. M. Elisabeth Bäbler",
      role: "Leitung Geistliches Zentrum Eremitage Franziskus",
      phone: "0271 22296052",
      email: "sr.elisabeth@eremitage-franziskus.de",
      imageUrl: "assets/images/team/DSC_5363_Schwester-Elisabeth-scaled-e1681154071535.jpg",
    ),
    SeelsorgeMember(
      name: "Sr. M. Lea Wolbring",
      role: "Hospizseelsorgerin",
      phone: "n. v.",
      email: "sr.lea@eremitage-franziskus.de",
      imageUrl: "assets/images/team/DSC_5353_Schwester-Lea-scaled-e1664721651537.jpg",
    ),
    SeelsorgeMember(
      name: "Markus Püttmann",
      role: "Pastor, K3 Katholische Kirche in der Stadt",
      phone: "0160 90552893",
      email: "puettmann@k3-siegen.de",
      imageUrl: "assets/images/team/PRSF_Pastor_Puettmann.jpg",
    ),
  ];

  final List<SeelsorgeMember> WeiterenDiensten = [
    SeelsorgeMember(
      name: "Pia Biehl",
      role: "Seelsorgliche Begleitung Marien Pflege, Marienheim",
      phone: "0271 7753172",
      email: "p.biehl@mariengesellschaft.de",
      imageUrl: "assets/images/team/PRSF_Pia_Biehl.jpg",
    ),
    SeelsorgeMember(
      name: "Helga Maria Lange",
      role: "Dekanatskirchenmusikerin",
      phone: "0160 4113355",
      email: "h.m.lange@pr-si-fr.de",
      imageUrl: "assets/images/team/PRSF_Kirchenmusikerin_Lange.jpg",
    )
  ];
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            ModernSliverAppBar(
              title: 'Seelsorgeteam',
              color: Colors.blue.shade700,
              expandedHeight: 120,
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  CircularIconHeader(
                    icon: Icons.groups,
                    color: Colors.blue.shade700,
                  ),
                  const SizedBox(height: 24),
                  
                  _buildSection("Leitung", leitung, Colors.purple),
                  _buildSection("In den Pfarreien", inDenPfarreien, Colors.blue),
                  _buildSection(
                      "Krankenhausseelsorge", Krankenhausseelsorge, Colors.red),
                  _buildSection("Trauerpastoral", Trauerpastoral, Colors.grey),
                  _buildSection("Seelsorge in Polnischer Sprache",
                      SeelsorgeInPolnischerSprache, Colors.deepOrange),
                  _buildSection("Seelsorge in Kroatischer Sprache",
                      SeelsorgeInKroatischerSprache, Colors.teal),
                  _buildSection("Katholische Hochschulgemeinde",
                      KatholischeHochschulgemeinde, Colors.green),
                  _buildSection(
                      "Eremitage Franziskus / Wallfahrt / Hospiz Louise von Marillac / K3 Katholische Kirche in der Stadt",
                      EremitageFranziskus,
                      Colors.brown),
                  _buildSection(
                      "In Weiteren Diensten", WeiterenDiensten, Colors.indigo),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
      String title, List<SeelsorgeMember> members, MaterialColor color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        SectionHeader(
          title: title,
          icon: Icons.person_outline,
          color: color.shade600,
        ),
        const SizedBox(height: 16),
        ...members.map((member) => _buildMemberCard(context, member, color)).toList(),
      ],
    );
  }

  Widget _buildMemberCard(
      BuildContext context, SeelsorgeMember member, MaterialColor color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ModernCard(
        elevation: 6,
        gradientColors: [Colors.white, color.shade50],
        child: Column(
          children: [
            // Image with zoom functionality
            GestureDetector(
              onTap: () => _showImageDialog(context, member.imageUrl),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  member.imageUrl,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 220,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color.shade300, color.shade100],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.person, size: 80, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Name
            Text(
              member.name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color.shade900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),

            // Role
            Text(
              member.role,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),

            // Contact Info
            ContactRow(
              icon: Icons.phone,
              label: 'Telefon',
              value: member.phone,
              iconColor: Colors.green.shade600,
              onTap: () => _launchPhone(member.phone),
            ),
            const SizedBox(height: 8),
            ContactRow(
              icon: Icons.email,
              label: 'E-Mail',
              value: member.email,
              iconColor: Colors.blue.shade600,
              onTap: () => _launchEmail(member.email),
            ),
          ],
        ),
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: InteractiveViewer(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.black,
              ),
              padding: const EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 100, color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _launchPhone(String phoneNumber) async {
    final Uri uri = Uri(scheme: "tel", path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }

  void _launchEmail(String email) async {
    final Uri uri = Uri(scheme: "mailto", path: email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $email';
    }
  }
}

class SeelsorgeMember {
  final String name;
  final String role;
  final String phone;
  final String email;
  final String imageUrl;

  SeelsorgeMember({
    required this.name,
    required this.role,
    required this.phone,
    required this.email,
    required this.imageUrl,
  });
}
