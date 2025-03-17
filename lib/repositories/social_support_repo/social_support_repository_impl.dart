import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/social_support_repo/social_support_repository.dart';

class SocialSupportRepositoryImpl implements SocialSupportRepository {
  final NetworkApiService _apiService = NetworkApiService();

  @override
  Future<PaginatedResponse<Supportsocialmodel>> getSocialSupportResources({required int page,
    required int size,
    String search = "",
    String sort = "id",
    String sortDirection = "ASC",}) async {
      final url = ApiEndPoints.getSocialSupportResources(
        page: page,
        size: size,
        search: search,
        sort: sort,
        sortDirection: sortDirection,
      );
      final token = await GlobalPreferences().getToken();
      final response = await _apiService.get(
        url,
        headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },);
      debugPrint("resposne repo $response");

      return PaginatedResponse<Supportsocialmodel>.fromJson(
        response,
            (item) => Supportsocialmodel.fromJson(item),
      );
  }
}