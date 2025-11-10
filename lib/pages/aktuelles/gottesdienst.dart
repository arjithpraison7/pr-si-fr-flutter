import 'package:flutter/material.dart';

// Define GottesdienstEvent class
class GottesdienstEvent {
  final String time;
  final String location;
  final String description;

  GottesdienstEvent({
    required this.time,
    required this.location,
    required this.description,
  });
}

// Main page with the list of Gottesdienste
class GottesdienstePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.purple.shade50, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 120.0,
              floating: false,
              pinned: true,
              backgroundColor: Colors.purple.shade700,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  'Gottesdienste',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                centerTitle: true,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildDaySection(
                    context,
                    'Montag',
                    Icons.calendar_today,
                    Colors.blue,
                    [
                      GottesdienstEvent(
                        time: '07.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Laudes (Morgenlob)',
                      ),
                      GottesdienstEvent(
                        time: '08.30 Uhr',
                        location: 'Hl. Kreuz, Weidenau, Morgenstr. 2',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '17.00 Uhr - 18.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description:
                            'Stille Eucharistische Anbetung (Während dieser Zeit ist die Klosterkirche zum stillen Gebet geöffnet.)',
                      ),
                      GottesdienstEvent(
                        time: '19.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Vesper (Abendlob)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildDaySection(
                    context,
                    'Dienstag',
                    Icons.calendar_today,
                    Colors.green,
                    [
                      GottesdienstEvent(
                        time: '08.15 Uhr',
                        location: 'St. Marien, Freudenberg, Friedenshortstr. 13',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '08.30 Uhr',
                        location: 'St. Bonifatius, Kaan-Marienborn, Karlstr. 14',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '09.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description:
                            'Eucharistiefeier (1. Dienstag im Monat in der Wallfahrtskapelle, sonst in der Klosterkirche)',
                      ),
                      GottesdienstEvent(
                        time: '17.00 Uhr - 18.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description:
                            'Stille Eucharistische Anbetung (Während dieser Zeit ist die Klosterkirche zum stillen Gebet geöffnet.)',
                      ),
                      GottesdienstEvent(
                        time: '18.00 Uhr',
                        location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Vesper (Abendlob)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildDaySection(
                    context,
                    'Mittwoch',
                    Icons.calendar_today,
                    Colors.orange,
                    [
                      GottesdienstEvent(
                        time: '08.00 Uhr',
                        location: 'St. Marien, Geisweid, Hans-Böckler-Platz 12',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '10.00 Uhr',
                        location: 'St. Marien, Siegen, Löhrstr. 23',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '18.00 Uhr',
                        location: 'St. Peter und Paul, Siegen, Peter-Paul-Str. 9',
                        description: 'Rosenkranzgebet',
                      ),
                      GottesdienstEvent(
                        time: '18.30 Uhr',
                        location: 'St. Peter und Paul, Siegen, Peter-Paul-Str. 9',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '19.00 Uhr',
                        location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Vesper (Abendlob)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildDaySection(
                    context,
                    'Donnerstag',
                    Icons.calendar_today,
                    Colors.teal,
                    [
                      GottesdienstEvent(
                        time: '10.00 Uhr',
                        location: 'Marienheim, Weidenau, Weidenauer Str. 28',
                        description: 'Wort-Gottes-Feier, z. Zt. nicht öffentlich',
                      ),
                      GottesdienstEvent(
                        time: '15.00 Uhr',
                        location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Eucharistiefeier in der Wallfahrtskapelle',
                      ),
                      GottesdienstEvent(
                        time: '16.30 Uhr',
                        location: 'Hl. Kreuz, Weidenau, Morgenstr. 2',
                        description: 'Rosenkranzgebet',
                      ),
                      GottesdienstEvent(
                        time: '17.00 Uhr',
                        location: 'Hl. Kreuz, Weidenau, Morgenstr. 2',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '18.00 Uhr',
                        location: 'Eremitage Franziskus, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Vesper (Abendlob)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildDaySection(
                    context,
                    'Freitag',
                    Icons.calendar_today,
                    Colors.indigo,
                    [
                      GottesdienstEvent(
                        time: '07.00 Uhr',
                        location: 'Eremitage, Wilnsdorf-Rödgen, Eremitage 11',
                        description: 'Laudes (Morgenlob) anschl. euch. Anbetung bis 8.00 Uhr',
                      ),
                      GottesdienstEvent(
                        time: '08.30 Uhr',
                        location: 'St. Marien, Eiserfeld, Eichertstr. 7',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '09.00 Uhr',
                        location: 'St. Michael, Siegen, Kampenstr. 46',
                        description: 'Eucharistiefeier',
                      ),
                      GottesdienstEvent(
                        time: '09.00 Uhr',
                        location: 'St. Joseph, Weidenau, Weidenauer Str. 21',
                        description: 'Eucharistiefeier, anschließend Rosenkranzgebet',
                      ),
                      GottesdienstEvent(
                        time: '18.00 Uhr',
                        location: 'St. Joseph, Weidenau, Weidenauer Str. 21',
                        description: 'Eucharistiefeier in polnischer Sprache (1. Freitag im Monat)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySection(
    BuildContext context,
    String day,
    IconData icon,
    MaterialColor color,
    List<GottesdienstEvent> events,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, color.shade50],
          ),
        ),
        child: Column(
          children: [
            // Day Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.shade600,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    day,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            // Events List
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: events.length,
              separatorBuilder: (context, index) => Divider(color: color.shade100),
              itemBuilder: (context, index) {
                final event = events[index];
                return _buildEventItem(event, color);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventItem(GottesdienstEvent event, MaterialColor color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.access_time, color: color.shade700, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.time,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color.shade900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  event.description,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: Colors.red.shade400),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        event.location,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
