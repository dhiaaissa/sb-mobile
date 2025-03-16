// lib/views/directory/psy_tab.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/directoryModel.dart';
import 'package:sabeel/shared_widget/psyCard.dart';
import 'package:sabeel/view_models/directories/directories_vm.dart';
import 'package:sabeel/utils/size_utils.dart';

class PsyTab extends StatefulWidget {
  const PsyTab({super.key});

  @override
  State<PsyTab> createState() => _PsyTabState();
}

class _PsyTabState extends State<PsyTab> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial data (PSYCHOLOGIST) after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<DirectoryViewModel>(context, listen: false);
      vm.loadDirectories(
        page: 0,
        size: 10,
        type: "PSYCHOLOGIST",
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DirectoryViewModel>(
      builder: (context, vm, child) {
        final apiResponse = vm.response;

        switch (apiResponse.status) {
          case Status.loading:
          // Show a full-screen loader for the initial load
            if (apiResponse.data == null) {
              return const Center(child: CircularProgressIndicator());
            }
            // If we already have data but status is loading,
            // we can still show the data plus a small loader at the bottom
            break;

          case Status.error:
            return Center(child: Text('Error: ${apiResponse.message}'));

          case Status.completed:
            if (apiResponse.data == null || apiResponse.data!.content.isEmpty) {
              return const Center(child: Text('No data available'));
            }
            break;

          default:
          // For idle or other states
            return const SizedBox();
        }

        // If we get here, we have some data to display
        final data = apiResponse.data;
        if (data == null) {
          // Edge case if data is still null
          return const Center(child: CircularProgressIndicator());
        }

        final directories = data.content;

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                controller: _scrollController,
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Two items per row
                  mainAxisSpacing: 20.v, // Vertical spacing
                  mainAxisExtent: 159.v,
                  crossAxisSpacing: 12, // Horizontal spacing
                  childAspectRatio: 0.48,
                ),
                itemCount: directories.length,
                itemBuilder: (context, index) {
                  final directory = directories[index];
                  return PsyCard(
                    name: directory.name,
                    city: directory.city,
                    phoneNumber: directory.phoneNumber,
                      address: directory.address
                  );
                },
              ),
            ),
            // Show Load More button if we are not on the last page
            if (!data.isLast)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () async {
                    // Load next page
                    await vm.loadDirectories(
                      page: vm.currentPage + 1,
                      size: vm.pageSize,
                      type: "PSYCHOLOGIST",
                    );
                    // Optional: automatically scroll to bottom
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
            if (apiResponse.status == Status.loading && data.content.isNotEmpty)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
          ],
        );
      },
    );
  }
}