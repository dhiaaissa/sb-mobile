import 'package:flutter/foundation.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository.dart';

class SocialSupportViewModel extends ChangeNotifier {
  final SocialSupportRepository _repository;

  ApiResponse<PaginatedResponse<Supportsocialmodel>> _response = ApiResponse
      .loading();

  ApiResponse<PaginatedResponse<Supportsocialmodel>> get response => _response;

  ApiResponse<Supportsocialmodel> _singleResponse = ApiResponse.idle();

  ApiResponse<Supportsocialmodel> get singleResponse => _singleResponse;

  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";

  // Keep track of the type parameter.
  String? currentType;

  SocialSupportViewModel(this._repository);

  /// Entry point: fetch all social supports with the given query parameters.
  Future<void> getAllSocialSupport(Map<String, dynamic> queryParams) async {
    await loadSocialSupportResources(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
      type: queryParams["type"], // new
    );
  }

  Future<void> loadSocialSupportResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
    String? type,
  }) async {
    final bool isLoadMore = (page != null && page > 0);

    List<Supportsocialmodel> oldContent = [];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;
    currentType = type ?? currentType;

    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      final newPage = await _repository.getSocialSupportResources(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
        type: currentType,
      );

      if (isLoadMore && _response.data != null) {
        oldContent.addAll(newPage.content);

        final mergedResponse = PaginatedResponse<Supportsocialmodel>(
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
      } else {
        _response = ApiResponse.completed(newPage);
      }
    } catch (e) {
      _response = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }


  Future<void> getAllSocialSupportRecomended(
      Map<String, dynamic> queryParams) async {
    await loadSocialRecomendedSupportResources(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
      type: queryParams["type"], // new
    );
  }

  Future<void> loadSocialRecomendedSupportResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
    String? type,
  }) async {
    final bool isLoadMore = (page != null && page > 0);

    List<Supportsocialmodel> oldContent = [];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;
    currentType = type ?? currentType;

    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      final newPage = await _repository.getRecommendedsocialSupp(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
        type: currentType,
      );

      if (isLoadMore && _response.data != null) {
        oldContent.addAll(newPage.content);

        final mergedResponse = PaginatedResponse<Supportsocialmodel>(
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

        debugPrint(" recomended social sup $mergedResponse");
      } else {
        _response = ApiResponse.completed(newPage);
      }
    } catch (e) {
      _response = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }

  Future<void> fetchSingleFinancialSupport(String id) async {
    _singleResponse = ApiResponse.loading();
    notifyListeners();
    try {
      final resource = await _repository.getSocialSupporttById(id);
      _singleResponse = ApiResponse.completed(resource);
    } catch (e) {
      _singleResponse = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }


  Future<PaginatedResponse<Supportsocialmodel>> fetchsocialSuppNearby(
      Map<String, dynamic> queryParams,) async {
    _response = ApiResponse.loading();
    notifyListeners();

    // Track current page, prevent duplicate data fetch
    final page = queryParams['page'] ?? 0;
    if (page != currentPage) {
      currentPage = page; // Update the current page
    }

    try {
      final pageData = await _repository.getsocialSupportNearby(queryParams);
      print("Fetched nearby data: ${pageData.content}"); // Debugging line

      if (page == 0) {
        // First time loading data, just assign the response
        _response = ApiResponse.completed(pageData);
      } else {
        // Handle pagination and prevent duplicate data
        List<Supportsocialmodel> oldContent = List.from(
            _response.data!.content);
        for (var newItem in pageData.content) {
          // Prevent duplicates by checking if the ID already exists
          if (!oldContent.any((item) => item.id == newItem.id)) {
            oldContent.add(newItem);
          }
        }

        // Create a new PaginatedResponse with merged data
        final mergedResponse = PaginatedResponse<Supportsocialmodel>(
          content: oldContent,
          totalElements: pageData.totalElements,
          totalPages: pageData.totalPages,
          currentPage: pageData.currentPage,
          pageSize: pageData.pageSize,
          isFirst: pageData.isFirst,
          isLast: pageData.isLast,
          isEmpty: oldContent.isEmpty,
          sortInfo: pageData.sortInfo,
        );
        _response = ApiResponse.completed(mergedResponse);
      }
    } catch (e) {
      print("Error fetching nearby data: $e"); // Debugging line to log errors
      _response = ApiResponse.error(e.toString());
    } finally {
      notifyListeners();
    }

    return _response.data!;
  }
}