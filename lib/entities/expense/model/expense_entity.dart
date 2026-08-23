class ExpenseEntity {
  final String id;
  final double amount;
  final String concept;
  final String conceptNormalized;
  final String? note;
  final DateTime date;
  final DateTime createdAt;

  ExpenseEntity({
    required this.id,
    required this.amount,
    required this.concept,
    required this.conceptNormalized,
    this.note,
    required this.date,
    required this.createdAt,
  });

  static String normalizeConcept(String rawConcept) {
    return rawConcept
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[áàäâ]'), 'a')
        .replaceAll(RegExp(r'[éèëê]'), 'e')
        .replaceAll(RegExp(r'[íìïî]'), 'i')
        .replaceAll(RegExp(r'[óòöô]'), 'o')
        .replaceAll(RegExp(r'[úùüû]'), 'u')
        .replaceAll(RegExp(r'[ñ]'), 'n');
  }
}
