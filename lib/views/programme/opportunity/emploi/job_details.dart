import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'dart:math' as math;
import '../../../../consts/colors.dart';
import '../../../../consts/styles.dart';
import '../../../../models/jobModels/jobOfferContentModel.dart';

class JobDetails extends StatefulWidget {
  final JobOfferContentModel? jobDetails;
  const JobDetails({
    super.key, required this.jobDetails,
  });

  @override
  State<JobDetails> createState() => _JobDetailsState();
}

class _JobDetailsState extends State<JobDetails> {
  String? targetAudience;
  String? employmentType;
  String? category;
  String? diplomaType;
  bool hideArtist = true;

  @override
  void initState() {
    print("missingUserData : ${widget.jobDetails!.missingUserData}");
    print(widget.jobDetails!.jobOffer.createdAt.runtimeType);
    setTargetAudience();
    setEmploymentType();
    setCategory();
    setDiplomaType();
    super.initState();
  }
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
            "التفاصيل",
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
                "${widget.jobDetails!.jobOffer.title}",
                style: AppStyles.label_style_w6_16(neutral900),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${employmentType}",
                    style: AppStyles.label_style_w4_14(neutral900),
                  ),
                  Row(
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
                        "${widget.jobDetails!.jobOffer.score}",
                        style: AppStyles.label_style_w6_16(neutral900),
                      ),
                    ],
                  )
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
                        color: very_light_green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "نسبة المطابقة: %${widget.jobDetails!.matchingScore}",
                            style: AppStyles.label_style_w6_14(light_green),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            widget.jobDetails!.missingUserData == null ||  widget.jobDetails!.missingUserData!.isEmpty ? Container():
              Container(
                margin: const EdgeInsets.only(bottom: 16, top: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: light_green_container,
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
                          color: very_light_green,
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

              // More spacing
              const SizedBox(height: 16),
              // Additional framed rows
              _buildFramedRow("الشهادة المطلوبة:", diplomaType!),
              _buildFramedRow("المجال:", widget.jobDetails!.jobOffer.domain!),
              _buildFramedRow("الفئة المستهدفة:", targetAudience!),
              _buildFramedRow("المكان: ", widget.jobDetails!.jobOffer.location!.city!),
              _buildFramedRow(
                "تاريخ النشر:",
                _formatDate(DateTime.parse(widget.jobDetails!.jobOffer.createdAt!).toLocal()),
              ),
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
                      "التفاصيل:",
                      style: AppStyles.label_style_w7_30(neutral900),
                      textAlign: TextAlign.right,
                      softWrap: true,
                    ),
                    const SizedBox(height: 8),
                    Text(
                    widget.jobDetails!.jobOffer.description!,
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "المشغل",
              style: AppStyles.label_style_w6_16(neutral900),
              textAlign: TextAlign.center,
            ),
            hideArtist ? Icon(Icons.keyboard_arrow_down):
            Icon(Icons.keyboard_arrow_up)
          ],
        ).onTap((){
          setState(() {
            hideArtist = !hideArtist;
          });
        }),
        const SizedBox(height: 8),
        hideArtist ? Container():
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
                    widget.jobDetails!.jobOffer.partner!.contactName!,
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text("${widget.jobDetails!.jobOffer.partner!.location!.state}",
                style: AppStyles.label_style_w4_14(neutral600),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 16),
              _buildFramedRow("الفئة المنظمة:", category!),
              _buildFramedRowExpanded("المكان:","${widget.jobDetails!.jobOffer.partner!.location!.address!}, ${widget.jobDetails!.jobOffer.partner!.location!.city } , ${widget.jobDetails!.jobOffer.partner!.location!.state} "),
            ],
          ),
        ),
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
  void setTargetAudience() {
    switch (widget.jobDetails!.jobOffer.targetAudience) {
      case "MALE":
        targetAudience =  "ذكر";
        break;
      case "FEMALE":
        targetAudience =  "أنثى";
        break;
      case "BOTH":
        targetAudience =  "كلا الجنسين";
        break;
      default:
        targetAudience =  "غير محدد";
    }
  }
  void setEmploymentType() {
    switch (widget.jobDetails!.jobOffer.employmentType) {
      case "FULL_TIME":
        employmentType = "دوام كامل" ;
        break;
      case "PART_TIME":
        employmentType = "دوام جزئي";
        break;
      case "SEASONAL":
        employmentType = "عمل موسمي";
        break;
      default:
        employmentType = "غير محدد";
    }
  }

  void setCategory() {
    switch (widget.jobDetails!.jobOffer.partner!.category) {
      case "PUBLIC":
        category = "قطاع عمومي" ;
        break;
      case "PRIVATE":
        category = "قطاع خاص ";
        break;
      default:
        category = "غير محدد";
    }
  }
  void setDiplomaType() {
    switch (widget.jobDetails!.jobOffer.requiredDiploma) {
      case "NONE":
        diplomaType = "لا درجة" ;
        break;
      case "MASTER":
        diplomaType = "ماجستير";
        break;
      case "BACHELOR":
        diplomaType = "بكالوريا ";
        break;
      case "BTP":
        diplomaType = "BTP";
        break;
      case "BTS":
        diplomaType = "BTS";
        break;
      case "PHD":
        diplomaType = "دكتوراه";
        break;
      default:
        diplomaType = "غير محدد";
    }
  }
}
