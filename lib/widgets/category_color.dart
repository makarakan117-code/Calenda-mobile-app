import 'package:flutter/material.dart';

Color categoryColor(String category) {
  switch (category.toLowerCase()) {
    case 'work':
      return const Color(0xFF4F6BED);
    case 'personal':
      return const Color(0xFF21A179);
    case 'health':
      return const Color(0xFFED8B35);
    case 'social':
      return const Color(0xFF9B59B6);
    case 'study':
      return const Color(0xFF008B9A);
    default:
      const colors = [
        Color(0xFF607D8B),
        Color(0xFF7B61A8),
        Color(0xFFB05A66),
        Color(0xFF4C8C65),
        Color(0xFFB47728),
      ];
      return colors[category.toLowerCase().hashCode.abs() % colors.length];
  }
}
