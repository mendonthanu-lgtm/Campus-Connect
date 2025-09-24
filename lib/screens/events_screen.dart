import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});
  final List<Map<String, dynamic>> events = const [
    {
      'serial': 1,
      'title': 'Annual Tech Conference',
      'dateTime': 'March 15, 2024 - 9:00 AM',
      'venue': 'Main Auditorium',
      'description':
          'Join us for the biggest tech conference of the year featuring industry leaders and innovative presentations.',
    },
    {
      'serial': 2,
      'title': 'Career Fair 2024',
      'dateTime': 'March 22, 2024 - 10:00 AM',
      'venue': 'Sports Complex',
      'description':
          'Meet with top employers and explore career opportunities across various industries.',
    },
    {
      'serial': 3,
      'title': 'Science Exhibition',
      'dateTime': 'April 5, 2024 - 2:00 PM',
      'venue': 'Science Building',
      'description':
          'Showcase of innovative science projects and research by students and faculty.',
    },
    {
      'serial': 4,
      'title': 'Cultural Night',
      'dateTime': 'April 12, 2024 - 6:00 PM',
      'venue': 'Open Theater',
      'description':
          'Celebrate diversity with performances, food, and cultural displays from around the world.',
    },
    {
      'serial': 5,
      'title': 'Workshop: AI & Machine Learning',
      'dateTime': 'April 20, 2024 - 1:00 PM',
      'venue': 'Computer Lab 1',
      'description':
          'Hands-on workshop covering the fundamentals of AI and machine learning applications.',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.event),
            SizedBox(width: 8),
            Text('Events'),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '#${event['serial']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.event,
                        color: Colors.blue.shade300,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    event['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        event['dateTime'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        event['venue'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    event['description'],
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
