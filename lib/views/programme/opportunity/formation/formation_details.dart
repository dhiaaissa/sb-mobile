import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nb_utils/nb_utils.dart';
import 'dart:math' as math;
import '../../../../consts/colors.dart';
import '../../../../consts/styles.dart';
import '../../../../models/trainingModels/trainingContentModel.dart';
import '../../../../models/trainingModels/trainingModel.dart';

class FormationDetails extends StatefulWidget {
  final TrainingContent trainingDetails;
  const FormationDetails({
    super.key, required this.trainingDetails,
  });

  @override
  State<FormationDetails> createState() => _JobDetailsState();
}

class _JobDetailsState extends State<FormationDetails> {

  String? targetAudience;
  String? category;
  String? diplomaType;
  String? employmentType;
  String? cost;
  bool hideArtist = true;

  @override
  void initState() {
    super.initState();
    setTargetAudience();
    setEmploymentType();
    setCategory();
    setDiplomaType();
    setCostType();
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

              Row(
                children: [
                  Text(
                    "دورة تكوينية:",
                    style: AppStyles.label_style_w6_16(neutral900),
                  ),
                  Flexible(
                    child: Text(
                      "${widget.trainingDetails.training!.title!}",
                      textAlign: TextAlign.left,
                      style: AppStyles.label_style_w4_14(neutral900),
                    ),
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
              // More spacing
              const SizedBox(height: 16),
              // Additional framed rows
              _buildFramedRow("المجال", widget.trainingDetails.training!.domain!),
              _buildFramedRow("الهدف", targetAudience!),
              _buildFramedRow("وضع الوصول", cost!),
              _buildFramedRow("تاريخ البدء", widget.trainingDetails.training!.startDate!),
              _buildFramedRow("المدة", " ${widget.trainingDetails.training!.durationInDays!.toString()} يوم"),
              _buildFramedRowExpanded("الموقع", "${widget.trainingDetails.training!.location!.address!} , ${widget.trainingDetails.training!.location!.city},${widget.trainingDetails.training!.location!.country }"),
              _buildFramedRow("المعايير المطلوبة", diplomaType!),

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
                     widget.trainingDetails.training!.description!,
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
              "حول المبدع",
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
                    widget.trainingDetails.training!.partner!.contactName!,
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text("${widget.trainingDetails.training!.partner!.location!.state}",
                style: AppStyles.label_style_w4_14(neutral600),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 16),
              _buildFramedRow("فئة المنظمة", category!),
              _buildFramedRowExpanded("الموقع","${widget.trainingDetails.training!.partner!.location!.address!}, ${widget.trainingDetails.training!.partner!.location!.city } , ${widget.trainingDetails.training!.partner!.location!.state} "),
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
          Flexible(
        flex: 1
        ,child: Text(
              label,
              style: AppStyles.label_style_w7_30(neutral900),
              textAlign: TextAlign.right,
            ),
          ),
          Expanded(
            flex: 1
            ,child: Row(
            children: [
              Flexible(
                flex: 1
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
    switch (widget.trainingDetails.training!.targetAudience) {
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
    switch (widget.trainingDetails.training!.employmentType) {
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
    switch (widget.trainingDetails.training!.partner!.category) {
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
    switch (widget.trainingDetails.training!.requirement) {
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

  void setCostType() {
    switch ( widget.trainingDetails.training!.cost!) {
      case "FREE":
        cost = "مجانا" ;
        break;
      case "PAID":
        cost = "بمقابل";
        break;
      default:
        cost = "غير محدد";
    }
  }
}
