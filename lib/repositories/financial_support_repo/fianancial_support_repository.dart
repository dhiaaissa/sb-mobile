import 'package:sabeel/models/financialsupportModel.dart';
import 'package:sabeel/models/paginated_response.dart';

abstract class FinancialSupportReposotory {
  Future<PaginatedResponse<FinancialResource>> getFinanacialSupport({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,

});

  Future<FinancialResource> getFinancialSupportById(String id);


}