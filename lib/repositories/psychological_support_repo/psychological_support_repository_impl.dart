import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/psysupportModel.dart';
import 'package:sabeel/models/supportSocialModel.dart';
import 'package:sabeel/repositories/psychological_support_repo/psychological_support_repository.dart';

class PsychologicalSupportRepositoryImp implements PsychologicalSupportRepository {
  final NetworkApiService _networkApiService = NetworkApiService();
  @override
  Future<PaginatedResponse<PsychologicalSupport>> getPsychologicalSupportResources({required int page, required int size,  String search = "",
    String sort = "id",
    String sortDirection = "ASC",}) async {
    final url = ApiEndPoints.getPsychologicalSupportResources();
    final queryParams = <String, dynamic>{
      "page": page,
      "size": size,
      "search": search,
      "sort": sort,
      "sortDirection": sortDirection,
    };
    final token = await GlobalPreferences().getToken();
    final response = await _networkApiService.get(
      url,
      headers: {
        "Content-Type" :"application/json",
        "Authorization" :"Bearer $token",
      },
      queryParams: queryParams,

    );
    return PaginatedResponse<PsychologicalSupport>.fromJson(
      response,
          (item) => PsychologicalSupport.fromJson(item),
    );

  }

  @override
  Future<PsychologicalSupport> getPsychologicalSupportById(String id) async {
    final token = await GlobalPreferences().getToken();
    final url = ApiEndPoints.getSinglepsychologicalSupport(id);
    debugPrint("Fetchingget PsychologicalSupportById: $url");

    final response = await _networkApiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    return PsychologicalSupport.fromJson(response);
  }

  @override
  Future<PaginatedResponse<PsychologicalSupport>> getPsychologicalSupportNearby(Map<String, dynamic> queryParams) async {
    final token = await GlobalPreferences().getToken();
    final url = ApiEndPoints.getNearbyPsySupp();

    final response = await _networkApiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      queryParams:  queryParams,
    );

    return PaginatedResponse<PsychologicalSupport>.fromJson(
      response,
          (item) => PsychologicalSupport.fromJson(item),
    );


  }

}