import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/consts/styles.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/directoryModel.dart';

import 'dart:math' as math;

import 'package:sabeel/view_models/directories/directories_vm.dart';

class PsycenterDetailScreen extends StatefulWidget {
  final String psycenterId; // Only the ID is passed

  const PsycenterDetailScreen({
    super.key, required this.psycenterId,

  });


  @override
  State<PsycenterDetailScreen> createState() => _PsycenterDetailScreenState();
}

class _PsycenterDetailScreenState extends State<PsycenterDetailScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<DirectoryViewModel>(context, listen: false);
      vm.fetchSingleDirectory(widget.psycenterId);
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
          child: Consumer<DirectoryViewModel>(
            builder: (context, vm, child) {
              final singleResponse = vm.singleResponse;
              switch (singleResponse.status) {
                case Status.loading:
                  return const Center(child: CircularProgressIndicator());
                case Status.error:
                  return Center(child: Text('Error: ${singleResponse.message}'));
                case Status.completed:
                  final DirectoryModel? resource = singleResponse.data;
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

  String setCenterSpeciality(DirectoryModel resource){
    switch (resource.type!){
      case "PSYCHOLOGY_CENTER":
        return  "مركز علاج نفسي";
      default:
        return "غير محدد";
    }
  }
  Widget _buildDetailBody(DirectoryModel resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10.0),
        Text(
          resource.name!,
          style: AppStyles.label_style_w6_16(neutral900),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 16),
        
        _buildFramedRow("البريد الإلكتروني", setCenterSpeciality(resource)?? ''),
        _buildFramedRow(" مدينة", resource.location?.city?? ''),
        _buildFramedRow(" العنوان", resource.location?.address?? ''),
        _buildFramedRow(" رقم الهاتف", resource.phoneNumber?? ''),
        const SizedBox(height: 20),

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
          // Label on the right (remember you have an RTL Directionality)
          Text(
            label,
            style: AppStyles.label_style_w7_30(neutral900),
            textAlign: TextAlign.right,
          ),

          // Use an Expanded so the text can shrink/ellipsis as needed
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: AppStyles.label_style_w5_31(neutral600),
                    textAlign: TextAlign.left,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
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