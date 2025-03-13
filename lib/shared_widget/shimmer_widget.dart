import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two items per row
        mainAxisSpacing: 20.v, // Vertical spacing between rows
        mainAxisExtent: 120.v,
        crossAxisSpacing: 1, // Horizontal spacing between items
        childAspectRatio: 0.48,
      ),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Rectangle for the image
                Container(
                  width: 130.0,
                  height: 100.0,
                  color: Colors.white,
                  margin: EdgeInsets.only(right: 16.0),
                ),
                // Column for text lines
              ],
            ),
          ),
        );
      },
    );
  }
}
