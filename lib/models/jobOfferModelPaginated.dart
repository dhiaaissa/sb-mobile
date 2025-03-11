import 'package:sabeel/models/JobOfferModel.dart';

class JobOfferPaginationModel {
  List<JobOfferModel>? content;
  int? totalElements;
  int? totalPages;
  int? currentPage;
  int? pageSize;
  bool? isFirst;
  bool? isLast;
  bool? isEmpty;

  JobOfferPaginationModel(
      {this.content,
      this.isEmpty,
      this.currentPage,
      this.isFirst,
      this.isLast,
      this.pageSize,
      this.totalElements,
      this.totalPages});


  factory JobOfferPaginationModel.fromJson(Map<String, dynamic>? json) {
    return JobOfferPaginationModel(
      content: (json?['content'] as List?)?.map((e) => JobOfferModel.fromJson(e)).toList(),
      totalElements: json?['totalElements'] ?? null,
      totalPages: json?['totalPages'] ?? null,
      currentPage: json?['currentPage'] ?? null,
      pageSize: json?['pageSize'] ?? null,
      isFirst: json?['isFirst'] ?? null,
      isLast: json?['isLast'] ?? null,
      isEmpty: json?['isEmpty'] ?? null,
    );
  }
}

