import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart'; // If you're using nb_utils
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'dart:math' as math;


class DetailPsy extends StatefulWidget {
  final String resourceType;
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

  const DetailPsy({
    super.key,
    required this.resourceType,
    required this.name,
    required this.description,
    required this.target,
    required this.accessMethod,
    required this.contact,
    required this.address,
    required this.region,
    required this.phone,
    required this.email,
    this.specialty = "",
    this.pricing = "",
    this.services = "",
    this.eventType = "",
    this.organizer = "",
    this.eventDate = "",
  });

  @override
  State<DetailPsy> createState() => _DetailPsyState();
}

class _DetailPsyState extends State<DetailPsy> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      /// languages late add condition
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false, // Disable automatic back button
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
              // Flip the arrow_back icon so it points left,
              // since in RTL it normally points right.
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1) Header (Resource Type & Name)
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.resourceType,
                      style: AppStyles.label_style_w6_16(neutral900),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.name,
                      style: AppStyles.label_style_w4_14(neutral600),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 2) Description
              _buildSectionTitle("الوصف"),
              _buildDescription(widget.description),
              const Divider(),

              // 3) Target Audience
              _buildSectionTitle("الفئة المستهدفة"),
              _buildDetailRow(widget.target),
              const Divider(),

              // 4) Access Method
              _buildSectionTitle("طريقة الوصول"),
              _buildDetailRow(widget.accessMethod),
              const Divider(),

              // 5) Contact Information
              _buildSectionTitle("معلومات الاتصال"),
              _buildDetailRow("الهاتف: ${widget.phone}"),
              _buildDetailRow("البريد الإلكتروني: ${widget.email}"),
              const Divider(),

              // 6) Address
              _buildSectionTitle("العنوان"),
              _buildDetailRow(widget.address),
              _buildDetailRow("المنطقة / المدينة: ${widget.region}"),
              const Divider(),

              // 7) Additional Sections
              if (widget.resourceType == "دليل المعاهد النفسية") ...[
                _buildSectionTitle("الخدمات المقدمة"),
                _buildDetailRow(widget.services),
                const Divider(),
              ],
              if (widget.resourceType == "دليل PSY") ...[
                _buildSectionTitle("التخصص"),
                _buildDetailRow(widget.specialty),
                const Divider(),
                _buildSectionTitle("التسعير"),
                _buildDetailRow(widget.pricing),
                const Divider(),
              ],
              if (widget.resourceType == "حدث ثقافي") ...[
                _buildSectionTitle("نوع الحدث"),
                _buildDetailRow(widget.eventType),
                const Divider(),
                _buildSectionTitle("المنظم"),
                _buildDetailRow(widget.organizer),
                const Divider(),
                _buildSectionTitle("التاريخ والوقت"),
                _buildDetailRow(widget.eventDate),
                const Divider(),
              ],

              const SizedBox(height: 24),

              // 8) Join Button
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  text: "انضم",
                  enableScaleAnimation: true,
                  elevation: 0,
                  color: Colors.green,
                  textStyle: AppStyles.label_style_w7_14(Colors.white),
                  shapeBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                  onTap: () {
                    // Handle join action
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

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 4.0),
      child: Text(
        title,
        style: AppStyles.label_style_w6_16(neutral900),
        textAlign: TextAlign.right,
      ),
    );
  }

  // Detail Row
  Widget _buildDetailRow(String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Text(
        value,
        style: AppStyles.label_style_w5_14(neutral800),
        textAlign: TextAlign.right,
      ),
    );
  }

  // Description Box
  Widget _buildDescription(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Text(
        text,
        style: AppStyles.label_style_w5_14(neutral800).copyWith(height: 1.5),
        textAlign: TextAlign.right,
        softWrap: true,
      ),
    );
  }
}
