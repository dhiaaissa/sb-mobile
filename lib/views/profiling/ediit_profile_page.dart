import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:sabeel/views/profiling/fifth_step_screen.dart';
import 'package:sabeel/views/profiling/fourth_step_screen.dart';
import 'package:sabeel/views/profiling/profiling_steps_page.dart';
import 'package:sabeel/views/profiling/second_step_screen.dart';
import 'package:sabeel/views/profiling/third_step_screen.dart';

const Color primaryColor = Color(0xFF4D3EAE);
const Color textFieldColor = Color(0xFFF3F3F3);
const Color buttonColor = Color(0xFF2E1E68);

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfileScreen> {
  File? _profileImageFile;
  // The first section is open by default.
  List<bool> _isExpandedList = [true, false, false, false, false];

  // GlobalKeys for each step widget (ensure these steps expose a submitStep() method).
  final GlobalKey<UpdateProfileStepState> _updateProfileKey = GlobalKey<UpdateProfileStepState>();
  final GlobalKey<SecondStepState> _secondStepKey = GlobalKey<SecondStepState>();
  final GlobalKey<ThirdStepState> _thirdStepKey = GlobalKey<ThirdStepState>();
  final GlobalKey<FourthStepState> _fourthStepKey = GlobalKey<FourthStepState>();
  final GlobalKey<FifthStepState> _fifthStepKey = GlobalKey<FifthStepState>();

  @override
  void initState() {
    super.initState();
    // Fetch current user data after first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final userProvider = context.read<UserViewModel>();
      try {
        await userProvider.fetchCurrentUser();
      } catch (e, stackTrace) {
        debugPrint('Error fetching current user: $e\n$stackTrace');
      }
      if (mounted) {
        setState(() {
          _profileImageFile = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Wrap content in a PageStorage to isolate storage keys.
    return SabeelScaffold(
      showBackButton: true,
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: "الملف الشخصي",
      child: PageStorage(
        bucket: PageStorageBucket(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        const SizedBox(height: 16),
                        // Each step receives its corresponding GlobalKey.
                        _buildStepTile("معلومات شخصية", UpdateProfileStep(key: _updateProfileKey), 0),
                        _buildStepTile("المهارات والمؤهلات", SecondStep(key: _secondStepKey), 1),
                        _buildStepTile("الحاجات اللي خدمتها قبل", ThirdStep(key: _thirdStepKey), 2),
                        _buildStepTile("العواقب والمشاكل", FourthStep(key: _fourthStepKey), 3),
                        _buildStepTile("الخطوة الخامسة", FifthStep(key: _fifthStepKey), 4),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _finishForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'إنهاء',
                      style: AppStyles.label_style_w6_16(Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepTile(String title, Widget content, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Theme(
        // Remove the default divider.
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey('edit_profile_exp_tile_$index'),
          initiallyExpanded: _isExpandedList[index],
          tilePadding: const EdgeInsets.symmetric(horizontal: 0),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 0),

          // Just plain text in the title (no arrow here).
          title: Text(
            title,
            style: AppStyles.label_style_w6_16(neutral900),
          ),

          // Supply a custom trailing icon with rotation.
          trailing: AnimatedRotation(
            turns: _isExpandedList[index] ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: Icon(
              Icons.keyboard_arrow_down,
              color: primaryColor,
            ),
          ),

          onExpansionChanged: (expanded) {
            setState(() {
              for (int i = 0; i < _isExpandedList.length; i++) {
                _isExpandedList[i] = i == index ? expanded : false;
              }
            });
          },

          children: [
            KeyedSubtree(
              key: ValueKey('edit_profile_content_$index'),
              child: content,
            ),
          ],
        )

      ),
    );
  }

  Future<void> _finishForm() async {
    try {
      // Call each step's submitStep method before finishing.
      await _updateProfileKey.currentState?.submitStep();
      await _secondStepKey.currentState?.submitStep();
      await _thirdStepKey.currentState?.submitStep();
      await _fourthStepKey.currentState?.submitStep();
      await _fifthStepKey.currentState?.submitStep();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تحديث الملف الشخصي بنجاح')),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomePage(key: UniqueKey())),
            (Route<dynamic> route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ: $e')),
      );
    }
  }
}
