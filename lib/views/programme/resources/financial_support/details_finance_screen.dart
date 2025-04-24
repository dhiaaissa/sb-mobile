import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/view_models/financial_support/financial_support_vm.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../shared_widget/app_bar.dart';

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


String getTranslatedType(String? category) {
  switch (category) {
    case "MICROCREDIT":
      return "التمويل الصغير";
    case "DONATION":
      return "تبرع";
    case "SCHOLARSHIP":
      return "منحة دراسية";
    default:
      return "غير محدد";
  }
}


class DetailsFinance extends StatefulWidget {
  final String financialId;

  const DetailsFinance({Key? key, required this.financialId}) : super(key: key);

  @override
  State<DetailsFinance> createState() => _DetailsFinanceState();
}

class _DetailsFinanceState extends State<DetailsFinance> {
  bool hideArtist = true;

  @override
  void initState() {
    super.initState();
    // Fetch the single financial resource using the financialId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<FinancialSupportViewModel>(context, listen: false);
      vm.fetchSingleFinancialSupport(widget.financialId);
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
            child: Consumer<FinancialSupportViewModel>(
              builder: (context, vm, child) {
                final singleResponse = vm.singleResponse;
                switch (singleResponse.status) {
                  case Status.loading:
                    return const Center(child: CircularProgressIndicator());
                  case Status.error:
                    return Center(child: Text('Error: ${singleResponse.message}'));
                  case Status.completed:
                    final FinancialResource? resource = singleResponse.data;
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

  String formatDate(DateTime parsedDate) {
    try {
      String formattedDate = '${parsedDate.year.toString().padLeft(4, '0')}-'
          '${parsedDate.month.toString().padLeft(2, '0')}-'
          '${parsedDate.day.toString().padLeft(2, '0')}';
      return formattedDate;
    } catch (e) {
      print("Error formatting date: $e");
      return ""; // Return empty string if formatting fails
    }
  }
  String setServiceType(FinancialResource resource){
    switch(resource.type){
      case "SCHLOARSHIP":
        return "منحة دراسية";
      case "MICROCREDIT":
        return "التمويل الصغير";
      case "DONATION":
        return  "هبة";
       default:
         return "غير محدد";

    }
  }
  Widget _buildDetailBody(FinancialResource resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10.0),
        Text(
          resource.name!,
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 16.0),

        _buildFramedRowExpanded("رابط:",resource.link ?? '').onTap((){
          if (resource.link != ""){
            _launchInWebView(Uri.parse(resource.link));
          }
        }),
        _buildFramedRowExpanded("الخدمات المقدمة:", getTranslatedType(resource.type)?? ''),
        //_buildFramedRowExpanded("هدف", getTranslatedCategory(resource.partner.category)),
        _buildFramedRowExpanded("تاريخ البدء:", formatDate(resource.startDate)),
        formatDate(resource.startDate) == formatDate(resource.endDate)
            ? Container()
            : _buildFramedRowExpanded("تاريخ الانتهاء:", formatDate(resource.endDate)),

   /*     Text(
          resource.name,
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 16),
        _buildFramedRowExpanded("الخدمات المقدمة",  setServiceType(resource) ?? ''),
        _buildFramedRowExpandedExpanded("رابط", resource.link ?? ''),
        _buildFramedRowExpanded("تاريخ البدء", formatDate(resource.startDate) ?? ''),
        formatDate(resource.startDate) == formatDate(resource.endDate) ? Container():
        _buildFramedRowExpanded("تاريخ البدء", formatDate(resource.endDate) ?? ''),*/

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
                "التفاصيل:",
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
        aboutTheArtist(resource),
      ],
    );
  }
  Future<void> _launchInWebView(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }

  Widget aboutTheArtist(FinancialResource resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "حول الشريك:",
              style: AppStyles.label_style_w6_16(neutral900),
              textAlign: TextAlign.center,
            ),
            hideArtist ? const Icon(Icons.keyboard_arrow_down) : const Icon(Icons.keyboard_arrow_up)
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
              color: const Color(0xFFD5D3FA),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl:
                        'https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    resource.partner.name ?? "اسم المبدع",
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "${resource.partner.location?.state ?? ''}",
                style: AppStyles.label_style_w4_14(neutral600),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 16),
              // Here you could also translate resource.partner.type if needed.
              _buildFramedRowExpanded("فئة المنظمة:", getTranslatedCategory(resource.partner.category)?? ""),

              _buildFramedRowExpanded(
                  "الموقع:",
                  "${resource.partner.location?.city ?? ''} , ${resource.partner.location?.state ?? ''}"),
            ],
          ),
        ),
      ],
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
          Expanded(
            flex: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  flex: 2,
                  child: Text(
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
}
