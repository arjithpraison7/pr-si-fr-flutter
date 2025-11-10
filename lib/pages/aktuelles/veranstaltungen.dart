import 'package:flutter/material.dart';

class VeranstaltungenPage extends StatelessWidget {
  final List<Event> events = [
    Event(
      title: 'Festgottesdienst und Matinée in St. Joseph',
      date: DateTime(2025, 11, 9),
      time: '9:45 Uhr',
      location: 'St. Joseph, Weidenauer Str. 21, 57078 Siegen-Weidenau',
      description: '',
    ),
    Event(
      title: 'Kirchenmusikalische Andacht mit dem RoQuiem (Paul Barker)',
      date: DateTime(2025, 11, 16),
      time: '17:00 Uhr',
      location: 'Kapelle Eremitage, Eremitage 11, 57234 Wilnsdorf',
      description: '',
    ),
    Event(
      title: 'Kirchen und Kino — In Liebe, eure Hilde',
      date: DateTime(2025, 11, 19),
      time: '20:00 Uhr',
      location: 'Viktoria Filmtheater, Bernhard-Weiß-Platz 6, Hilchenbach',
      description:
          'Während der Nazidiktatur hilft ein Ehepaar bei den Versuchen, mit einem Funkgerät Pläne der Wehrmacht an die Sowjetunion zu übermitteln. Das erschütternde Drama um die Widerstandskämpferin Hilde Coppi, die 1943 kurz nach der Geburt ihres Sohnes hingerichtet wurde, erzählt in Rückblenden von der Macht der Liebe und Todesmut in dunklen Zeiten. DE 2024',
    ),
    Event(
      title: 'Adventsbasar im Pfarrheim St. Joseph',
      date: DateTime(2025, 11, 22),
      time: '15:00 — 17:00 Uhr',
      location: 'Pfarrheim St. Joseph, Weidenauer Str. 23, 57078 Siegen',
      description:
          'Der Eine Welt Kreis Heilige Familie zusammen mit Namen Jesu Dreis-Tiefenbach lädt ein zum traditionellen Adventsbasar.',
    ),
    Event(
      title: 'Adventsbasar im Pfarrheim St. Joseph',
      date: DateTime(2025, 11, 23),
      time: '11:00 — 16:30 Uhr',
      location: 'Pfarrheim St. Joseph, Weidenauer Str. 23, 57078 Siegen',
      description:
          'Der Eine Welt Kreis Heilige Familie zusammen mit Namen Jesu Dreis-Tiefenbach lädt ein zum traditionellen Adventsbasar.',
    ),
    Event(
      title: 'Adventskonzert in St. Marien Geisweid',
      date: DateTime(2025, 11, 30),
      time: '17:00 Uhr',
      location: 'St. Marien, Hans-Böckler-Platz 12, 57078 Siegen',
      description: '',
    ),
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
            SliverAppBar(
              expandedHeight: 120.0,
              floating: false,
              pinned: true,
              backgroundColor: Colors.blue.shade700,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  'Veranstaltungen',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                centerTitle: true,
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return EventCard(event: events[index]);
                  },
                  childCount: events.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Event {
  final String title;
  final DateTime date;
  final String time;
  final String location;
  final String description;

  Event({
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
  });

  String get formattedDate {
    final months = [
      'Januar',
      'Februar',
      'März',
      'April',
      'Mai',
      'Juni',
      'Juli',
      'August',
      'September',
      'Oktober',
      'November',
      'Dezember'
    ];
    return '${date.day}. ${months[date.month - 1]} ${date.year}';
  }
}

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.0),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          _showEventDetails(context);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, Colors.blue.shade50],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  event.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                ),
                SizedBox(height: 12),
                
                // Date and Time Row
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 16, color: Colors.blue.shade700),
                    SizedBox(width: 8),
                    Text(
                      event.formattedDate,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue.shade800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 16),
                    Icon(Icons.access_time, size: 16, color: Colors.blue.shade700),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        event.time,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                
                // Location
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.red.shade400),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        event.location,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Description preview (if available)
                if (event.description.isNotEmpty) ...[
                  SizedBox(height: 12),
                  Divider(color: Colors.blue.shade100),
                  SizedBox(height: 8),
                  Text(
                    event.description.length > 120
                        ? '${event.description.substring(0, 120)}...'
                        : event.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade800,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Weitere Informationen →',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEventDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                      SizedBox(height: 24),
                      
                      _buildDetailRow(
                        Icons.calendar_today,
                        'Datum',
                        event.formattedDate,
                        Colors.blue.shade700,
                      ),
                      SizedBox(height: 16),
                      
                      _buildDetailRow(
                        Icons.access_time,
                        'Uhrzeit',
                        event.time,
                        Colors.green.shade700,
                      ),
                      SizedBox(height: 16),
                      
                      _buildDetailRow(
                        Icons.location_on,
                        'Ort',
                        event.location,
                        Colors.red.shade400,
                      ),
                      
                      if (event.description.isNotEmpty) ...[
                        SizedBox(height: 24),
                        Divider(),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue.shade700),
                            SizedBox(width: 8),
                            Text(
                              'Beschreibung',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade900,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          event.description,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade800,
                            height: 1.5,
                          ),
                        ),
                      ],
                      
                      SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.close),
                          label: Text('Schließen'),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value, Color iconColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
