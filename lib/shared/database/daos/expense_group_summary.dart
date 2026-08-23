class ExpenseGroupSummary {
  final String conceptNormalized;
  final String displayName;
  final double totalAmount;
  final int count;

  ExpenseGroupSummary({
    required this.conceptNormalized,
    required this.displayName,
    required this.totalAmount,
    required this.count,
  });
}
