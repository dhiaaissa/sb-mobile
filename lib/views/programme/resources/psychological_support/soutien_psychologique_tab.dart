import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/shared_widget/psychologieCard.dart';
import 'package:sabeel/shared_widget/shimmer_widget.dart';
import 'package:sabeel/utils/size_utils.dart';
import 'package:sabeel/view_models/psychological_support/psychological_support_vm.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/views/home_page/widgets/psy_home_card.dart';

import 'detail_psy_screen.dart';


class SoutienPsychologiqueTab extends StatefulWidget {
  const SoutienPsychologiqueTab({super.key});

  @override
  State<SoutienPsychologiqueTab> createState() => _SoutienPsychologiqueTabState();
}

class _SoutienPsychologiqueTabState extends State<SoutienPsychologiqueTab> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Load initial data after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = Provider.of<PsychologicalSupportViewModel>(context, listen: false);
      vm.getAllPsychologicalSupport({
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
    final vm = Provider.of<PsychologicalSupportViewModel>(context, listen: false);
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent &&
        !_isLoading) {
      if (vm.response.data != null && !vm.response.data!.isLast) {
        setState(() {
          _isLoading = true;
        });
        vm.loadPsychologicaltResources(
          page: vm.currentPage + 1,
          size: 10,
        ).then((_) {
          setState(() {
            _isLoading = false;
          });
        }).catchError((error) {
          setState(() {
            _isLoading = false;
          });
          print("Error loading more psychological resources: $error");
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
    return Consumer<PsychologicalSupportViewModel>(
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
              return const Center(child: Text('معناش موارد متع دعم نفسي حالياً'));
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    const PsyHomeCard(),
                    SizedBox(height: 25 ,),
                    GridView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 20.v,
                        mainAxisExtent: 185.v,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.48,
                      ),
                      itemCount: data.content.length,
                      itemBuilder: (context, index) {
                        final resource = data.content[index];
                        return Psychologiecard(
                          id: resource.id,
                          name: resource.name,
                          city: resource.resourceCity,
                          type: resource.target,
                          description: resource.responsible,
                        ).onTap((){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailPsy(PsyId: resource.id),
                            ),
                          );
                        });
                      },
                    ),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
                      ),
                  ],
                ),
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
