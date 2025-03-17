import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';
import 'package:sabeel/models/supportSocialModel.dart';

abstract class PsychologicalSupportRepository {
  Future<PaginatedResponse<FinancialResource>> getPsychologicalSupportResources({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
  });

}
