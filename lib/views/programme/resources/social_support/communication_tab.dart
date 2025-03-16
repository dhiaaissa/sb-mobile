import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/shared_widget/communicationCard.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';
import 'package:sabeel/utils/size_utils.dart';

class CommunicationTab extends StatefulWidget {
  const CommunicationTab({Key? key}) : super(key: key);
  @override
  State<CommunicationTab> createState() => _CommunicationTabState();
}

class _CommunicationTabState extends State<CommunicationTab> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<SocialSupportViewModel>(context, listen: false);
      vm.getAllSocialSupport({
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
    return Consumer<SocialSupportViewModel>(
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
                        crossAxisCount: 2,
                        mainAxisSpacing: 20.v,
                        mainAxisExtent: 159.v,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.48,
                      ),
                      itemCount: data.content.length,
                      itemBuilder: (context, index) {
                        final resource = data.content[index];
                        return CommunicationCard(
                          type: resource.organizer,
                          name: resource.partner?.name,
                          city: resource.partner?.location?.city,
                          description: resource.description,
                        );
                      },
                    ),
                  ),
                  if (!data.isLast)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: () async {
                          await vm.loadSocialSupportResources(page: vm.currentPage + 1, size: 10);
                          await Future.delayed(const Duration(milliseconds: 300));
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
          case Status.loading:
            return const SizedBox();
          default:
            return const SizedBox();
        }
      },
    );
  }
}
