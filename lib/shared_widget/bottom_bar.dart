import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/utils/size_utils.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          color: Colors.white,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.v),
            height: 70.v,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, "استقبال", 0),
                _buildNavItem(Icons.calendar_today, "برنامج", 1),
                const SizedBox(width: 48.0), // Space for Floating Button
                _buildNavItem(Icons.task, "مهمة", 2),
                _buildNavItem(Icons.person, "بروفيل", 3),
              ],
            ),
          ),
        ),
        _buildFloatingIcon(currentIndex),
      ],
    );
  }

  Widget _buildFloatingIcon(int index) {
    if (index == 2) return const SizedBox();
    return Positioned(
      top: -22,
      left: _getIconPosition(index),
      child: CircleAvatar(
        backgroundColor: Colors.teal,
        radius: 24,
        child: Icon(
          _getIconForIndex(index),
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }

  double _getIconPosition(int index) {
    switch (index) {
      case 0:
        return 30;
      case 1:
        return 115;
      case 3:
        return 250;
      default:
        return 0;
    }
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.calendar_today;
      case 3:
        return Icons.person;
      default:
        return Icons.task;
    }
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: SizedBox(
        // Remove fixed height to allow flexible constraints
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: currentIndex == index ? Colors.teal : Colors.grey,
              size: 24, // Reduced icon size
            ),
            SizedBox(height: 2.v), // Reduced spacing
            Text(
              label,
              style: GoogleFonts.roboto(
                color: currentIndex == index ? Colors.teal : Colors.grey,
                fontSize: 12.fSize, // Reduced font size
              ),
            ),
          ],
        ),
      ),
    );
  }
}