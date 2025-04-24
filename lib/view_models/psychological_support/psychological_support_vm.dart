import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/psysupportModel.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/psychological_support_repo/psychological_support_repository.dart';

class PsychologicalSupportViewModel extends ChangeNotifier{

  final PsychologicalSupportRepository _reposotory;

  ApiResponse<PaginatedResponse<PsychologicalSupport>> _response = ApiResponse.loading();
  ApiResponse<PaginatedResponse<PsychologicalSupport>> get response => _response;
  ApiResponse<PsychologicalSupport> _singleResponse = ApiResponse.idle();
  ApiResponse<PsychologicalSupport> get singleResponse => _singleResponse;


  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";
  PsychologicalSupportViewModel(this._reposotory);

  Future <void> getAllPsychologicalSupport  (Map<String, dynamic> queryParams)async {
    await loadPsychologicaltResources(
      page: queryParams["page"],
      size: queryParams["size"],
      search: queryParams["search"],
      sort: queryParams["sort"],
      sortDirection: queryParams["sortDirection"],
    );
  }

  Future <void> loadPsychologicaltResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
  }) async{
    final bool isLoadMore = (page != null && page > 0);

    List<PsychologicalSupport> oldContent =[];
    if (isLoadMore && _response.data != null) {
      oldContent = List.from(_response.data!.content);
    }

    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;

    if (!isLoadMore) {
      _response = ApiResponse.loading();
      notifyListeners();
    }

    try {
      final newPage = await _reposotory.getPsychologicalSupportResources(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
      );

      if (isLoadMore && _response.data != null) {
        oldContent.addAll(newPage.content);

        final mergedResponse = PaginatedResponse<PsychologicalSupport>(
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
    }
    catch (e) {
      _response = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }

  Future<void> fetchSinglePsychologicalSupport(String id) async {
    _singleResponse = ApiResponse.loading();
    notifyListeners();
    try {
      final resource = await _reposotory.getPsychologicalSupportById(id);
      _singleResponse = ApiResponse.completed(resource);
    } catch (e) {
      _singleResponse = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }



  void _setWithMatch(ApiResponse<PaginatedResponse<PsychologicalSupport>> response) {
    debugPrint("Psychological support list with match response: ${response.status}");
    _response = response;
    notifyListeners();
  }


  Future<PaginatedResponse<PsychologicalSupport>> fetchPsySuppNearby (
      Map<String, dynamic> queryParams,
      ) async {

    _response = ApiResponse.loading();
    notifyListeners();

    try {
      final page = await _reposotory.getPsychologicalSupportNearby(queryParams);
      _response =ApiResponse.completed(page);
      return page;
    }
    catch (e){
      _response = ApiResponse.error(e.toString());
      rethrow;
    } finally {
      notifyListeners();
    }

  }
}