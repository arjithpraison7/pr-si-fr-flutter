import 'package:flutter/material.dart';
import 'krankennotdienst.dart';
import 'pfarrnachrichten.dart';
import 'gottesdienst.dart';
import 'veranstaltungen.dart';
import 'neues.dart';

class AktuellesPage extends StatefulWidget {
  @override
  _AktuellesPagePageState createState() => _AktuellesPagePageState();
}

class _AktuellesPagePageState extends State<AktuellesPage> {
  String _selectedOption = "Veranstaltungen"; // Default section

  // Mapping options to pages
  Widget _getSelectedPage(String option) {
    switch (option) {
      case "Neues":
        return NeuesPage();
      case "Veranstaltungen":
        return VeranstaltungenPage();
      case "Krankennotdienst":
        return KrankennotdienstPage();
      case "Pfarrnachrichten":
        return PfarrnachrichtenPage();
      case "Gottesdienst":
        return GottesdienstePage();
      default:
        return Center(
          child: Text(
            option,
            style: TextStyle(fontSize: 24),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aktuelles"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Aktuelles",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            _buildDrawerItem("Neues"),
            _buildDrawerItem("Veranstaltungen"),
            _buildDrawerItem("Krankennotdienst"),
            _buildDrawerItem("Pfarrnachrichten"),
            _buildDrawerItem("Gottesdienst"),
          ],
        ),
      ),
      body: _getSelectedPage(_selectedOption),
    );
  }

  Widget _buildDrawerItem(String title) {
    return ListTile(
      title: Text(title),
      onTap: () {
        setState(() {
          _selectedOption = title;
        });
        Navigator.pop(context); // Close drawer after selecting
      },
    );
  }
}
