import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'dart:math' as math;
import '../../../../consts/colors.dart';
import '../../../../consts/styles.dart';

class FormationDetails extends StatefulWidget {
  final String resourceType;
  final String points;
  final String name;
  final String description;
  final String target;
  final String accessMethod;
  final String contact;
  final String address;
  final String region;
  final String phone;
  final String email;
  final String specialty;
  final String pricing;
  final String services;
  final String eventType;
  final String organizer;
  final String eventDate;
  const FormationDetails({
    super.key,
    required this.resourceType,
    required this.points,
    required this.name,
    required this.description,
    required this.target,
    required this.accessMethod,
    required this.contact,
    required this.address,
    required this.region,
    required this.phone,
    required this.email,
    required this.specialty,
    required this.pricing,
    required this.services,
    required this.eventType,
    required this.organizer,
    required this.eventDate,
  });

  @override
  State<FormationDetails> createState() => _JobDetailsState();
}

class _JobDetailsState extends State<FormationDetails> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          surfaceTintColor: Colors.white,
          centerTitle: true,
          title: const Text(
            "تفاصيل",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          actions: [
            IconButton(
              icon: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(math.pi),
                child: const Icon(Icons.arrow_back, color: Colors.black),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "بداية جديدة",
                style: AppStyles.label_style_w6_16(neutral900),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "دورة تكوينية",
                    style: AppStyles.label_style_w4_14(neutral900),
                  ),
                  /*Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: orangeColor,
                            border: Border.all(color: yellowColor, width: 3)),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/svg_icons/dollar_icon.svg",
                            width: 15,
                            height: 15,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text(
                        "200",
                        style: AppStyles.label_style_w6_16(neutral900),
                      ),
                    ],
                  )*/
                ],
              ),
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.sizeOf(context).width,
                      margin: const EdgeInsets.only(bottom: 16, top: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: light_grey_color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "نسبة المطابقة: %80",
                            style: AppStyles.label_style_w6_14(primary500),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 16, top: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: light_grey_color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ملفك الشخصي غير مكتمل! أضف معلوماتك لتتمكن من التقديم.",
                      style: AppStyles.label_style_w7_30(neutral900),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: light_purple_color,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'أكمل ملف التعريف الخاص بي',
                          style: AppStyles.label_style_w7_30(primary500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // More spacing
              const SizedBox(height: 16),

              // Additional framed rows
              _buildFramedRow("الشهادة المطلوبة", "CAP"),
              _buildFramedRow("المجال", "محاسب"),
              _buildFramedRow("الهدف", "رجل"),
              _buildFramedRow("وضع الوصول", "مجانا"),
              _buildFramedRow("تاريخ البدء", "YYYY-MM-DD"),
              _buildFramedRow("المدة", "15 يوم"),
              _buildFramedRow("الموقع", "رقم المبنى، اسم الشارع، الرمز البريدي"),
              _buildFramedRow("المعايير المطلوبة", "لا يوجد معايير"),

              const SizedBox(height: 16),

              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xFFD5D3FA),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "وصف",
                      style: AppStyles.label_style_w7_30(neutral900),
                      textAlign: TextAlign.right,
                      softWrap: true,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.description,
                      style: AppStyles.label_style_w5_14(neutral800)
                          .copyWith(height: 1.5),
                      textAlign: TextAlign.right,
                      softWrap: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              aboutTheArtist(),

              // Share Button
              /* SizedBox(
                width: double.infinity,
                child: AppButton(
                  text: "شارك",
                  enableScaleAnimation: true,
                  elevation: 0,
                  color: Colors.indigo,
                  textStyle: AppStyles.label_style_w7_14(Colors.white),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                  },
                ),
              ),*/
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget aboutTheArtist() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "حول المبدع",
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Color(0xFFD5D3FA),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl:
                        'https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg',
                        fit: BoxFit.cover,
                        width: 25,
                        height: 25,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "يوبيسوفت - المملكة",
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  SvgPicture.asset("assets/svg_icons/location_grey.svg"),
                  const SizedBox(width: 8),
                  Text(
                    "نابل، المعمورة",
                    style: AppStyles.label_style_w4_14(neutral600),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text("استوديو تطوير الألعاب",style: AppStyles.label_style_w6_14(neutral900),),
              const SizedBox(height: 16),
              Text(
                "استوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاب",
                style: AppStyles.label_style_w5_14(neutral800)
                    .copyWith(height: 1.5),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 19),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFramedRow(String label, String value,
      {bool isPointsRow = false}) {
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
          // Right side: label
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
