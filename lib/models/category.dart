import 'package:flutter/material.dart';

class ItemCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const ItemCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

const List<ItemCategory> categories = [
  ItemCategory(id: 'all', name: 'الكل', icon: Icons.grid_view_rounded, color: Color(0xFF2E7D32)),
  ItemCategory(id: 'furniture', name: 'أثاث', icon: Icons.chair_rounded, color: Color(0xFF795548)),
  ItemCategory(id: 'electronics', name: 'إلكترونيات', icon: Icons.devices_rounded, color: Color(0xFF1565C0)),
  ItemCategory(id: 'clothes', name: 'ملابس', icon: Icons.checkroom_rounded, color: Color(0xFF6A1B9A)),
  ItemCategory(id: 'books', name: 'كتب', icon: Icons.menu_book_rounded, color: Color(0xFFE65100)),
  ItemCategory(id: 'kitchen', name: 'مطبخ', icon: Icons.kitchen_rounded, color: Color(0xFFC62828)),
  ItemCategory(id: 'toys', name: 'ألعاب', icon: Icons.toys_rounded, color: Color(0xFFF57F17)),
  ItemCategory(id: 'other', name: 'غير ذلك', icon: Icons.more_horiz_rounded, color: Color(0xFF546E7A)),
];
