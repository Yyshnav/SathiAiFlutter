import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:sathiai/USER/managepatients.dart';
import 'package:sathiai/USER/requestcaregivers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> menuItems = const [
    {"icon": Icons.group_add, "title": "Request Caregivers"},
    {"icon": Icons.local_hospital, "title": "Emergency Contacts"},
    {"icon": Icons.people, "title": "Manage Patients"},
    {"icon": Icons.message, "title": "Complaints & Replies"},
    {"icon": Icons.star, "title": "Add Rating"},
    {"icon": Icons.reviews, "title": "Caretaker Review"},
  ];

  final List<String> carouselImages = [
    "https://picsum.photos/400/200?1",
    "https://picsum.photos/400/200?2",
    "https://picsum.photos/400/200?3",
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // 🔹 Navigation logic
  void _navigateToScreen(BuildContext context, String title) {
    switch (title) {
      case "Request Caregivers":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CaregiversListScreen()),
        );
        break;

      case "Emergency Contacts":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const PlaceholderScreen(title: "Emergency Contacts"),
          ),
        );
        break;

      case "Manage Patients":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ManagePatientsScreen()),
        );
        break;

      case "Complaints & Replies":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const PlaceholderScreen(title: "Complaints & Replies"),
          ),
        );
        break;

      case "Add Rating":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PlaceholderScreen(title: "Add Rating"),
          ),
        );
        break;

      case "Caretaker Review":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const PlaceholderScreen(title: "Caretaker Review"),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Top container with carousel
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF283593),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Welcome Back 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Here’s your caregiver dashboard",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 16),

                  CarouselSlider(
                    options: CarouselOptions(
                      height: 150,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 0.8,
                    ),
                    items: carouselImages.map((img) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          img,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Operations cards
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: menuItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return buildOperationCard(
                    icon: item["icon"],
                    title: item["title"],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BottomNavigationBar(
            backgroundColor: const Color(0xFF283593),
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            type: BottomNavigationBarType.fixed,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOperationCard({required IconData icon, required String title}) {
    return GestureDetector(
      onTap: () => _navigateToScreen(context, title),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: const Color(0xFF283593)),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 Temporary placeholder screens
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF283593),
      ),
      body: Center(
        child: Text(
          "$title Screen Coming Soon!",
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
