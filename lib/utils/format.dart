/// 1000000 -> "1.000.000"
String formatNumber(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// 1000000 -> "Rp 1.000.000" (saldo negatif -> "-Rp 1.000")
String formatRupiah(int value) {
  final sign = value < 0 ? '-' : '';
  return '${sign}Rp ${formatNumber(value)}';
}

/// DateTime -> "25 / 11 / 2026"
String formatDateSlash(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(date.day)} / ${two(date.month)} / ${date.year}';
}

const List<String> _monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// DateTime -> "1 September 2005"
String formatDateLong(DateTime date) =>
    '${date.day} ${_monthNames[date.month - 1]} ${date.year}';

/// "1 September 2005" -> DateTime
DateTime? parseDateLong(String text) {
  final parts = text.trim().split(' ');
  if (parts.length != 3) return null;
  final day = int.tryParse(parts[0]);
  final month = _monthNames.indexOf(parts[1]) + 1;
  final year = int.tryParse(parts[2]);
  if (day == null || year == null || month == 0) return null;
  return DateTime(year, month, day);
}
