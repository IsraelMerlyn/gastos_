import '../../../shared/database/app_database.dart';
import '../../../shared/database/daos/concept_dao.dart';
import '../model/concept_suggestion.dart';
import 'concept_repository.dart';

class ConceptRepositoryImpl implements ConceptRepository {
  final ConceptDao _conceptDao;

  ConceptRepositoryImpl(this._conceptDao);

  @override
  Stream<List<ConceptSuggestion>> watchTopConcepts({int limit = 8}) {
    return _conceptDao.watchTopConcepts(limit: limit).map((list) {
      return list.map(_mapToEntity).toList();
    });
  }

  @override
  Future<List<ConceptSuggestion>> searchConcepts(String query) async {
    final results = await _conceptDao.searchConcepts(query);
    return results.map(_mapToEntity).toList();
  }

  ConceptSuggestion _mapToEntity(ConceptTableData data) {
    return ConceptSuggestion(
      normalizedName: data.normalizedName,
      displayName: data.displayName,
      usageCount: data.usageCount,
      lastUsedAt: data.lastUsedAt,
    );
  }
}
