import 'package:flutter/material.dart';

class CaritativeEinrichtungenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Caritative Einrichtungen"),
      ),
      body: ListView(
        children: [
          _buildExpandableTile(
            context,
            "Atempause Hüttental – Ökumenischer Entlastungsdienst e.V.",
            "Details about Atempause Hüttental...",
          ),
          _buildExpandableTile(
            context,
            "Caritas-Verband Siegen-Wittgenstein e.V.",
            "Details about Caritas-Verband Siegen-Wittgenstein...",
          ),
          _buildExpandableTile(
            context,
            "Ambulante ökumenische Hospizhilfe",
            "Details about Ambulante ökumenische Hospizhilfe...",
          ),
          _buildExpandableTile(
            context,
            "Caritas-Konferenzen der Pfarreien",
            "Details about Caritas-Konferenzen...",
          ),
          _buildExpandableTile(
            context,
            "Katholische Ehe‑, Familien- und Lebensberatung",
            "Details about Katholische Ehe‑, Familien- und Lebensberatung...",
          ),
          _buildExpandableTile(
            context,
            "Malteser Hilfsdienst e.V.",
            "Details about Malteser Hilfsdienst...",
          ),
          _buildExpandableTile(
            context,
            "MMM — Malteser Medizin für Menschen ohne Krankenversicherung",
            "Details about MMM — Malteser Medizin...",
          ),
          _buildExpandableTile(
            context,
            "Sozialdienst katholischer Frauen e.V. Siegen",
            "Details about Sozialdienst katholischer Frauen...",
          ),
          _buildExpandableTile(
            context,
            "Telefonseelsorge",
            "Details about Telefonseelsorge...",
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
