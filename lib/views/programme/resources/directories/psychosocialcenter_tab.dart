import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/directoryModel.dart';
import 'package:sabeel/shared_widget/psychosocialcenterCard.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/directories/directories_vm.dart';
import 'package:sabeel/views/programme/resources/directories/psychosocialcenter_detail_screen.dart';

class PsychosocialcenterTab extends StatefulWidget {

  const PsychosocialcenterTab({super.key});

  @override
  State<PsychosocialcenterTab> createState() => _PsychosocialcenterTabState();
}

class _PsychosocialcenterTabState extends State<PsychosocialcenterTab> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<DirectoryViewModel>(context, listen: false);
      vm.loadDirectories(
        page: 0,
        size: 10,
        type: "PSYCHOLOGY_CENTER",
      );
    });
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final vm = Provider.of<DirectoryViewModel>(context, listen: false);
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent &&
        !_isLoading) {
      final data = vm.response.data;
      if (data != null && !data.isLast) {
        setState(() {
          _isLoading = true;
        });
        vm.loadDirectories(
          page: vm.currentPage + 1,
          size: 10,
          type: "PSYCHOLOGY_CENTER",
        ).then((_) {
          setState(() {
            _isLoading = false;
          });
        }).catchError((error) {
          setState(() {
            _isLoading = false;
          });
          print("Error loading more psychology centers: $error");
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
    return Consumer<DirectoryViewModel>(
      builder: (context, vm, child) {
        final apiResponse = vm.response;
        switch (apiResponse.status) {
          case Status.loading:
            if (apiResponse.data == null) {
              return const Center(child: CircularProgressIndicator());
            }
            break;
          case Status.error:
            return Center(child: Text('Error: ${apiResponse.message}'));
          case Status.completed:
            if (apiResponse.data == null || apiResponse.data!.content.isEmpty) {
              return const Center(child: Text('No data available'));
            }
            break;
          default:
            return const SizedBox();
        }

        final data = apiResponse.data;
        if (data == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final directories = data.content;

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                controller: _scrollController,
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10.v,
                  mainAxisExtent: 180.v,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.48,
                ),
                itemCount: directories.length,
                itemBuilder: (context, index) {
                  final directory = directories[index];
                  return PsychosocialcenterCard(
                    id: directory.id!,
                    name: directory.name,
                    city: directory.location?.city,
                    phoneNumber: directory.phoneNumber,
                    address: directory.location?.address

                  ).onTap((){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PsycenterDetailScreen(psycenterId: directory.id!),
                      ),
                    );
                  });
                },
              ),
            ),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(color: light_green,),
              ),
          ],
        );
      },
    );
  }
}
