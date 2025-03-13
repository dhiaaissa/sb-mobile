import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'jobOfferContentModel.dart';


class JobOfferPaginationModel {
  List<JobOfferContentModel>? content;
  int? totalElements;
  int? totalPages;
  int? currentPage;
  int? pageSize;
  bool? isFirst;
  bool? isLast;
  bool? isEmpty;
  bool? sorted;
  String? sortDirection;

  JobOfferPaginationModel({
    this.content,
    this.totalElements,
    this.totalPages,
    this.currentPage,
    this.pageSize,
    this.isFirst,
    this.isLast,
    this.isEmpty,
    this.sorted,
    this.sortDirection,
  });

  factory JobOfferPaginationModel.fromJson(Map<String, dynamic>? json) {
    return JobOfferPaginationModel(
      content: (json?["content"] as List?)?.map((e) {
        return JobOfferContentModel.fromJson(e);
      }).toList(),
      totalElements: json?['totalElements'] as int?,
      totalPages: json?['totalPages'] as int?,
      currentPage: json?['currentPage'] as int?,
      pageSize: json?['pageSize'] as int?,
      isFirst: json?['isFirst'] as bool?,
      isLast: json?['isLast'] as bool?,
      isEmpty: json?['isEmpty'] as bool?,
      sorted: json?["sortInfo"]?["sorted"] as bool?,
      sortDirection: json?["sortInfo"]?["direction"] as String?,
    );
  }
}
