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
    String sortDirection = "ASC",
    String? type,
  }) async {
      final url = ApiEndPoints.getSocialSupportResources();
      final queryParams = <String, dynamic>{
        "page": page,
        "size": size,
        "search": search,
        "sort": sort,
        "sortDirection": sortDirection,
      };
      if (type != null && type.isNotEmpty) {
        queryParams["type"] = type;
      }
      final token = await GlobalPreferences().getToken();
      final response = await _apiService.get(
        url,
        headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
        queryParams: queryParams,

      );
      debugPrint("resposne repo $response");

      return PaginatedResponse<Supportsocialmodel>.fromJson(
        response,
            (item) => Supportsocialmodel.fromJson(item),
      );
  }

  @override
  Future<Supportsocialmodel> getSocialSupporttById(String id)
    async {
      final token = await GlobalPreferences().getToken();
      final url = ApiEndPoints.getSinglesocialsocialSupport(id);
      debugPrint("Fetching single financial resource: $url");

      final response = await _apiService.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      return Supportsocialmodel.fromJson(response);
    }

  @override
  Future<PaginatedResponse<Supportsocialmodel>> getRecommendedsocialSupp({required int page,
    required int size,
    String search = "",
    String sort = "id",
    String sortDirection = "ASC",
    String? type,
  }) async {

    final url = ApiEndPoints.getRecommendedsocialSupp();


    final queryParams = <String, dynamic>{
      "page": page,
      "size": size,
      "search": search,
      "sort": sort,
      "sortDirection": sortDirection,
    };
    if (type != null && type.isNotEmpty) {
      queryParams["type"] = type;
    }

    final token = await GlobalPreferences().getToken();


    final response = await _apiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      queryParams: queryParams,

    );


    debugPrint("resposne recomended $response");


    return PaginatedResponse<Supportsocialmodel>.fromJson(
      response,
          (item) => Supportsocialmodel.fromJson(item),
    );
  }

  @override
  Future<PaginatedResponse<Supportsocialmodel>> getsocialSupportNearby(Map<String, dynamic> queryParams) async {
    final token = await GlobalPreferences().getToken();
    final url = ApiEndPoints.getNearbySocialSupp();

    final response = await _apiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      queryParams:  queryParams,
    );


    debugPrint("resposne repo nearby $response");


    return PaginatedResponse<Supportsocialmodel>.fromJson(
      response,
          (item) => Supportsocialmodel.fromJson(item),
    );


  }
  }
