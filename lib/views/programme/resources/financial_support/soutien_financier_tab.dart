import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/shared_widget/financeCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/financial_support/financial_support_vm.dart';


class SoutienFinancierTab extends StatefulWidget {
  const SoutienFinancierTab({super.key});

  @override
  State<SoutienFinancierTab> createState() => _SoutienFinancierTabState();
}

class _SoutienFinancierTabState extends State<SoutienFinancierTab> {

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load initial data after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<FinancialSupportViewModel>(context, listen: false);
      vm.getAllFinancial({
        "page": 0,
        "size": 10,
        "search": "",
        "sort": "id",
        "sortDirection": "ASC",
      });
    });
  }

  @override
  void dispose() {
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
            return const Center(child: CircularProgressIndicator());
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
                        crossAxisCount: 2,      // Two items per row
                        mainAxisSpacing: 20.v,  // Vertical spacing between rows
                        mainAxisExtent: 159.v,
                        crossAxisSpacing: 12,   // Horizontal spacing between items
                        childAspectRatio: 0.48,
                      ),
                      itemCount: data.content.length,
                      itemBuilder: (context, index) {
                        final resource = data.content[index];
                        return Financecard(
                          type: resource.type,
                          name: resource.partner.name,
                          city: resource.partner.location?.city,
                          description: resource.description,
                        );
                      },
                    ),
                  ),
                  // Show "Load More" button if more pages are available.
                  if (!data.isLast)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: () async {
                          await vm.loadFinancialSupportResources(
                            page: vm.currentPage + 1,
                            size: 10,
                          );
                          // Delay to allow the UI to update.
                          await Future.delayed(const Duration(milliseconds: 300));
                          // Automatically scroll to the bottom.
                          if (_scrollController.hasClients) {
                            _scrollController.animateTo(
                              _scrollController.position.maxScrollExtent,
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeOut,
                            );
                          }
                        },
                        child: const Text('Load More'),
                      ),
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

