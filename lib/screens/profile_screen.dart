import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Profile data state - initialized as empty
  String name = 'Thanya';
  String regNo = 'REG2024001';
  String program = 'Computer Science';
  String year = '2nd Year';
  String mobile = '9876543210';
  String email = 'thanya@example.com';

  // Text controllers for edit dialog
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _regNoController = TextEditingController();
  final TextEditingController _programController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _selectedYear = '2nd Year';

  @override
  void dispose() {
    // Clean up controllers
    _nameController.dispose();
    _regNoController.dispose();
    _programController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _showEditDialog() {
    // Set current values in controllers (will be empty initially)
    _nameController.text = name;
    _regNoController.text = regNo;
    _programController.text = program;
    _mobileController.text = mobile;
    _emailController.text = email;
    _selectedYear = year;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter your name',
                ),
              ),
              TextField(
                controller: _regNoController,
                decoration: const InputDecoration(
                  labelText: 'Registration Number',
                  hintText: 'Enter your registration number',
                ),
              ),
              TextField(
                controller: _programController,
                decoration: const InputDecoration(
                  labelText: 'Degree Program',
                  hintText: 'Enter your degree program',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedYear,
                decoration: const InputDecoration(
                  labelText: 'Year',
                ),
                items: const [
                  DropdownMenuItem(value: '1st Year', child: Text('1st Year')),
                  DropdownMenuItem(value: '2nd Year', child: Text('2nd Year')),
                  DropdownMenuItem(value: '3rd Year', child: Text('3rd Year')),
                ],
                onChanged: (value) {
                  _selectedYear = value!;
                },
              ),
              TextField(
                controller: _mobileController,
                decoration: const InputDecoration(
                  labelText: 'Mobile Number',
                  hintText: 'Enter your mobile number',
                ),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'Enter your email address',
                ),
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                name = _nameController.text;
                regNo = _regNoController.text;
                program = _programController.text;
                year = _selectedYear;
                mobile = _mobileController.text;
                email = _emailController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully!')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.person),
            SizedBox(width: 8),
            Text('Profile'),
          ],
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: _showEditDialog,
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Picture
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            // Profile Information Cards
            _buildInfoCard('Name', name),
            _buildInfoCard('Registration Number', regNo),
            _buildInfoCard('Degree Program', program),
            _buildInfoCard('Year', year),
            _buildInfoCard('Mobile Number', mobile),
            _buildInfoCard('Email', email),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.blue,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value.isEmpty ? 'Not set' : value,
                style: TextStyle(
                  fontSize: 16,
                  color: value.isEmpty ? Colors.grey : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
