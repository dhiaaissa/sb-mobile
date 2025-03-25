// lib/view_models/directory_view_model.dart

import 'package:flutter/foundation.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/directoryModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/repositories/directories_repo/directory_repository.dart';


class DirectoryViewModel extends ChangeNotifier {
  final DirectoryRepository _repository;

  ApiResponse<PaginatedResponse<DirectoryModel>> _response = ApiResponse.loading();
  ApiResponse<PaginatedResponse<DirectoryModel>> get response => _response;

  ApiResponse<DirectoryModel> _singleResponse = ApiResponse.idle();
  ApiResponse<DirectoryModel> get singleResponse => _singleResponse;

  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";
  String? directoryType; // For filtering by type

  DirectoryViewModel(this._repository);

  Future<void> getAllDirectories(Map<String, dynamic> queryParams) async {
    await loadDirectories(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
      type: queryParams["type"],
    );
  }

  Future<void> loadDirectories({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
    String? type,
  }) async {
    final bool isLoadMore = (page != null && page > 0);

    List<DirectoryModel> oldContent = [];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    // Update parameters
    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;
    directoryType = type ?? directoryType;

    // For initial load, set full-screen loading
    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      final newPage = await _repository.getDirectories(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
        type: directoryType,
      );

      if (isLoadMore && _response.data != null) {
        oldContent.addAll(newPage.content);
        // Manually construct a new PaginatedResponse with merged content.
        final mergedResponse = PaginatedResponse<DirectoryModel>(
          content: oldContent,
          totalElements: newPage.totalElements,
          totalPages: newPage.totalPages,
          currentPage: newPage.currentPage,
          pageSize: newPage.pageSize,
          isFirst: newPage.isFirst,
          isLast: newPage.isLast,
          isEmpty: oldContent.isEmpty,
          sortInfo: newPage.sortInfo,
        );
        _response = ApiResponse.completed(mergedResponse);
        debugPrint("directories : $mergedResponse");
      } else {
        _response = ApiResponse.completed(newPage);
      }
    } catch (e) {
      _response = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }


  Future<void> fetchSingleDirectory(String id) async {
    _singleResponse = ApiResponse.loading();
    notifyListeners();
    try {
      final resource = await _repository.getDirectoriesSupportById(id);
      print("Received resource: $resource");

      _singleResponse = ApiResponse.completed(resource);
    } catch (e ) {
      _singleResponse = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }

}
