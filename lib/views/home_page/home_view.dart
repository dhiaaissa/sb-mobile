import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/shared_widget/bottom_bar.dart';
import 'package:sabeel/utils/size_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // To track selected tab

  final List<Widget> _pages = [
    const Center(child: Text("صفحة الاستقبال")),
    const Center(child: Text("صفحة البرنامج")),
    const Center(child: Text("صفحة المهمة")),
    const Center(child: Text("الملف الشخصي")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Display selected tab content
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal, // Customize as needed
        onPressed: () {
          _onItemTapped(2); // Navigate to the "Task" page
        },
        child: const Icon(Icons.gpp_good, size: 30, color: Colors.white), // Middle floating button icon
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
