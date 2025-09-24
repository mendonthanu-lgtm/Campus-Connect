import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final String currentUserRegNumber = 'REG2024001';
  
  final List<Map<String, dynamic>> allAttendanceData = [
    {
      'name': 'John Doe',
      'regNumber': 'REG2024001',
      'eventTitle': 'Annual Tech Conference',
      'isPresent': false,
    },
    {
      'name': 'John Doe',
      'regNumber': 'REG2024001',
      'eventTitle': 'Career Fair 2024',
      'isPresent': true,
    },
    {
      'name': 'John Doe',
      'regNumber': 'REG2024001',
      'eventTitle': 'Science Exhibition',
      'isPresent': true,
    },
    {
      'name': 'John Doe',
      'regNumber': 'REG2024001',
      'eventTitle': 'Workshop Series',
      'isPresent': false,
    },
    {
      'name': 'John Doe',
      'regNumber': 'REG2024001',
      'eventTitle': 'Sports Day',
      'isPresent': true,
    },
  ];
  
  List<Map<String, dynamic>> get userAttendanceData {
    return allAttendanceData.where((data) => data['regNumber'] == currentUserRegNumber).toList();
  }
  
  int get presentCount => userAttendanceData.where((data) => data['isPresent'] == true).length;
  int get absentCount => userAttendanceData.where((data) => data['isPresent'] == false).length;
  int get totalEvents => userAttendanceData.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.how_to_reg),
            SizedBox(width: 8),
            Text('My Attendance'),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header Card
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.person, color: Colors.blue),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Attendance Summary for $currentUserRegNumber',
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Pie Chart Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Attendance Overview',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: CustomPieChart(
                        presentCount: presentCount,
                        absentCount: absentCount,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatCard('Total Events', totalEvents.toString(), Colors.blue),
                        _buildStatCard('Present', presentCount.toString(), Colors.green),
                        _buildStatCard('Absent', absentCount.toString(), Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Event Details Card
            Card(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16.0),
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
                          flex: 3,
                          child: Text(
                            'Event Name',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'Status',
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
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: userAttendanceData.length,
                    itemBuilder: (context, index) {
                      final event = userAttendanceData[index];
                      return Container(
                        padding: const EdgeInsets.all(16.0),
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
                              flex: 3,
                              child: Text(
                                event['eventTitle'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: event['isPresent'] ? Colors.green : Colors.red,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    event['isPresent'] ? 'Present' : 'Absent',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomPieChart extends StatelessWidget {
  final int presentCount;
  final int absentCount;

  const CustomPieChart({
    super.key,
    required this.presentCount,
    required this.absentCount,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, double> dataMap = {
      "Present": presentCount.toDouble(),
      "Absent": absentCount.toDouble(),
    };
    return PieChart(
      dataMap: dataMap,
      colorList: [Colors.green, Colors.red],
      chartType: ChartType.disc,
      chartRadius: 100,
      legendOptions: const LegendOptions(
        showLegends: true,
        legendPosition: LegendPosition.bottom,
      ),
      chartValuesOptions: const ChartValuesOptions(
        showChartValuesInPercentage: true,
      ),
    );
  }
}