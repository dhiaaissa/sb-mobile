// lib/presentation/viewmodels/social_support_view_model.dart

import 'package:flutter/foundation.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/resourcedModel.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository.dart';

class SocialSupportViewModel extends ChangeNotifier {
  final SocialSupportRepository _repository;

  ApiResponse<PaginatedResponse<ResourcesModel>> _response = ApiResponse.loading();
  ApiResponse<dynamic> get response => _response;


  int currentPage = 0;
  int pageSize = 10;
  String searchQuery = "";
  String sortField = "id";
  String sortDirection = "ASC";

  SocialSupportViewModel(this._repository);

  Future<void> loadSocialSupportResources({
    int? page,
    int? size,
    String? search,
    String? sort,
    String? sortDirection,
  }) async {
    currentPage = page ?? currentPage;
    pageSize = size ?? pageSize;
    searchQuery = search ?? searchQuery;
    sortField = sort ?? sortField;
    this.sortDirection = sortDirection ?? this.sortDirection;

    _response = ApiResponse.loading();
    notifyListeners();

    try {
      final paginatedResponse = await _repository.getSocialSupportResources(
        page: currentPage,
        size: pageSize,
        search: searchQuery,
        sort: sortField,
        sortDirection: this.sortDirection,
      );
      ///debugPrint("response vm : $paginatedResponse");

      _response = ApiResponse.completed(paginatedResponse);

    } catch (e) {
      _response = ApiResponse.error(e.toString());
    }
    notifyListeners();
  }
}
