// Định nghĩa các màu sắc dùng trong app
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFF135BEC); // Hồng chủ đạo
  static const Color primaryButton = Color(0xFF252525); // Nút chính
  static Color disabledButton = Color(0xFF252525).withOpacity(0.15); // Nút bị vô hiệu hóa
  static const Color accent = Color(0xFFA259D9); // Tím nhạt
  static const Color select = Color(0xFFFE4E7A); // Màu chọn
  static const Color backgroundLight = Color(0xFFFFFFFF); // Nền sáng
  static const Color backgroundDark = Color(0xFF22223B); // Nền tối
  static const Color textPrimary = Color(0xFF22223B); // Text chính
  static const Color textSecondary = Color(0xFF6D6D6D); // Text phụ
  static const Color icon = Color(0xFFFF6FA9); // Icon hồng
  static const Color border = Color(0xFFE0E0E0); // Viền xám nhạt
  static const Color error = Color(0xFFFF4D4D); // Màu lỗi
  static const Color success = Color(0xFF00C759); // Màu thành công
  static const Color warning = Color(0xFFFFC107); // Màu cảnh báo
  static const Color info = Color(0xFF2196F3); // Màu thông tin
  static const Color blueTerm = Color(0xFF008EE6); // Màu xanh dương
  static const Color ovulation = Color(0xff00B985);
  static const Color colorDelete = Color(0xffFF2222);
  static const Color progressColor = Color(0xffF69C20);
  static const Color dividerColor = Color(0xffF3F3F3);
  

  static const Color textColorDark = Color(
    0xFFFFFFFF,
  ); // Text màu sáng cho nền tối
  static const Color textColorLight = Color(
    0xFF000000,
  ); // Text màu tối cho nền sáng

  static List<Color> get gradientColors => [primary, primary];

  static List<Color> get gradientColorsSub => [
    const Color(0xFFFC466B),
    const Color(0xFF3F5EFB),
  ];
}
