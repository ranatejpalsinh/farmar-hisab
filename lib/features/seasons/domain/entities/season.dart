/// Season lifecycle status from the backend.
enum SeasonStatus {
  active,
  closed;

  static SeasonStatus fromString(String value) {
    return SeasonStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => SeasonStatus.closed,
    );
  }
}

/// Domain entity representing a farm accounting season.
class Season {
  const Season({
    required this.id,
    required this.name,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final DateTime startDate;
  final DateTime? endDate;
  final SeasonStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isActive => status == SeasonStatus.active;

  String get dateRangeLabel {
    final start = _formatDate(startDate);
    if (endDate == null) {
      return '$start — ongoing';
    }
    return '$start — ${_formatDate(endDate!)}';
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }
}
