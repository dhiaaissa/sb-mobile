import 'package:sabeel/models/directoryModel.dart';
import 'package:sabeel/models/paginated_response.dart';

abstract class DirectoryRepository {


  Future <PaginatedResponse<DirectoryModel>> getDirectories({
    required int page,
    required int size,
    String search,
    String sort,
    String sortDirection,
    String? type,
});

  Future<DirectoryModel> getDirectoriesSupportById(String id);

}