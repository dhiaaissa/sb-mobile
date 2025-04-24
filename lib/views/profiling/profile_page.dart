import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/shared_widget/app_bar.dart';
import 'package:sabeel/shared_widget/collected_points.dart';
import 'package:sabeel/view_models/user/user_view_model.dart';
import 'package:sabeel/views/profiling/ediit_profile_page.dart';
import 'package:sabeel/views/programme/opportunity/emploi/home_job_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserViewModel>(
      builder: (context, viewModel, _) {
        final user = viewModel.currentUser;

        if (user == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SabeelScaffold(
          showTopBar: false,
          showDrawer: false,
          useBackgroundImage: true,
          showBackButton: true,
          headerTitle: "الملف الشخصي",
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Card(
                      color: primary25,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            // Points Card
                            Align(
                              alignment: Alignment.centerRight,
                              child: CollectedPointsCard(points: 200),
                            ),
                            const SizedBox(height: 16),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 90,
                                  height: 90,
                                  child: ShaderMask(
                                    shaderCallback: (rect) {
                                      return const LinearGradient(
                                        colors: [Color(0xFFF05938), Color(0xFFFBD0C6)],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(rect);
                                    },
                                    child: CircularProgressIndicator(
                                      value: user.profilingProgress ?? 0.0,
                                      strokeWidth: 6,
                                      backgroundColor: const Color(0xFFFBD0C6),
                                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.transparent),
                                    ),
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 35,
                                  backgroundImage: user.profilePicture != null
                                      ? NetworkImage(user.profilePicture!)
                                      : null,
                                  child: user.profilePicture == null
                                      ? const Icon(Icons.person, size: 40, color: Colors.grey)
                                      : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${(user.profilingProgress ?? 0.0)}',
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${user.firstName ?? ''} ${user.lastName ?? ''}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              textAlign: TextAlign.center,
                            ),
                            Text(user.email ?? '', textAlign: TextAlign.center),
                            const SizedBox(height: 6),

                            if ((user.profilingProgress ?? 0.0) < 1.0) ...[
                              const Text(
                                'لم تنتهِ من ملفك الشخصي',
                                style: TextStyle(color: orange500),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              AppButton(
                                width: MediaQuery.sizeOf(context).width,
                                height: 40,
                                padding: EdgeInsets.zero,
                                text: "تعديل الملف الشخصي",
                                enableScaleAnimation: true,
                                elevation: 0,
                                color: primary500,
                                textStyle: AppStyles.label_style_w7_14(primary40),
                                shapeBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => EditProfileScreen(),
                                    ),
                                  );
                                },
                              ),
                            ],

                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 26.0),



                    // User Info rows
                    _buildFramedRow('العمر', user.dateOfBirth ?? 'N/A'),
                    _buildFramedRow('الحالة الاجتماعية', user.maritalStatus ?? 'غير معروف'),
                    _buildFramedRow('رقم التليفون', user.phoneNumber ?? 'غير متوفر'),
                    _buildFramedRow('الموقع الجغرافي', user.location?.address ?? 'غير محدد'),
                    const SizedBox(height: 26.0),

                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: EmploiCard(label: "أفضل 3 فرص عمل وفقًا لملفك الشخصي"),
                    ),

                    const SizedBox(height: 10.0),

                    AppButton(
                      width: MediaQuery.sizeOf(context).width,
                      height: 40,
                      padding: EdgeInsets.zero,
                      text: "تعديل الملف الشخصي",
                      enableScaleAnimation: true,
                      elevation: 0,
                      color: primary500,
                      textStyle: AppStyles.label_style_w7_14(primary40),
                      shapeBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfileScreen(),
                          ),
                        );
                      },
                    ),                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFramedRow(String label, String value, {bool isPointsRow = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFD5D3FA),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.label_style_w7_30(neutral900),
            textAlign: TextAlign.right,
          ),
          Row(
            children: [
              Text(
                value,
                style: AppStyles.label_style_w5_31(neutral600),
                textAlign: TextAlign.left,
              ),
              if (isPointsRow && int.tryParse(value) != null) ...[
                const SizedBox(width: 8),
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 6),
                Text(
                  "(- $value) ناقصك",
                  style: AppStyles.label_style_w7_14(Colors.red),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
