// Định nghĩa các tiện ích dùng chung cho toàn app

import 'package:flutter/material.dart';
import 'package:oziquitsmoking/core/utils/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

Size getSizeWidget(GlobalKey key) {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  return renderBox.size;
}

Color hexToColor(String hex) {
  hex = hex.replaceAll('#', '').toUpperCase();
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}

String generate() {
  return const Uuid().v7();
}

int daysInMonth(int year, int month) {
  var beginningNextMonth = (month < 12)
      ? DateTime(year, month + 1, 1)
      : DateTime(year + 1, 1, 1);
  var lastDayOfMonth = beginningNextMonth.subtract(Duration(days: 1));
  return lastDayOfMonth.day;
}

double bmiCalculate({required double weightKg, required double heightCm}) {
  double heightM = heightCm / 100;
  return weightKg / (heightM * heightM);
}

void launchEmail({required String email}) async {
  Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: email,
    query: encodeQueryParameters(<String, String>{
      'subject': ' Feedback !',
      'body': 'App Name: ${AppConstants.appName} \n Feedback: ',
    }),
  );

  if (await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication)) {
    await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication);
  } else {
    throw 'Không thể mở ứng dụng email';
  }
}

String? encodeQueryParameters(Map<String, String> params) {
  return params.entries
      .map(
        (MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
      )
      .join('&');
}

bool babyWeightCheck(int weeks, int days, double weight, String gender) {
  // Bảng cân nặng chuẩn (đơn vị: gram)
  final Map<int, double> maleStandard = {
    12: 14,
    13: 23,
    14: 43,
    15: 70,
    16: 100,
    17: 140,
    18: 190,
    19: 240,
    20: 300,
    21: 360,
    22: 430,
    23: 500,
    24: 600,
    25: 660,
    26: 760,
    27: 875,
    28: 1005,
    29: 1150,
    30: 1320,
    31: 1500,
    32: 1700,
    33: 1900,
    34: 2100,
    35: 2300,
    36: 2500,
    37: 2750,
    38: 3000,
    39: 3200,
    40: 3400,
    41: 3550,
    42: 3600,
  };

  final Map<int, double> femaleStandard = {
    12: 13,
    13: 21,
    14: 40,
    15: 65,
    16: 95,
    17: 130,
    18: 170,
    19: 220,
    20: 270,
    21: 320,
    22: 380,
    23: 450,
    24: 550,
    25: 610,
    26: 700,
    27: 800,
    28: 920,
    29: 1050,
    30: 1200,
    31: 1370,
    32: 1550,
    33: 1750,
    34: 1950,
    35: 2150,
    36: 2350,
    37: 2550,
    38: 2750,
    39: 2950,
    40: 3150,
    41: 3250,
    42: 3300,
  };

  // Chọn bảng chuẩn theo giới tính
  final standard = gender.toLowerCase() == 'male'
      ? maleStandard
      : femaleStandard;

  // Nếu có ngày lẻ, nội suy nhẹ (mỗi ngày ~1/7 trọng lượng tăng giữa 2 tuần)
  double base = standard[weeks]!;
  double next = standard.containsKey(weeks + 1) ? standard[weeks + 1]! : base;
  double expected = base + (next - base) * (days / 7);

  // Tính ngưỡng dao động ±10%
  double lower = expected * 0.9;
  double upper = expected * 1.1;

  // Kiểm tra cân nặng
  bool isNormal = weight >= lower && weight <= upper;

  return isNormal;
}

bool isMomWeightNormal({
  required double prePregnancyWeight,
  required double currentWeight,
  required int weeks,
  required double heightCm,
  required bool isTwins,
}) {
  // Tính mức tăng hiện tại
  double gained = currentWeight - prePregnancyWeight;

  // Xác định ngưỡng khuyến nghị
  double minGain, maxGain;

  if (weeks <= 12) {
    minGain = isTwins ? 1.0 : 0.5;
    maxGain = isTwins ? 2.5 : 2.0;
  } else if (weeks <= 27) {
    double base = isTwins ? 1.5 : 1.0; // mức tăng 3 tháng đầu
    double perWeek = isTwins ? 0.65 : 0.45;
    minGain = base + perWeek * (weeks - 12);
    maxGain = minGain + 2.0; // thêm biên ±2kg
  } else {
    double base = isTwins ? 11.0 : 7.0;
    double perWeek = isTwins ? 0.55 : 0.35;
    minGain = base + perWeek * (weeks - 28);
    maxGain = minGain + 2.0;
  }

  return gained >= minGain && gained <= maxGain;
}

/// Tính percentile fundal height dựa vào tuần thai và chiều cao tử cung (mm)
/// Dữ liệu dựa trên công thức y học: FH (cm) ≈ Gestational Age (weeks) ± 2-3cm
String getFundalHeightPercentile(int weeks, int days, double heightMm) {
  // Bảng dữ liệu chuẩn (theo WHO và ACOG guidelines, đơn vị mm)
  // Khớp với dữ liệu trong FundalHeightPercentileChart
  final data = {
    10: {
      'p3': 40,
      'p5': 45,
      'p10': 50,
      'p30': 60,
      'p50': 65,
      'p90': 75,
      'p95': 80,
    },
    15: {
      'p3': 95,
      'p5': 100,
      'p10': 105,
      'p30': 115,
      'p50': 120,
      'p90': 135,
      'p95': 140,
    },
    20: {
      'p3': 160,
      'p5': 165,
      'p10': 170,
      'p30': 180,
      'p50': 185,
      'p90': 200,
      'p95': 205,
    },
    25: {
      'p3': 210,
      'p5': 215,
      'p10': 220,
      'p30': 235,
      'p50': 240,
      'p90': 255,
      'p95': 260,
    },
    30: {
      'p3': 260,
      'p5': 265,
      'p10': 270,
      'p30': 285,
      'p50': 290,
      'p90': 305,
      'p95': 310,
    },
    35: {
      'p3': 300,
      'p5': 305,
      'p10': 310,
      'p30': 330,
      'p50': 335,
      'p90': 350,
      'p95': 350,
    },
    40: {
      'p3': 330,
      'p5': 335,
      'p10': 340,
      'p30': 350,
      'p50': 350,
      'p90': 350,
      'p95': 350,
    },
  };

  // Tìm tuần gần nhất trong bảng (10, 15, 20, 25, 30, 35, 40)
  // Nếu tuần nằm giữa 2 mốc, nội suy tuyến tính
  int lowerWeek = data.keys.where((w) => w <= weeks).isEmpty
      ? data.keys.first
      : data.keys.where((w) => w <= weeks).reduce((a, b) => a > b ? a : b);
  int upperWeek = data.keys.where((w) => w > weeks).isEmpty
      ? data.keys.last
      : data.keys.where((w) => w > weeks).reduce((a, b) => a < b ? a : b);

  Map<String, double> thresholds;

  if (lowerWeek == upperWeek) {
    // Đúng tuần trong bảng
    thresholds = data[lowerWeek]!.map((k, v) => MapEntry(k, v.toDouble()));
  } else {
    // Nội suy giữa 2 tuần
    final lower = data[lowerWeek]!;
    final upper = data[upperWeek]!;
    final ratio = (weeks - lowerWeek) / (upperWeek - lowerWeek);

    thresholds = {
      'p3': lower['p3']! + (upper['p3']! - lower['p3']!) * ratio,
      'p5': lower['p5']! + (upper['p5']! - lower['p5']!) * ratio,
      'p10': lower['p10']! + (upper['p10']! - lower['p10']!) * ratio,
      'p30': lower['p30']! + (upper['p30']! - lower['p30']!) * ratio,
      'p50': lower['p50']! + (upper['p50']! - lower['p50']!) * ratio,
      'p90': lower['p90']! + (upper['p90']! - lower['p90']!) * ratio,
      'p95': lower['p95']! + (upper['p95']! - lower['p95']!) * ratio,
    };
  }

  // Điều chỉnh thêm cho số ngày lẻ (days)
  if (days > 0 && upperWeek > lowerWeek) {
    final dailyAdjust = days / 7.0;
    thresholds = thresholds.map((k, v) {
      final nextWeekValue = data[upperWeek]![k]!;
      return MapEntry(
        k,
        v + (nextWeekValue - v) * dailyAdjust / (upperWeek - lowerWeek),
      );
    });
  }

  // Xác định percentile dựa trên chiều cao đo được
  if (heightMm < thresholds['p3']!) return "Below 3rd";
  if (heightMm <= thresholds['p3']!) return "3rd";
  if (heightMm <= thresholds['p5']!) return "5th";
  if (heightMm <= thresholds['p10']!) return "10th";
  if (heightMm <= thresholds['p30']!) return "30th";
  if (heightMm <= thresholds['p50']!) return "50th";
  if (heightMm <= thresholds['p90']!) return "90th";
  if (heightMm <= thresholds['p95']!) return "95th";
  return "Above 95th";
}

String getFundalHeightStatus(String percentile) {
  switch (percentile) {
    case "Below 3rd":
    case "3rd":
    case "5th":
    case "10th":
      return "low";
    case "30th":
    case "50th":
    case "90th":
      return "normal";
    case "95th":
    case "Above 95th":
      return "high";
    default:
      return "Unknown";
  }
}

int calculateGestationalWeek(DateTime conceptionDate, {DateTime? now}) {
  now ??= DateTime.now();
  final difference = now.difference(conceptionDate).inDays;
  if (difference < 0) return 0; // nếu nhập ngày trong tương lai
  final week = (difference / 7).floor() + 1; // +2 tuần do quy ước
  return week;
}

Size? getWidgetSize(GlobalKey key) {
  final RenderBox? renderBox =
      key.currentContext?.findRenderObject() as RenderBox?;
  return renderBox?.size;
}

Offset? getWidgetPosition(GlobalKey key) {
  final RenderBox? renderBox =
      key.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox != null) {
    final position = renderBox.localToGlobal(Offset.zero);
    return position;
  }
  return null;
}

Size calculateTextSize(String text, TextStyle style, {int? maxLines}) {
  final TextPainter textPainter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: maxLines,
    textDirection: TextDirection.ltr,
  )..layout(minWidth: 0, maxWidth: double.infinity);
  return textPainter.size;
}
