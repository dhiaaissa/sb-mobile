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

  final Color _selectedColor =  primary500;
  final Color _unselectedColor = primary50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _selectedIndex == 0
                            ? _selectedColor
                            : _unselectedColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        padding: const EdgeInsets.all(10),

                      ),
                      onPressed: () {
                        setState(() => _selectedIndex = 0);
                      },
                      child: Text(
                        'طبيب نفسي',
                        style: TextStyle(
                          color: _selectedIndex == 0 ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Second button: "مركز نفسي اجتماعي"
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _selectedIndex == 1
                            ? _selectedColor
                            : _unselectedColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        padding: const EdgeInsets.all(10),
                      ),
                      onPressed: () {
                        setState(() => _selectedIndex = 1);
                      },
                      child: Text(
                        'مركز نفسي اجتماعي',
                        style: TextStyle(
                          color: _selectedIndex == 1 ? Colors.white : Colors.black,
                        ),
                      ),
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
