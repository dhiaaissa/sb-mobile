import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/financial_support_repo/fianancial_support_repository.dart';

class FinancialSupportViewModel extends ChangeNotifier {
  final FinancialSupportReposotory _reposotory;

  ApiResponse<PaginatedResponse<FinancialResource>> _response = ApiResponse.loading();
  ApiResponse<PaginatedResponse<FinancialResource>> get response => _response;


  ApiResponse<FinancialResource> _singleResponse = ApiResponse.idle();
  ApiResponse<FinancialResource> get singleResponse => _singleResponse;


  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";

  FinancialSupportViewModel(this._reposotory);

  Future<void> getAllFinancial(Map<String, dynamic> queryParams) async {
    await loadFinancialSupportResources(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
    );
  }

  Future<void> loadFinancialSupportResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
  }) async {
    // Determine if this is a load-more request (page > 0).
    final bool isLoadMore = (page != null && page > 0);

    // Capture the existing content if loading more.
    List<FinancialResource> oldContent = [];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    // Update parameters.
    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;

    // For an initial load, set the response to loading.
    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      // Fetch the new page from the repository.
      final newPage = await _reposotory.getFinanacialSupport(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
      );

      if (isLoadMore && _response.data != null) {
        // Merge new content with the old content.
        oldContent.addAll(newPage.content);
        // Manually construct a new PaginatedResponse without using copyWith.
        final mergedResponse = PaginatedResponse<FinancialResource>(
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

  Future<void> fetchSingleFinancialSupport(String id) async {
    _singleResponse = ApiResponse.loading();
    notifyListeners();
    try {
      final resource = await _reposotory.getFinancialSupportById(id);
      _singleResponse = ApiResponse.completed(resource);
    } catch (e) {
      _singleResponse = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }


}
