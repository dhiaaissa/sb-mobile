import 'package:flutter/material.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/views/programme/resources/directories/psy_tab.dart';
import 'package:sabeel/views/programme/resources/directories/psychosocialcenter_tab.dart';

class CombinedPsyScreen extends StatefulWidget {
  const CombinedPsyScreen({Key? key}) : super(key: key);

  @override
  State<CombinedPsyScreen> createState() => _CombinedPsyScreenState();
}

class _CombinedPsyScreenState extends State<CombinedPsyScreen> {

  int _selectedIndex = 0;

  // Define your pink and green colors here
  final Color _pinkColor = Color(0xFFFF6B81);
  final Color _greenColor = light_green ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top row of toggle buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
            child: Row(
              children: [
                // FIRST BUTTON - Pink
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // Selected => pink fill; else => white
                        backgroundColor: _selectedIndex == 0
                            ? _pinkColor
                            : Colors.white,
                        // Selected => white text; else => pink text
                        foregroundColor: _selectedIndex == 0
                            ? Colors.white
                            : _pinkColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                          side: BorderSide(
                            color: _pinkColor,
                            width: 1,
                          ),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        setState(() => _selectedIndex = 0);
                      },
                      child: const Text('طبيب نفسي'),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // SECOND BUTTON - Green
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // Selected => green fill; else => white
                        backgroundColor: _selectedIndex == 1
                            ? _greenColor
                            : Colors.white,
                        // Selected => white text; else => green text
                        foregroundColor: _selectedIndex == 1
                            ? Colors.white
                            : _greenColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                          side: BorderSide(
                            color: _greenColor,
                            width: 1,
                          ),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        setState(() => _selectedIndex = 1);
                      },
                      child: Center(child: const Text('مركز  نفسي اجتماعي',textAlign: TextAlign.center,)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content area
          Expanded(
            child: _selectedIndex == 0
                ? const PsyTab()
                : const PsychosocialcenterTab(),
          ),
        ],
      ),
    );
  }
}
