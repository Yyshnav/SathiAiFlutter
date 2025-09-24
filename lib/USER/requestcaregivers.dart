import 'package:flutter/material.dart';

class CaregiversListScreen extends StatefulWidget {
  const CaregiversListScreen({super.key});

  @override
  State<CaregiversListScreen> createState() => _CaregiversListScreenState();
}

class _CaregiversListScreenState extends State<CaregiversListScreen> {
  // Dummy caregiver data (replace with API response later)
  List<Map<String, dynamic>> caregivers = [
    {
      "name": "Alice Johnson",
      "age": 28,
      "gender": "Female",
      "email": "alice@example.com",
      "phone": "+91 9876543210",
      "address": "123 Main Street, Kochi",
      "requested": false,
    },
    {
      "name": "Rahul Nair",
      "age": 32,
      "gender": "Male",
      "email": "rahul@example.com",
      "phone": "+91 9988776655",
      "address": "MG Road, Trivandrum",
      "requested": true,
    },
  ];

  void toggleRequest(int index) {
    setState(() {
      caregivers[index]["requested"] = !caregivers[index]["requested"];
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(caregivers[index]["requested"]
            ? "Request sent to ${caregivers[index]["name"]} ✅"
            : "Request cancelled ❌"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Available Caregivers"),
        backgroundColor: const Color(0xFF283593),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: caregivers.length,
        itemBuilder: (context, index) {
          final caregiver = caregivers[index];
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    caregiver["name"],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF283593),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text("Age: ${caregiver["age"]}"),
                  Text("Gender: ${caregiver["gender"]}"),
                  Text("Email: ${caregiver["email"]}"),
                  Text("Phone: ${caregiver["phone"]}"),
                  Text("Address: ${caregiver["address"]}"),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      caregiver["requested"]
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "Requested",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : ElevatedButton(
                              onPressed: () => toggleRequest(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF283593),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text("Request"),
                            ),
                    ],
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
