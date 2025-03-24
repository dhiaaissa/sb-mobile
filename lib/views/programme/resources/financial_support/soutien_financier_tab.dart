import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/shared_widget/financeCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/financial_support/financial_support_vm.dart';

import 'details_finance_screen.dart';


class SoutienFinancierTab extends StatefulWidget {
  const SoutienFinancierTab({super.key});

  @override
  State<SoutienFinancierTab> createState() => _SoutienFinancierTabState();
}

class _SoutienFinancierTabState extends State<SoutienFinancierTab> {

  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Load initial data after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm =
      Provider.of<FinancialSupportViewModel>(context, listen: false);
      vm.getAllFinancial({
        "page": 0,
        "size": 10,
        "search": "",
        "sort": "id",
        "sortDirection": "ASC",
      });
    });

    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final vm =
    Provider.of<FinancialSupportViewModel>(context, listen: false);
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent &&
        !_isLoading) {
      if (vm.response.data != null && !vm.response.data!.isLast) {
        setState(() {
          _isLoading = true;
        });
        // Use the view model's currentPage to get the next page
        final nextPage = vm.currentPage + 1;
        vm.loadFinancialSupportResources(
          page: nextPage,
          size: 10,
        ).then((_) {
          setState(() {
            _isLoading = false;
          });
        }).catchError((error) {
          setState(() {
            _isLoading = false;
          });
          print("Error loading more resources: $error");
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FinancialSupportViewModel>(
      builder: (context, vm, child) {
        final apiResponse = vm.response;
        switch (apiResponse.status) {
          case Status.loading:
            return ShimmerWidget();
          case Status.error:
            return Center(child: Text('Error: ${apiResponse.message}'));
          case Status.completed:
            final data = apiResponse.data;
            if (data == null || data.content.isEmpty) {
              return const Center(child: Text('No data available'));
            } else {
              return Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // Two items per row
                        mainAxisSpacing: 20.v, // Vertical spacing between rows
                        mainAxisExtent: 180.v,
                        crossAxisSpacing: 12, // Horizontal spacing between items
                        childAspectRatio: 0.48,
                      ),
                      itemCount: data.content.length,
                      itemBuilder: (context, index) {
                        final resource = data.content[index];
                        return Financecard(
                          id: resource.id,
                          type: resource.type,
                          name: resource.partner.name,
                          city: resource.partner.location?.city,
                          description: resource.description,
                        ).onTap((){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailsFinance(financialId:  resource.id),
                            ),
                          );
                        });
                      },
                    ),
                  ),
                  // Show the circular progress indicator at the bottom if loading more.
                  if (_isLoading)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(child: CircularProgressIndicator(color: Colors.orange,)),
                    ),
                ],
              );
            }
          case Status.idle:
            return const SizedBox();
          default:
            return const SizedBox();
        }
      },
    );
  }
}

