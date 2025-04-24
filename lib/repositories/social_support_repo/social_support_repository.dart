import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';

abstract class SocialSupportRepository {
  Future<PaginatedResponse<Supportsocialmodel>> getSocialSupportResources({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
    String? type,

  });

  Future<Supportsocialmodel> getSocialSupporttById(String id);

  Future<PaginatedResponse<Supportsocialmodel>> getRecommendedsocialSupp({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
    String? type,

  });



  Future<PaginatedResponse<Supportsocialmodel>> getsocialSupportNearby(
      Map<String, dynamic> queryParams);
}


