
class PaginatedResponse<T> {
  final List<T> content;
  final int totalElements;
  final int totalPages;
  final int currentPage;
  final int pageSize;
  final bool isFirst;
  final bool isLast;
  final bool isEmpty;
  final SortInfo sortInfo;

  PaginatedResponse({
    required this.content,
    required this.totalElements,
    required this.totalPages,
    required this.currentPage,
    required this.pageSize,
    required this.isFirst,
    required this.isLast,
    required this.isEmpty,
    required this.sortInfo,
  });

  factory PaginatedResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic>) fromJsonT,
      ) {
    // Parse the content array
    final contentList = (json['content'] as List<dynamic>)
        .map((item) => fromJsonT(item as Map<String, dynamic>))
        .toList();

    return PaginatedResponse<T>(
      content: contentList,
      totalElements: json['totalElements'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      currentPage: json['currentPage'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      isFirst: json['isFirst'] ?? false,
      isLast: json['isLast'] ?? false,
      isEmpty: json['isEmpty'] ?? false,
      sortInfo: json['sortInfo'] != null
          ? SortInfo.fromJson(json['sortInfo'] as Map<String, dynamic>)
          : SortInfo.empty(),
    );
  }
}

class SortInfo {
  final bool sorted;
  final bool unsorted;
  final String direction;

  SortInfo({
    required this.sorted,
    required this.unsorted,
    required this.direction,
  });

  factory SortInfo.fromJson(Map<String, dynamic> json) {
    return SortInfo(
      sorted: json['sorted'] as bool,
      unsorted: json['unsorted'] as bool,
      direction: json['direction'] as String,
    );
  }

  factory SortInfo.empty() => SortInfo(
    sorted: false,
    unsorted: true,
    direction: 'ASC',
  );
}
