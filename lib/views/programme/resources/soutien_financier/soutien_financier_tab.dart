import 'package:flutter/material.dart';
import 'package:sabeel/shared_widget/financeCard.dart';
import 'package:sabeel/utils/size_utils.dart';

class SoutienFinancierTab extends StatefulWidget {
  const SoutienFinancierTab({super.key});

  @override
  State<SoutienFinancierTab> createState() => _SoutienFinancierTabState();
}

class _SoutienFinancierTabState extends State<SoutienFinancierTab> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Two items per row
          mainAxisSpacing: 20.v, // Vertical spacing between rows
          mainAxisExtent: 159.v,
          crossAxisSpacing: 12, // Horizontal spacing between items
          childAspectRatio: 0.48,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Financecard(
            title: "نجار",
            points: "500",
            description: "3 سنين خبرة",
            address: 'نابل',
          );
        });
  }
}