/// Lightweight date formatting helpers for CampusHub event cards & details.
class DateFormatters {
  DateFormatters._();

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String shortDate(DateTime date) {
    final month = _months[date.month - 1];
    return '${date.day} $month ${date.year}';
  }

  static String compactDate(DateTime date) {
    final month = _months[date.month - 1];
    return '${date.day} $month';
  }

  static String deadlineCountdown(DateTime deadline, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    final today = DateTime(reference.year, reference.month, reference.day);
    final target = DateTime(deadline.year, deadline.month, deadline.day);
    final diff = target.difference(today).inDays;
    if (diff < 0) return 'Closed';
    if (diff == 0) return 'Closes today';
    if (diff == 1) return '1 day left';
    return '$diff days left';
  }
}
