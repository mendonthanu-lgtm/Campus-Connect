import 'package:flutter/material.dart';

class ManageEventsScreen extends StatelessWidget {
  const ManageEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data
    final List<Map<String, String>> events = [
      {
        "title": "Debate Competition",
        "venue": "Auditorium",
        "date": "12-08-2025",
        "time": "10:00 AM",
        "description": "Debate on social issues"
      },
      {
        "title": "Hackathon",
        "venue": "Lab 101",
        "date": "15-08-2025",
        "time": "9:00 AM",
        "description": "Coding challenge"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.event_note),
            SizedBox(width: 8),
            Text("Manage Events"),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          border: TableBorder.all(color: Colors.grey),
          headingRowColor: WidgetStateProperty.all(Colors.blue.shade100),
          columns: const [
            DataColumn(label: Text("S.No")),
            DataColumn(label: Text("Event Title")),
            DataColumn(label: Text("Venue")),
            DataColumn(label: Text("Date")),
            DataColumn(label: Text("Time")),
            DataColumn(label: Text("Description")),
            DataColumn(label: Text("Edit")),
            DataColumn(label: Text("Delete")),
          ],
          rows: List.generate(events.length, (index) {
            final event = events[index];
            return DataRow(cells: [
              DataCell(Text((index + 1).toString())),
              DataCell(Text(event["title"]!)),
              DataCell(Text(event["venue"]!)),
              DataCell(Text(event["date"]!)),
              DataCell(Text(event["time"]!)),
              DataCell(Text(event["description"] ?? "")),
              DataCell(
                ElevatedButton(
                  onPressed: () {
                    // Open dialog to edit event
                    _openEditEventDialog(context, event, index);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  child: const Text("Edit"),
                ),
              ),
              DataCell(
                ElevatedButton(
                  onPressed: () {
                    // Later: delete from DB
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${event["title"]} deleted")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text("Delete"),
                ),
              ),
            ]);
          }),
        ),
      ),
    );
  }

  // Function to open the edit dialog
  void _openEditEventDialog(
      BuildContext context, Map<String, String> event, int index) {
    final TextEditingController titleController =
        TextEditingController(text: event["title"]);
    final TextEditingController venueController =
        TextEditingController(text: event["venue"]);
    final TextEditingController dateController =
        TextEditingController(text: event["date"]);
    final TextEditingController timeController =
        TextEditingController(text: event["time"]);
    final TextEditingController descriptionController =
        TextEditingController(text: event["description"]);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Edit Event"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Event Title"),
                ),
                TextField(
                  controller: venueController,
                  decoration: const InputDecoration(labelText: "Venue"),
                ),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: "Date"),
                ),
                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: "Time"),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Cancel the edit
                Navigator.of(context).pop();
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                // Save the edited event (You can update the event in the database here)
                final updatedEvent = {
                  "title": titleController.text,
                  "venue": venueController.text,
                  "date": dateController.text,
                  "time": timeController.text,
                  "description": descriptionController.text,
                };

                // Show a confirmation message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text("Event updated: ${updatedEvent["title"]}")),
                );

                // Close the dialog
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
