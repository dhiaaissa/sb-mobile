import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/resourcedModel.dart';
import 'package:sabeel/shared_widget/communicationCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/social_support/social_support_vm.dart';

class CommunicationTab extends StatefulWidget {
  const CommunicationTab({super.key});

  @override
  State<CommunicationTab> createState() => _CommunicationTabState();
}

class _CommunicationTabState extends State<CommunicationTab> {
  late SocialSupportViewModel viewModel;
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<SocialSupportViewModel>(context, listen: false);
      viewModel.loadSocialSupportResources();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100) {
        if (viewModel.response.status != Status.loading &&
            viewModel.response.data != null &&
            !viewModel.response.data!.isLast) {
          viewModel.loadSocialSupportResources(page: viewModel.currentPage + 1);
        }
      }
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
      builder: (context, viewModel, child) {
        final apiResponse = viewModel.response;
        if (apiResponse.status == Status.loading && apiResponse.data == null) {
          return const Center(child: CircularProgressIndicator());
        } else if (apiResponse.status == Status.error) {
          return Center(child: Text('Error: ${apiResponse.message}'));
        } else if (apiResponse.data == null || apiResponse.data!.content.isEmpty) {
          return const Center(child: Text('No data available'));
        } else {
          final List<ResourcesModel> resources = apiResponse.data!.content;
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
                  itemCount: resources.length,
                  itemBuilder: (context, index) {
                    final resource = resources[index];
                    return CommunicationCard(
                      title: resource.name,
                      points: resource.offeredServices,
                      description: resource.description,
                    );
                  },
                ),
              ),
              if (!apiResponse.data!.isLast)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () {
                      viewModel.loadSocialSupportResources(page: viewModel.currentPage + 1);
                    },
                    child: const Text('Load More'),
                  ),
                ),
              if (apiResponse.status == Status.loading)
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
            ],
          );
        }
      },
    );
  }
}