import 'package:flutter/material.dart';
import 'seelsorgeteam.dart';
import 'pfarrbeuro.dart';
import 'praevention.dart';
import 'ehrenamt.dart';
import 'pfarrheime.dart';

class MenschenPage extends StatefulWidget {
  @override
  _MenschenPagePageState createState() => _MenschenPagePageState();
}

class _MenschenPagePageState extends State<MenschenPage> {
  String _selectedOption = "Seelsorgeteam"; // Default section

  // Mapping options to pages
  Widget _getSelectedPage(String option) {
    switch (option) {
      case "Seelsorgeteam":
        return SeelsorgeteamPage();
      case "Pfarrbüro":
        return PfarrburoPage();
      case "Prä­ven­ti­on":
        return PraeventionPage();
      case "Ehrenamt":
        return EhrenamtPage();
      case "Pfarr­hei­me & Gemeindehäuser":
        return PfarrheimePage();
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
        title: Text(_selectedOption), // Dynamic title
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  "Menschen",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            _buildDrawerItem("Seelsorgeteam"),
            _buildDrawerItem("Pfarrbüro"),
            _buildDrawerItem("Pfarr­hei­me & Gemeindehäuser"),
            _buildDrawerItem("Prä­ven­ti­on"),
            _buildDrawerItem("Ehrenamt"),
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
          _selectedOption = title; // Update AppBar title dynamically
        });
        Navigator.pop(context); // Close drawer after selecting
      },
    );
  }
}
