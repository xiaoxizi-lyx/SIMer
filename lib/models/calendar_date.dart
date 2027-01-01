import 'package:clock/clock.dart';

/// 日历日期工具：只关心年、月、日。
///
/// 到期日、激活日、上次使用日都是「日历日」，以本地日期的 00:00 表示，
/// 存储为 `yyyy-MM-dd`；天数差按 UTC 日期计算，不受夏令时影响。
abstract final class CalendarDate {
  /// 取 [time] 所在的本地日期（00:00）。
  static DateTime of(DateTime time) {
    final local = time.isUtc ? time.toLocal() : time;
    return DateTime(local.year, local.month, local.day);
  }

  /// 今天（可通过 `package:clock` 在测试中固定）。
  static DateTime today() => of(clock.now());

  static DateTime addDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  /// 从 [from] 到 [to] 相差的日历天数（[to] 在后为正）。
  static int daysBetween(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

  static String format(DateTime date) {
    final d = of(date);
    final month = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year.toString().padLeft(4, '0')}-$month-$day';
  }

  /// 解析 `yyyy-MM-dd`，也兼容 SIMer 1.0 存储的完整时间戳（取其本地日期）。
  /// 无法解析，或日期本身不存在（如 `2026-02-31`）时返回 `null`。
  static DateTime? tryParse(String? value) {
    final parsed = tryParseTimestamp(value);
    return parsed == null ? null : of(parsed);
  }

  /// 解析时间戳或日历日。日期或时刻不存在时返回 `null`，避免被归一化成另一天。
  static DateTime? tryParseTimestamp(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final trimmed = value.trim();
    if (!_isStrictDateTime(trimmed)) return null;
    return DateTime.tryParse(trimmed);
  }

  /// 只接受 `yyyy-MM-dd`，以及其后可选的 `T`/空格时刻（兼容 SIMer 1.0 时间戳）。
  static bool _isStrictDateTime(String value) {
    final match = _dateTimePattern.firstMatch(value);
    if (match == null) return false;
    final year = int.parse(match[1]!);
    final month = int.parse(match[2]!);
    final day = int.parse(match[3]!);
    final normalized = DateTime(year, month, day);
    if (normalized.year != year ||
        normalized.month != month ||
        normalized.day != day) {
      return false;
    }
    final hour = match[4];
    if (hour == null) return true;
    final minute = int.parse(match[5]!);
    final second = int.parse(match[6] ?? '0');
    return int.parse(hour) <= 23 && minute <= 59 && second <= 59;
  }

  static final RegExp _dateTimePattern = RegExp(
    r'^(\d{4})-(\d{2})-(\d{2})'
    r'(?:[T ](\d{2}):(\d{2})(?::(\d{2})(?:\.\d{1,6})?)?(?:Z|[+-]\d{2}:?\d{2})?)?$',
  );
}
