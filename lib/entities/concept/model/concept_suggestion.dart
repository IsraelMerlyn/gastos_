class ConceptSuggestion {
  final String normalizedName;
  final String displayName;
  final int usageCount;
  final DateTime lastUsedAt;

  ConceptSuggestion({
    required this.normalizedName,
    required this.displayName,
    required this.usageCount,
    required this.lastUsedAt,
  });
}
