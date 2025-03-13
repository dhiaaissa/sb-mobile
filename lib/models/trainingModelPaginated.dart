import 'package:sabeel/models/JobOfferModel.dart';
import 'package:sabeel/models/trainingModel.dart';

class TrainingModelPaginated {
  List<TrainingModel>? content;
  int? totalElements;
  int? totalPages;
  int? currentPage;
  int? pageSize;
  bool? isFirst;
  bool? isLast;
  bool? isEmpty;

  TrainingModelPaginated(
      {this.content,
        this.isEmpty,
        this.currentPage,
        this.isFirst,
        this.isLast,
        this.pageSize,
        this.totalElements,
        this.totalPages});


  factory TrainingModelPaginated.fromJson(Map<String, dynamic>? json) {
    return TrainingModelPaginated(
      content: (json?['content'] as List?)!.map((e) => TrainingModel.fromJson(e)).toList(),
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

