import 'package:sabeel/models/jobModels/JobOfferModel.dart';
import 'package:sabeel/models/trainingModels/trainingContentModel.dart';



class TrainingModelPaginated {
  List<TrainingContent>? content;
  int? totalElements;
  int? totalPages;
  int? currentPage;
  int? pageSize;
  bool? isFirst;
  bool? isLast;
  bool? isEmpty;

  TrainingModelPaginated({
    this.content,
    this.totalElements,
    this.totalPages,
    this.currentPage,
    this.pageSize,
    this.isFirst,
    this.isLast,
    this.isEmpty,
  });

  factory TrainingModelPaginated.fromJson(Map<String, dynamic>? json) {
    return TrainingModelPaginated(
      content: (json?['content'] as List?)
          ?.map((e) => TrainingContent.fromJson(e))
          .toList(),
      totalElements: json?['totalElements'],
      totalPages: json?['totalPages'],
      currentPage: json?['currentPage'],
      pageSize: json?['pageSize'],
      isFirst: json?['isFirst'],
      isLast: json?['isLast'],
      isEmpty: json?['isEmpty'],
    );
  }
}
