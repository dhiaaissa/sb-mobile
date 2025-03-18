


import 'package:flutter/cupertino.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/ApiEndPoints.dart';
import 'package:sabeel/data/remote/network/NetworkApiService.dart';
import 'package:sabeel/models/directoryModel.dart';

import 'package:sabeel/models/paginated_response.dart';

import 'directory_repository.dart';

class DirectoryRepositoryImpl implements DirectoryRepository{
  final NetworkApiService _networkApiService = NetworkApiService();

  @override
  Future<PaginatedResponse<DirectoryModel>> getDirectories({
    required int page,
    required int size,
    String search = "",
    String sort = "id",
    String sortDirection = "ASC",
    String? type,
  })
  async{
    final token = await GlobalPreferences( ).getToken();
    final String url = ApiEndPoints.getDirectories();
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
    debugPrint("Directory Endpoint: $url");
    debugPrint("Query Params: $queryParams");


    final response = await _networkApiService.getDirectory(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token"
        },
      queryParams: queryParams,
    );

    debugPrint("Directory repo response: $response");

    return PaginatedResponse<DirectoryModel>.fromJson(
      response,
          (item) => DirectoryModel.fromJson(item),
    );
  }

  @override
  Future<DirectoryModel> getDirectoriesSupportById(String id)async {
    final token = await GlobalPreferences().getToken();
    final url = ApiEndPoints.getSingledirectories(id);

    debugPrint("Making GET request to: $url");

    debugPrint("Fetching sgetDirectoriesSupportById: $url");

    final response = await _networkApiService.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );



    return DirectoryModel.fromJson(response);
  }

}