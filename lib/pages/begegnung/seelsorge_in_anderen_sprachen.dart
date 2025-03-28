import 'package:flutter/material.dart';

class SeelsorgeInAnderenSprachenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Seelsorge in anderen Sprachen"),
      ),
      body: ListView(
        children: [
          _buildExpandableTile(
            context,
            "Polnische Katholische Mission (PKM)",
            "Details about Polnische Katholische Mission...",
          ),
          _buildExpandableTile(
            context,
            "Katholisch Kroatische Mission (KKM)",
            "Details about Katholisch Kroatische Mission...",
          ),
          _buildExpandableTile(
            context,
            "Spanischsprachige Gemeinde Siegerland e.V.",
            "Details about Spanischsprachige Gemeinde Siegerland...",
          ),
          _buildExpandableTile(
            context,
            "Stelle Chiare e.V. – Förderverein der italienischen Kultur",
            "Details about Stelle Chiare e.V. – Förderverein der italienischen Kultur...",
          ),
          _buildExpandableTile(
            context,
            "Ukrainische Gemeinde",
            "Details about Ukrainische Gemeinde...",
          ),
          _buildExpandableTile(
            context,
            "Aramäische Gemeinde",
            "Details about Aramäische Gemeinde...",
          ),
          _buildExpandableTile(
            context,
            "Albanische Gemeinde",
            "Details about Albanische Gemeinde...",
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableTile(BuildContext context, String title, String details) {
    return ExpansionTile(
      title: Text(title),
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(details),
        ),
      ],
    );
  }
}
