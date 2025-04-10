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
  List<bool> _isExpandedList = [true, false, false, false, false];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final userProvider = context.read<UserViewModel>();
      await userProvider.fetchCurrentUser();
      if (mounted) {
        setState(() {
          _profileImageFile = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profilePictureUrl = context.watch<UserViewModel>().currentUser?.profilePicture;

    return SabeelScaffold(
      showBackButton: true,
      showTopBar: false,
      showDrawer: false,
      useBackgroundImage: true,
      headerTitle: "الملف الشخصي",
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
                      _buildStepTile("معلومات شخصية", UpdateProfileStep(), 0),
                      _buildStepTile("المهارات والمؤهلات", const SecondStep(), 1),
                      _buildStepTile("الحاجات اللي خدمتها قبل", const ThirdStep(), 2),
                      _buildStepTile(" العواقب والمشاكل", const FourthStep(), 3),
                      _buildStepTile("الخطوة الخامسة", const FifthStep(), 4),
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
    );
  }

  Widget _buildStepTile(String title, Widget content, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: _isExpandedList[index],
          collapsedIconColor: primaryColor,
          iconColor: primaryColor,
          tilePadding: const EdgeInsets.symmetric(horizontal: 0),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 0),
          title: Text(
            title,
            style: AppStyles.label_style_w6_16(neutral900),
          ),
          onExpansionChanged: (expanded) {
            setState(() {
              for (int i = 0; i < _isExpandedList.length; i++) {
                _isExpandedList[i] = i == index ? expanded : false;
              }
            });
          },
          children: [content],
        ),
      ),
    );
  }

  void _finishForm() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث الملف الشخصي بنجاح')),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) =>  HomePage(key: UniqueKey())),
          (Route<dynamic> route) => false,
    );
  }
}
