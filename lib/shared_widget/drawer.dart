import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/view_models/auth/auth_view_model.dart';
import 'package:sabeel/views/auth/logout_page.dart';
import 'package:sabeel/views/home_page/home_view.dart';
import 'package:sabeel/views/profiling/profile_page.dart';
import 'package:sabeel/views/profiling/profiling_steps_page.dart';
import '../utils/toast_utils.dart';

class DrawerNav extends StatefulWidget {
  @override
  _DrawerState createState() => _DrawerState();
}

class _DrawerState extends State<DrawerNav> {
  bool _isLoading = false;

  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final imageUrl = await GlobalPreferences().getProfilePicture();
    setState(() {
      _profileImageUrl = imageUrl;
    });
  }

  void logout() {
    setState(() {
      _isLoading = true;
    });
    Provider.of<AuthViewModel>(context, listen: false).logout().then((statusCode) {
      if (statusCode == 200) {
        setState(() {
          _isLoading = false;
        });
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LogoutPage()),
        );
      } else if (statusCode == 400) {
        setState(() {
          _isLoading = false;
        });
        ToastUtils.showToast(
          context: context,
          message: "UserId expired",
          status: "failure",
        );
      } else {
        setState(() {
          _isLoading = false;
        });
        ToastUtils.showToast(
          context: context,
          message: "Server Error",
          status: "failure",
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header with name and profile picture
          Padding(
            padding: const EdgeInsets.only(top: 80, right: 50, left: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  flex: 10,
                  child: Text(
                    GlobalPreferences().getFullName() ?? "",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                // CircleAvatar showing user’s profile picture if available
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: (_profileImageUrl != null &&
                      _profileImageUrl != 'null' &&
                      _profileImageUrl!.isNotEmpty)
                      ? NetworkImage(_profileImageUrl!)
                      : const AssetImage("assets/logo.png") as ImageProvider,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Divider(color: primary50),
          const SizedBox(height: 20),

          // Drawer Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 1, right: 20, left: 20),
              children: [
                _buildDrawerItem(
                  "assets/svg_icons/profile.svg",
                  "تعديل الملف الشخصي",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfilePage()),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildDrawerItem("assets/svg_icons/settings.svg", "إعدادات التطبيق"),
                const SizedBox(height: 12),
                _buildDrawerItem("assets/svg_icons/lock.svg", "كلمة المرور والأمان"),
                const SizedBox(height: 12),
                _buildDrawerItem("assets/svg_icons/messages.svg", "الملاحظات والدعم"),
                const SizedBox(height: 12),
                _buildDrawerItem("assets/svg_icons/shield-security.svg", "سياسة الخصوصية"),
                const SizedBox(height: 12),
                _buildDrawerItem("assets/svg_icons/task_icon.svg", "شروط الخدمة"),
              ],
            ),
          ),

          // Logout Button
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20, bottom: 28),
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : AppButton(
              color: primary50,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset("assets/svg_icons/logout_icon.svg"),
                  const SizedBox(width: 10),
                  Text(
                    "تسجيل الخروج",
                    style: AppStyles.label_style_w7_14(primary500),
                  ),
                ],
              ),
              width: MediaQuery.of(context).size.width,
              shapeBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none,
              ),
              onTap: logout,
              height: 40,
              padding: EdgeInsets.zero,
              enableScaleAnimation: true,
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget for Drawer Items
  Widget _buildDrawerItem(String icon, String title, {VoidCallback? onTap}) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: light_grey_color,
        border: Border.all(
          color: light_purple_color,
          width: 1.0,
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        trailing: SvgPicture.asset(icon),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: AppStyles.label_style_w6_16(neutral900),
            ),
          ],
        ),
        leading: const Icon(Icons.arrow_back_ios, size: 15),
        onTap: onTap ??
                () {
              // Default navigation if no callback is provided.
              HomePage(index: 3).launch(context, isNewTask: true);
            },
      ),
    );
  }
}
