import 'package:flutter/material.dart';

class AdminPortalScreen extends StatelessWidget {
  const AdminPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample user data
    final List<Map<String, String>> users = [
      {
        "serialNo": "1",
        "name": "John Doe",
        "regNo": "R12345",
        "degree": "B.Tech",
        "year": "2nd Year",
        "email": "john.doe@example.com"
      },
      {
        "serialNo": "2",
        "name": "Jane Smith",
        "regNo": "R12346",
        "degree": "BCA",
        "year": "1st Year",
        "email": "jane.smith@example.com"
      },
      // Add more users here...
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.people),
            SizedBox(width: 8),
            Text("Admin Users"),
          ],
        ),
        backgroundColor: Colors.blueAccent,
        automaticallyImplyLeading: false,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Admin Portal',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              title: const Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Events"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Add Events"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Management"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Users"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Report"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Edit"),
              onTap: () {},
            ),
            ListTile(
              title: const Text("Settings"),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Expanded widget makes the DataTable fill the available space
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 20.0, // Space between columns
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  columns: const [
                    DataColumn(
                      label: Text(
                        "S.No",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "Name",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "Reg.No",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "Degree",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "Year",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        "Email Address",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ],
                  rows: List.generate(users.length, (index) {
                    final user = users[index];
                    return DataRow(
                      color: index.isEven
                          ? WidgetStateProperty.all(Colors.grey.shade200)
                          : WidgetStateProperty.all(Colors.white),
                      cells: [
                        DataCell(Text(user["serialNo"]!)),
                        DataCell(Text(user["name"]!)),
                        DataCell(Text(user["regNo"]!)),
                        DataCell(Text(user["degree"]!)),
                        DataCell(Text(user["year"]!)),
                        DataCell(Text(user["email"]!)),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AdminPortalScreen(),
  ));
}
