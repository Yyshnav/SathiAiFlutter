import 'package:flutter/material.dart';

class ManagePatientsScreen extends StatefulWidget {
  const ManagePatientsScreen({super.key});

  @override
  State<ManagePatientsScreen> createState() => _ManagePatientsScreenState();
}

class _ManagePatientsScreenState extends State<ManagePatientsScreen> {
  // Dummy patients list (replace with API)
  List<Map<String, dynamic>> patients = [
    {
      "name": "John Doe",
      "age": 65,
      "gender": "Male",
      "relation": "Father",
      "medicalHistory": "Diabetes, BP"
    },
    {
      "name": "Anjali Nair",
      "age": 55,
      "gender": "Female",
      "relation": "Mother",
      "medicalHistory": "Asthma"
    },
  ];

  // Controllers for Add/Edit form
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _relationController = TextEditingController();
  final TextEditingController _medicalHistoryController =
      TextEditingController();
  String _gender = "Male";

  void _showPatientForm({Map<String, dynamic>? patient, int? index}) {
    if (patient != null) {
      _nameController.text = patient["name"];
      _ageController.text = patient["age"].toString();
      _relationController.text = patient["relation"];
      _medicalHistoryController.text = patient["medicalHistory"];
      _gender = patient["gender"];
    } else {
      _nameController.clear();
      _ageController.clear();
      _relationController.clear();
      _medicalHistoryController.clear();
      _gender = "Male";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(patient == null ? "Add Patient" : "Edit Patient"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Age"),
              ),
              DropdownButtonFormField<String>(
                value: _gender,
                items: const [
                  DropdownMenuItem(value: "Male", child: Text("Male")),
                  DropdownMenuItem(value: "Female", child: Text("Female")),
                  DropdownMenuItem(value: "Other", child: Text("Other")),
                ],
                onChanged: (value) => setState(() => _gender = value!),
                decoration: const InputDecoration(labelText: "Gender"),
              ),
              TextField(
                controller: _relationController,
                decoration: const InputDecoration(labelText: "Relation"),
              ),
              TextField(
                controller: _medicalHistoryController,
                decoration: const InputDecoration(labelText: "Medical History"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final newPatient = {
                "name": _nameController.text,
                "age": int.tryParse(_ageController.text) ?? 0,
                "gender": _gender,
                "relation": _relationController.text,
                "medicalHistory": _medicalHistoryController.text,
              };

              setState(() {
                if (patient == null) {
                  patients.add(newPatient);
                } else {
                  patients[index!] = newPatient;
                }
              });

              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF283593),
            ),
            child: Text(patient == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  void _deletePatient(int index) {
    setState(() {
      patients.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Patient deleted ❌")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Manage Patients"),
        backgroundColor: const Color(0xFF283593),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: patients.length,
        itemBuilder: (context, index) {
          final patient = patients[index];
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              title: Text(
                patient["name"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF283593),
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Age: ${patient["age"]}"),
                  Text("Gender: ${patient["gender"]}"),
                  Text("Relation: ${patient["relation"]}"),
                  Text("History: ${patient["medicalHistory"]}"),
                ],
              ),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == "Edit") {
                    _showPatientForm(patient: patient, index: index);
                  } else if (value == "Delete") {
                    _deletePatient(index);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: "Edit", child: Text("Edit")),
                  const PopupMenuItem(value: "Delete", child: Text("Delete")),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPatientForm(),
        backgroundColor: const Color(0xFF283593),
        child: const Icon(Icons.add),
      ),
    );
  }
}
