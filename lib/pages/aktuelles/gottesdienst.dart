import 'package:flutter/material.dart';

// Define GottesdienstEvent class
class GottesdienstEvent {
  final String time;
  final String location;
  final String description;

  GottesdienstEvent({required this.time, required this.location, required this.description});
}

// Define GottesdienstSection class
class GottesdienstSection extends StatelessWidget {
  final String title;
  final List<GottesdienstEvent> events;

  GottesdienstSection({required this.title, required this.events});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Column(
          children: events.map((event) {
            return ListTile(
              title: Text(event.time),
              subtitle: Text('${event.location}\n${event.description}'),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// Main page with the list of Gottesdienste
class GottesdienstePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gottesdienste'),
      ),
      body: ListView(
        children: [
          GottesdienstSection(title: 'Gottesdienste am Montag', events: [
            GottesdienstEvent(time: '07.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Laudes (Morgenlob)'),
            GottesdienstEvent(time: '08.30 Uhr', location: 'Hl. Kreuz, Weidenau, Morgenstr. 2', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '17.00 Uhr - 18.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Stille Eucharistische Anbetung (Während dieser Zeit ist die Klosterkirche zum stillen Gebet geöffnet.)'),
            GottesdienstEvent(time: '19.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Vesper (Abendlob)'),
          ]),
          GottesdienstSection(title: 'Gottesdienste am Dienstag', events: [
            GottesdienstEvent(time: '08.15 Uhr', location: 'St. Marien, Freudenberg, Friedenshortstr. 13', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '08.30 Uhr', location: 'St. Bonifatius, Kaan-Marienborn, Karlstr. 14', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '09.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Eucharistiefeier (1. Dienstag im Monat in der Wallfahrtskapelle, sonst in der Klosterkirche)'),
            GottesdienstEvent(time: '17.00 Uhr - 18.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Stille Eucharistische Anbetung (Während dieser Zeit ist die Klosterkirche zum stillen Gebet geöffnet.)'),
            GottesdienstEvent(time: '18.00 Uhr', location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11', description: 'Vesper (Abendlob)'),
          ]),
          GottesdienstSection(title: 'Gottesdienste am Mittwoch', events: [
            GottesdienstEvent(time: '08.00 Uhr', location: 'St. Marien, Geisweid, Hans-Böckler-Platz 12', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '10.00 Uhr', location: 'St. Marien, Siegen, Löhrstr. 23', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '18.00 Uhr', location: 'St. Peter und Paul, Siegen, Peter-Paul-Str. 9', description: 'Rosenkranzgebet'),
            GottesdienstEvent(time: '18.30 Uhr', location: 'St. Peter und Paul, Siegen, Peter-Paul-Str. 9', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '19.00 Uhr', location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11', description: 'Vesper (Abendlob)'),
          ]),
          GottesdienstSection(title: 'Gottesdienste am Donnerstag', events: [
            GottesdienstEvent(time: '10.00 Uhr', location: 'Marienheim, Weidenau, Weidenauer Str. 28', description: 'Wort-Gottes-Feier, z. Zt. nicht öffentlich'),
            GottesdienstEvent(time: '15.00 Uhr', location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11', description: 'Eucharistiefeier in der Wallfahrtskapelle'),
            GottesdienstEvent(time: '16.30 Uhr', location: 'Hl. Kreuz, Weidenau, Morgenstr. 2', description: 'Rosenkranzgebet'),
            GottesdienstEvent(time: '17.00 Uhr', location: 'Hl. Kreuz, Weidenau, Morgenstr. 2', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '18.00 Uhr', location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11', description: 'Vesper (Abendlob)'),
          ]),
          GottesdienstSection(title: 'Gottesdienste am Freitag', events: [
            GottesdienstEvent(time: '07.00 Uhr', location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11', description: 'Laudes (Morgenlob) anschl. euch. Anbetung bis 8.00 Uhr'),
            GottesdienstEvent(time: '08.30 Uhr', location: 'St. Marien, Eiserfeld, Eichertstr. 7', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '09.00 Uhr', location: 'St. Michael, Siegen, Kampenstr. 46', description: 'Eucharistiefeier'),
            GottesdienstEvent(time: '09.00 Uhr', location: 'St. Joseph, Weidenau, Weidenauer Str. 21', description: 'Eucharistiefeier, anschließend Rosenkranzgebet'),
            GottesdienstEvent(time: '18.00 Uhr', location: 'St. Joseph, Weidenau, Weidenauer Str. 21', description: 'Eucharistiefeier in polnischer Sprache (1. Freitag im Monat)'),
          ]),
        ],
      ),
    );
  }
}
