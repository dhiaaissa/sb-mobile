import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/psysupportModel.dart';
import 'package:sabeel/models/supportSocialModel.dart';

abstract class PsychologicalSupportRepository {
  Future<PaginatedResponse<PsychologicalSupport>> getPsychologicalSupportResources({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
  });
  Future<PsychologicalSupport> getPsychologicalSupportById(String id);


  Future<PaginatedResponse<PsychologicalSupport>> getPsychologicalSupportNearby(
      Map<String, dynamic> queryParams);
}
