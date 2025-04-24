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
import 'package:url_launcher/url_launcher.dart';

import '../../../../shared_widget/app_bar.dart';

class DetailsCom extends StatefulWidget {
  final String ComId; // Only the ID is passed

  const DetailsCom({Key? key, required this.ComId}) : super(key: key);

  @override
  State<DetailsCom> createState() => _DetailsComState();
}

class _DetailsComState extends State<DetailsCom> {
  bool hideArtist = true;
  String getTranslatedCategory(String? category) {
    switch (category) {
      case "PUBLIC":
        return "قطاع عمومي";
      case "PRIVATE":
        return "قطاع خاص";
      default:
        return "غير محدد";
    }
  }
  @override
  void initState() {
    super.initState();
    // Fetch the single support resource using the ComId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<SocialSupportViewModel>(context, listen: false);
      vm.fetchSingleFinancialSupport(widget.ComId);
      print("Fetching details for ComId: ${widget.ComId}");
      print("Final URL: https://backend-sabeel.insparkconnect.com/api/v1/resources/social-support/${widget.ComId}");


    });
  }

  @override
  Widget build(BuildContext context) {
    return SabeelScaffold(
    showTopBar: false,
    showDrawer: false,
    useBackgroundImage: true,
    showBackButton: true,
    headerTitle: "التفاصيل",
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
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
          resource.name,
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 16),
        _buildFramedRowExpanded(" مدينة:", resource.location?.city?? ''),
        _buildFramedRowExpanded(
          "تاريخ النشر:",
          _formatDate(DateTime.parse(resource.date.toString()).toLocal()),
        ),
        _buildFramedRowExpanded("العنوان :", resource.location?.address?? ''),
        _buildFramedRowExpanded("رابط :",resource.link ?? '').onTap((){
          if (resource.link != ""){
            _launchInWebView(Uri.parse(resource.link!));
          }
        }),
        _buildFramedRowExpanded("المنظم :", resource.organizer ?? ''),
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
                "التفاصيل :",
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
  String _formatDate(DateTime date) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    String year = date.year.toString();
    String month = twoDigits(date.month);
    String day = twoDigits(date.day);
    String hour = twoDigits(date.hour);
    String minute = twoDigits(date.minute);

    return "$year-$month-$day – $hour:$minute";
  }


  Widget aboutTheArtist(Supportsocialmodel resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "المشغل",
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
              _buildFramedRowExpanded("فئة المنظمة:", getTranslatedCategory(resource.partner.category)?? ""),
              _buildFramedRowExpanded(
                  "الموقع:",
                  " ${resource.partner!.location!.city} , ${resource.partner!.location!.state}"),
            ],
          ),
        ),
      ],
    );
  }
  String setCategory(Supportsocialmodel resource) {
    switch (resource.partner.category) {
      case "PUBLIC":
     return   resource.partner.category = "قطاع عمومي" ;
      case "PRIVATE":
        return    resource.partner.category = "قطاع خاص ";
      default:
        return    resource.partner.category = "غير محدد";
    }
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
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                flex: 50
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

  Future<void> _launchInWebView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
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
