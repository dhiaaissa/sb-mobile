import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';

class DetailsCom extends StatefulWidget {
  final String ComId; // Only the ID is passed

  const DetailsCom({Key? key, required this.ComId}) : super(key: key);

  @override
  State<DetailsCom> createState() => _DetailsComState();
}

class _DetailsComState extends State<DetailsCom> {
  bool hideArtist = true;

  @override
  void initState() {
    super.initState();
    // Fetch the single support resource using the ComId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<SocialSupportViewModel>(context, listen: false);
      vm.fetchSingleFinancialSupport(widget.ComId);
    });
  }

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
          child: Consumer<SocialSupportViewModel>(
            builder: (context, vm, child) {
              final singleResponse = vm.singleResponse;
              switch (singleResponse.status) {
                case Status.loading:
                  return const Center(child: CircularProgressIndicator());
                case Status.error:
                  return Center(child: Text('Error: ${singleResponse.message}'));
                case Status.completed:
                  final Supportsocialmodel? resource = singleResponse.data;
                  if (resource == null) {
                    return const Center(child: Text('No data available'));
                  }
                  return _buildDetailBody(resource);
                default:
                  return const SizedBox();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDetailBody(Supportsocialmodel resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10.0),
        Text(
          "المساعدة المصممة خصيصًا لتلبية احتياجاتك",
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 6),
        _buildFramedRow("النقاط", '0', isPointsRow: true),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.only(bottom: 16, top: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: very_light_green,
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
                  // Navigate to profile completion page.
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: light_green_container,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'أكمل ملف التعريف الخاص بي',
                    style: AppStyles.label_style_w7_30(light_green),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildFramedRow("الخدمات المقدمة", resource.type ?? ''),
        _buildFramedRow("هدف", resource.partner.category ?? ''),
        _buildFramedRow("وضع الوصول", resource.partner.contactOccupation ?? ''),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFD5D3FA),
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
                resource.description ?? '',
                style: AppStyles.label_style_w5_14(neutral800).copyWith(height: 1.5),
                textAlign: TextAlign.right,
                softWrap: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        aboutTheArtist(resource)
      ],
    );
  }



  Widget aboutTheArtist(Supportsocialmodel resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "حول المبدع",
              style: AppStyles.label_style_w6_16(neutral900),
              textAlign: TextAlign.center,
            ),
            hideArtist ? Icon(Icons.keyboard_arrow_down) : Icon(Icons.keyboard_arrow_up)
          ],
        ).onTap(() {
          setState(() {
            hideArtist = !hideArtist;
          });
        }),
        const SizedBox(height: 8),
        hideArtist
            ? Container()
            : Container(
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
                  // Replace 'resource.artistName' with the appropriate property
                  Text(
                    resource.partner.name ?? "اسم المبدع",
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "${resource.partner!.location!.state}",
                style: AppStyles.label_style_w4_14(neutral600),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 16),
              _buildFramedRow("فئة المنظمة", resource.partner.category?? ""),
              _buildFramedRowExpanded(
                  "الموقع",
                  " ${resource.partner!.location!.city} , ${resource.partner!.location!.state}"),
            ],
          ),
        ),
      ],
    );
  }



  Widget _buildFramedRowExpanded(String label, String value,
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
          Expanded(
            flex: 50
            ,child: Row(
            children: [
              Flexible(
                flex: 2
                ,child: Text(
                value,
                style: AppStyles.label_style_w5_31(neutral600),
                textAlign: TextAlign.left,
              ),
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
          ),
        ],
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
