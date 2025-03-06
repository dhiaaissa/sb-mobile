import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';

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
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "تفاصيل",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold ,color: Colors.black),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  SizedBox(height: 10.0,),
                  Text(
                    "المساعدة المصممة خصيصًا لتلبية احتياجاتك",
                    style: AppStyles.label_style_w6_16(neutral900),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.title,
                    style: AppStyles.label_style_w4_14(neutral600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),


            const SizedBox(height: 100),

            _buildDetailRow("النقاط", widget.points, isPointsRow: true),
            _buildDivider(),
            _buildDetailRow("التاريخ", widget.date),
            _buildDivider(),
            _buildDetailRow("المكان", widget.location),
            _buildDivider(),
            _buildDetailRow("الوقت", widget.time),
            _buildDivider(),


            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Text(
               " وصف",
                style: AppStyles.label_style_w7_30(neutral900),
                textAlign: TextAlign.right,
                softWrap: true,
              ),

            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Text(
                widget.description,
                style: AppStyles.label_style_w5_14(neutral800).copyWith(height: 1.5),
                textAlign: TextAlign.right,
                softWrap: true,
              ),

            ),

            const Spacer(),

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
                  // Handle join action
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isPointsRow = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppStyles.label_style_w5_31(neutral600),
                  textAlign: TextAlign.left,
                ),


                if (isPointsRow && int.tryParse(value) != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        "(- ${value}) ناقصك",
                        style: AppStyles.label_style_w7_14(Colors.red),
                      ),
                    ],
                  ),
                ],

              ],
            ),
          ),
          Text(
            label,
            style: AppStyles.label_style_w7_30(neutral900),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }


  // Divider for Separation
  Widget _buildDivider() {
    return const Divider(
      color: neutral200,
      thickness: 1,
      height: 8,
    );
  }
}
