import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'dart:math' as math;

class DetailsCom extends StatefulWidget {
  final String title;
  final String description;
  final String points;
  final String date;
  final String location;
  final String time;

  const DetailsCom({
    super.key,
    required this.title,
    required this.description,
    required this.points,
    required this.date,
    required this.location,
    required this.time,
  });

  @override
  State<DetailsCom> createState() => _DetailsComState();
}

class _DetailsComState extends State<DetailsCom> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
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
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10.0),
                    Text(
                      "المساعدة المصممة خصيصًا لتلبية احتياجاتك",
                      style: AppStyles.label_style_w6_16(neutral900),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 6),
                    _buildFramedRow("النقاط", widget.points, isPointsRow: true),
                  ],
                ),
              ),


              Container(
                margin: const EdgeInsets.only(bottom: 16, top: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: tertiary50,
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
                      onTap: () {
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: tertiary200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'أكمل ملف التعريف الخاص بي',
                          style: AppStyles.label_style_w7_30(tertiary500),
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
              _buildFramedRow("التاريخ", widget.date),
              _buildFramedRow("المكان", widget.location),
              _buildFramedRow("الوقت", widget.time),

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
              Icon(
                Icons.location_on_outlined,
                color:neutral300 ,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                "نابل، المعمورة",
                style: AppStyles.label_style_w4_14(neutral600),
                textAlign: TextAlign.right,
              ),
            ],
          ),

          const SizedBox(height: 12),

                Text(
                  "استوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاباستوديو تطوير الألعاب",
                  style: AppStyles.label_style_w5_14(neutral800).copyWith(height: 1.5),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 19),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: light_apricot,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Color(0xFFFFE0B2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "21",
                        style: AppStyles.label_style_w7_30(neutral900),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "الفرص",
                        style: AppStyles.label_style_w5_14(neutral600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                  SizedBox(height: 24.0,),


                Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: light_apricot,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Color(0xFFFFE0B2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "21",
                        style: AppStyles.label_style_w7_30(neutral900),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "الموارد",
                        style: AppStyles.label_style_w5_14(neutral600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

              // Share Button
              SizedBox(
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
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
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
