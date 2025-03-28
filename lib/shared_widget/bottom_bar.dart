import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sabeel/consts/colors.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.shifting,
      items: <BottomNavigationBarItem>[
        _buildNavItem(Icons.home, 'استقبال', 0),
        _buildNavItem(Icons.assignment, ' فرص', 1),
        _buildNavItem(FontAwesomeIcons.bullseye, 'الموارد', 2,svgPicture: "assets/svg_icons/persons_icon.svg"),
        _buildNavItem(Icons.account_balance_rounded, 'المهام', 3,svgPicture: "assets/svg_icons/mission_icon.svg"),
      ],
      currentIndex: currentIndex,
      selectedItemColor: light_green,
      unselectedItemColor: neutral300,
      backgroundColor: primary40,
      selectedIconTheme: const IconThemeData(size: 30),
      unselectedIconTheme: const IconThemeData(size: 24),
      selectedLabelStyle: GoogleFonts.roboto(fontWeight: FontWeight.bold),
      unselectedLabelStyle: GoogleFonts.roboto(fontWeight: FontWeight.normal),
      onTap: onTap,
    );
  }

  /// Helper method to build navigation items with a circular background on selection
  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index,{String? svgPicture}) {
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.translationValues(
          0,
          currentIndex == index ? -10 : 0, // Move up when selected
          0,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (currentIndex == index)
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: light_green,
                  shape: BoxShape.circle,
                ),
              ),
            svgPicture == null ?
            Icon(
              icon,
              color: currentIndex == index ? Colors.white : neutral300,
            ):SvgPicture.asset(svgPicture),
          ],
        ),
      ),
      label: label,
      backgroundColor: primary40,
    );
  }
}
