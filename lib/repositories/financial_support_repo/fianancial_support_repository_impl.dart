import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/repositories/financial_support_repo/fianancial_support_repository.dart';

class FinaSupportReposotoryImpl implements FinancialSupportReposotory{

  final NetworkApiService _networkApiService = NetworkApiService();
  @override
  Future<PaginatedResponse<FinancialResource>> getFinanacialSupport({required int page, required int size, String search = "",String sort = "id",  String sortDirection = "ASC"}) async {
      final url = ApiEndPoints.getFinancialSupportResources();
      final queryParams = <String, dynamic>{
        "page": page,
        "size": size,
        "search": search,
        "sort": sort,
        "sortDirection": sortDirection,
      };
      final token = await GlobalPreferences().getToken();
      debugPrint("token fiance $token");


      final response = await _networkApiService.get(
          url,
          headers: {
            "Content-Type" :"application/json",
            "Authorization" :"Bearer $token",
          },
        queryParams: queryParams,

      );
      debugPrint("finance repo response $response");
      return PaginatedResponse<FinancialResource>.fromJson(
        response,
            (item) => FinancialResource.fromJson(item),
      );
  }

  @override
  Future<FinancialResource> getFinancialSupportById(String id) async {
    final token = await GlobalPreferences().getToken();
    // Build the URL for a single item
    final url = ApiEndPoints.getSingleFinancialSupport(id);
    debugPrint("Fetching single financial resources 1111: $url");

    final response = await _networkApiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    // Since this is just a single object, parse it directly
    return FinancialResource.fromJson(response);
  }
}


