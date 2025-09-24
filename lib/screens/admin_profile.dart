import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Profile data state - initialized as empty
  String name = 'Stela';
  String designation = 'Assistant Professor';
  String college = 'Nitte University';
  String dateOfBirth = '01/01/2000';
  String gender = 'Female';
  String mobileNo = '1234567890';
  String email = 'stela@gmail.com';

  // Text controllers for edit dialog
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _designationController = TextEditingController();
  final TextEditingController _collegeController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    // Clean up controllers
    _nameController.dispose();
    _designationController.dispose();
    _collegeController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _showEditDialog() {
    // Set current values in controllers (will be empty initially)
    _nameController.text = name;
    _designationController.text = designation;
    _collegeController.text = college;
    _dobController.text = dateOfBirth;
    _genderController.text = gender;
    _mobileController.text = mobileNo;
    _emailController.text = email;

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
                controller: _designationController,
                decoration: const InputDecoration(
                  labelText: 'Designation',
                  hintText: 'Enter your designation',
                ),
              ),
              TextField(
                controller: _collegeController,
                decoration: const InputDecoration(
                  labelText: 'College',
                  hintText: 'Enter your college name',
                ),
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
                controller: _dobController,
                decoration: const InputDecoration(
                  labelText: 'Date of Birth',
                  hintText: 'Enter your date of birth',
                ),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: _genderController,
                decoration: const InputDecoration(
                  labelText: 'Gender',
                  hintText: 'Enter your gender',
                ),
                keyboardType: TextInputType.text,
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
                designation = _designationController.text;
                college = _collegeController.text;
                dateOfBirth = _dobController.text;
                gender = _genderController.text;
                mobileNo = _mobileController.text;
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
            Icon(Icons.admin_panel_settings),
            SizedBox(width: 8),
            Text('Admin Profile'),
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
            _buildInfoCard('Designation', designation),
            _buildInfoCard('College', college),
            _buildInfoCard('Date of Birth', dateOfBirth),
            _buildInfoCard('Gender', gender),
            _buildInfoCard('Mobile Number', mobileNo),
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
