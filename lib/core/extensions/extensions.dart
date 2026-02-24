import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String getGreeting() {
    final hour = this.hour;

    if (hour >= 5 && hour < 12) {
      return 'Bom dia';
    } else if (hour >= 12 && hour < 18) {
      return 'Boa tarde';
    } else {
      return 'Boa noite';
    }
  }

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  String toFormattedString() {
    return DateFormat('d \'de\' MMMM \'de\' y', 'pt_BR').format(this);
  }

  String toShortString() {
    return DateFormat('dd/MM/yyyy', 'pt_BR').format(this);
  }

  String toTimeString() {
    return DateFormat('HH:mm', 'pt_BR').format(this);
  }

  bool isWithinLastDays(int days) {
    final difference = DateTime.now().difference(this).inDays;
    return difference >= 0 && difference < days;
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  bool isValidEmail() {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(this);
  }

  String trimExtra() {
    return trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  String truncate(int length, {String ellipsis = '...'}) {
    if (this.length <= length) return this;
    return '${substring(0, length)}$ellipsis';
  }

  bool isNumeric() {
    return double.tryParse(this) != null;
  }
}

extension ListExtension<T> on List<T> {
  bool get isEmpty => length == 0;
  bool get isNotEmpty => length > 0;
  T? get firstOrNull => isEmpty ? null : first;

  /// Retorna o último elemento ou null se vazia
  T? get lastOrNull => isEmpty ? null : last;
}

/// Extensões para num (int e double)
extension NumExtension on num {
  /// Converte para double com N casas decimais
  double toPrecision(int decimals) {
    final mod = 10.0 * decimals;
    return (this * mod).round() / mod;
  }
}
