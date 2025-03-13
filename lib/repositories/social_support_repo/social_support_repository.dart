import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/resourcedModel.dart';

abstract class SocialSupportRepository {
  Future<PaginatedResponse<ResourcesModel>> getSocialSupportResources({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
  });

}
