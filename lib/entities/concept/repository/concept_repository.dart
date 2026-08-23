import '../model/concept_suggestion.dart';

abstract class ConceptRepository {
  Stream<List<ConceptSuggestion>> watchTopConcepts({int limit = 8});
  Future<List<ConceptSuggestion>> searchConcepts(String query);
}
