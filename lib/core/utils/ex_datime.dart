// import 'package:intl/intl.dart';

// extension ExDateTime on DateTime {
//   String toddMMyyyy() {
//     return DateFormat(
//       'dd MMM yyyy',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String get toMMMMddyyyy {
//     return DateFormat(
//       'MMMM dd, yyyy',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String toWithFomat(String format) {
//     return DateFormat(
//       format,
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String get MMMMyyyy {
//     return DateFormat(
//       'MMMM, yyyy',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String get MMMyyyy {
//     return DateFormat(
//       'MMM, yyyy',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String get MMMM {
//     return DateFormat(
//       'MMMM',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   DateTime removeTime() {
//     return DateTime(year, month, day);
//   }

//   int get toDateInt {
//     final formatted = DateFormat(
//       'yyyyMMdd',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//     return int.parse(formatted);
//   }

//   int get toHHmmInt {
//     final formatted = DateFormat(
//       'HHmm',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//     return int.parse(formatted);
//   }

//   int get toYearMonthInt {
//     final formatted = DateFormat(
//       'yyyyMM',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//     return int.parse(formatted);
//   }

//   String get toMMyyyy {
//     return DateFormat('MMM yyyy').format(this);
//   }

//   String get toMMMdd => DateFormat('MMM dd').format(this);

//   String get toNameMMMMddyyyy => DateFormat(
//     'EEEE, MMMM dd yyyy',
//     Shared.instance.cacheContext.l10n.locale_country,
//   ).format(this);

//   String get MMMMddyyyy {
//     return DateFormat(
//       'MMMM dd, yyyy',
//       Shared.instance.cacheContext.l10n.locale_country,
//     ).format(this);
//   }

//   String formatDateTime() {
//     final now = DateTime.now();
//     final locale = Shared.instance.cacheContext.l10n.locale_country;
//     final l10n = Shared.instance.cacheContext.l10n;
//     final diff = now.difference(this);

//     // Future times or same moment: show clock time
//     if (diff.isNegative) {
//       return DateFormat('HH:mm', locale).format(this);
//     }

//     if (toDateInt == now.toDateInt) {
//       final minutes = diff.inMinutes;
//       if (minutes >= 1 && minutes < 60) {
//         // 1 -> 59 minutes before
//         return l10n.minutesAgo(minutes.toString());
//       }
//       final hours = diff.inHours;
//       if (hours >= 1 && hours < 24) {
//         // 1 -> 23 hours before
//         return l10n.hoursAgo(hours.toString());
//       }
//       // Same day but beyond 23h (shouldn't normally happen) or under 1 minute
//       return DateFormat('HH:mm', locale).format(this);
//     } else if (toDateInt == now.subtract(const Duration(days: 1)).toDateInt) {
//       return l10n.notificationYesterday;
//     } else {
//       return DateFormat('dd/MM/yyyy', locale).format(this);
//     }
//   }
// }
