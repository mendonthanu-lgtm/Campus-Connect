import 'package:flutter/material.dart';

class AdminAttendanceScreen extends StatefulWidget {
  const AdminAttendanceScreen({super.key});

  @override
  State<AdminAttendanceScreen> createState() => _AdminAttendanceScreenState();
}

class _AdminAttendanceScreenState extends State<AdminAttendanceScreen> {
  final List<Map<String, dynamic>> events = [
    {'id': 1, 'name': 'Annual Tech Conference', 'date': '2024-01-15'},
    {'id': 2, 'name': 'Career Fair 2024', 'date': '2024-01-20'},
    {'id': 3, 'name': 'Science Exhibition', 'date': '2024-01-25'},
    {'id': 4, 'name': 'Workshop Series', 'date': '2024-02-01'},
  ];

  final List<Map<String, dynamic>> users = [
    {'id': 1, 'name': 'John Doe', 'regNumber': 'R12345', 'class': 'B.Tech'},
    {'id': 2, 'name': 'Jane Smith', 'regNumber': 'R12346', 'class': 'BCA'},
  ];

  Map<String, bool> attendance = {};
  int selectedEventIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeAttendance();
  }

  void _initializeAttendance() {
    for (var event in events) {
      for (var user in users) {
        attendance['${event['id']}_${user['id']}'] = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.checklist),
            SizedBox(width: 8),
            Text('Mark Attendance'),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Event Selection
          Container(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Event',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      value: selectedEventIndex,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items: events.asMap().entries.map((entry) {
                        return DropdownMenuItem<int>(
                          value: entry.key,
                          child: Text('${entry.value['name']} - ${entry.value['date']}'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedEventIndex = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Attendance List
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Student Name',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Reg. Number',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Class',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Attendance %',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Present',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final user = users[index];
                          final eventId = events[selectedEventIndex]['id'];
                          final attendanceKey = '${eventId}_${user['id']}';
                          
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.grey.shade200,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    user['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    user['regNumber'],
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Center(
                                    child: Text(
                                      user['class'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Center(
                                    child: Text(
                                      '${_calculateAttendancePercentage(user['id'])}%',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: _getPercentageColor(_calculateAttendancePercentage(user['id'])),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Center(
                                    child: Checkbox(
                                      value: attendance[attendanceKey] ?? false,
                                      onChanged: (value) {
                                        setState(() {
                                          attendance[attendanceKey] = value ?? false;
                                        });
                                      },
                                      activeColor: Colors.blue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Save Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _saveAttendance();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Save Attendance',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _calculateAttendancePercentage(int userId) {
    int totalEvents = events.length;
    int presentCount = 0;
    
    for (var event in events) {
      final attendanceKey = '${event['id']}_$userId';
      if (attendance[attendanceKey] == true) {
        presentCount++;
      }
    }
    
    return totalEvents > 0 ? ((presentCount / totalEvents) * 100).round() : 0;
  }
  
  Color _getPercentageColor(int percentage) {
    if (percentage >= 80) return Colors.green;
    if (percentage >= 60) return Colors.orange;
    return Colors.red;
  }

  void _saveAttendance() {
    final eventName = events[selectedEventIndex]['name'];
    final eventId = events[selectedEventIndex]['id'];
    
    int presentCount = 0;
    for (var user in users) {
      final attendanceKey = '${eventId}_${user['id']}';
      if (attendance[attendanceKey] == true) {
        presentCount++;
      }
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Attendance saved for $eventName! $presentCount students marked present.'),
        backgroundColor: Colors.green,
      ),
    );
  }
}