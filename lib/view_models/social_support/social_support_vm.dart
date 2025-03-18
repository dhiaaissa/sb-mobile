import 'package:flutter/foundation.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository.dart';

class SocialSupportViewModel extends ChangeNotifier {
  final SocialSupportRepository _repository;


  ApiResponse<PaginatedResponse<Supportsocialmodel>> _response = ApiResponse.loading();
  ApiResponse<PaginatedResponse<Supportsocialmodel>> get response => _response;
  ApiResponse<Supportsocialmodel> _singleResponse = ApiResponse.idle();
  ApiResponse<Supportsocialmodel> get singleResponse => _singleResponse;


  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";

  SocialSupportViewModel(this._repository);


  /// This method acts as an entry point (like JobOfferVM's getAllJobOffersWithMatch).
  Future<void> getAllSocialSupport(Map<String, dynamic> queryParams) async {
    await loadSocialSupportResources(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
    );
  }

  Future<void> loadSocialSupportResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
  }) async {
    // Determine if this is a load-more request.
    final bool isLoadMore = (page != null && page > 0);

    // If load-more and previous data exists, capture the old content.
    List<Supportsocialmodel> oldContent = [];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    // Update query parameters.
    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;


    // For an initial load, set a full-screen loader.
    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      // Fetch the new page from the repository.
      final newPage = await _repository.getSocialSupportResources(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
      );

      if (isLoadMore && _response.data != null) {
        // Merge the old content with the new page content.
        oldContent.addAll(newPage.content);

        // Manually construct a new PaginatedResponse with the merged content.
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
        // For initial load, simply assign the new page.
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
}
