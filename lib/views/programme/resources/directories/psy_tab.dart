import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/models/directoryModel.dart';
import 'package:sabeel/shared_widget/psyCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/view_models/directories/directories_vm.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/views/programme/resources/directories/psy_detail_screen.dart';

class PsyTab extends StatefulWidget {
  const PsyTab({super.key});

  @override
  State<PsyTab> createState() => _PsyTabState();
}

class _PsyTabState extends State<PsyTab> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Fetch initial data (PSYCHOLOGIST) after first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<DirectoryViewModel>(context, listen: false);
      vm.loadDirectories(
        page: 0,
        size: 10,
        type: "PSYCHOLOGIST",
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
          type: "PSYCHOLOGIST",
        ).then((_) {
          setState(() {
            _isLoading = false;
          });
        }).catchError((error) {
          setState(() {
            _isLoading = false;
          });
          print("Error loading more psychologists: $error");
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
              return ShimmerWidget();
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

        final data = vm.response.data;
        if (data == null) {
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
                  crossAxisCount: 2,
                  mainAxisSpacing: 20.v,
                  mainAxisExtent: 180.v,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.48,
                ),
                itemCount: directories.length,
                itemBuilder: (context, index) {
                  final directory = directories[index];
                  print(directory.address);
                  return PsyCard(
                    id: directory.id!,
                    name: directory.name,
                    city: directory.directoryCity,
                    phoneNumber: directory.phoneNumber,
                    address: directory.address!.isEmpty ? "غير محدد ":directory.address!,
                  ).onTap((){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => IncitationDetailScreen(psyId: directory.id!),
                      ),
                    );
                  });
                },
              ),
            ),
            if (_isLoading)
               Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(color: red_color,),
              ),
          ],
        );
      },
    );
  }
}
