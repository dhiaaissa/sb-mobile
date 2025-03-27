import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../../consts/colors.dart';
import '../../../consts/styles.dart';
import '../../../data/local/shared_preferences.dart';

class CompletedProfileProgress extends StatefulWidget {
  const CompletedProfileProgress({super.key});

  @override
  State<CompletedProfileProgress> createState() => _CompletedProfileProgressState();
}

class _CompletedProfileProgressState extends State<CompletedProfileProgress> {

  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadProfilePicture();
  }

  Future<void> _loadProfilePicture() async {
    final url = await GlobalPreferences().getProfilePicture();
    setState(() {
      _profileImageUrl = url;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: light_grey_color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: light_purple_color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(55),
              border: Border.all(color: light_purple_color),
            ),
            child: Center(
              child: ClipOval(
                child: _buildProfileImage(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "${GlobalPreferences().getFullName()}",
            style: AppStyles.label_style_w7_14(neutral900),
          ),
          Text("% لقد أكملت ملفك الشخصي بنسبة 100",)
        ],
      ),
    );
  }


  Widget _buildProfileImage() {
    if (_profileImageUrl != null &&
        _profileImageUrl != "null" &&
        _profileImageUrl!.isNotEmpty) {
      return Image.network(
        _profileImageUrl!,
        width: 70,
        height: 70,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if the network image fails
          return Image.asset(
            "assets/logo.png",
            width: 70,
            height: 70,
            fit: BoxFit.cover,
          );
        },
      );
    } else {
      // Fallback to default asset if URL is null, "null", or empty
      return Image.asset(
        "assets/logo.png",
        width: 70,
        height: 70,
        fit: BoxFit.cover,
      );
    }
  }
}
