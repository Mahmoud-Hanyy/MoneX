import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class Category extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int colorValue;

  @HiveField(3)
  final int iconCodePoint;

  @HiveField(4)
  final bool isCustom;

  Category({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.iconCodePoint,
    this.isCustom = false,
  });

  Color get color => Color(colorValue);
  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');

  static List<Category> get defaultCategories {
    return [
      Category(id: 'food', name: 'Food & Groceries', colorValue: 0xFFFF5722, iconCodePoint: Icons.fastfood.codePoint),
      Category(id: 'transport', name: 'Transportation', colorValue: 0xFF2196F3, iconCodePoint: Icons.directions_car.codePoint),
      Category(id: 'housing', name: 'Housing / Rent', colorValue: 0xFF795548, iconCodePoint: Icons.home.codePoint),
      Category(id: 'bills', name: 'Bills & Utilities', colorValue: 0xFF607D8B, iconCodePoint: Icons.receipt.codePoint),
      Category(id: 'shopping', name: 'Shopping', colorValue: 0xFFE91E63, iconCodePoint: Icons.shopping_bag.codePoint),
      Category(id: 'entertainment', name: 'Entertainment', colorValue: 0xFF9C27B0, iconCodePoint: Icons.movie.codePoint),
      Category(id: 'health', name: 'Health & Pharmacy', colorValue: 0xFFF44336, iconCodePoint: Icons.local_hospital.codePoint),
      Category(id: 'education', name: 'Education', colorValue: 0xFF3F51B5, iconCodePoint: Icons.school.codePoint),
      Category(id: 'subscriptions', name: 'Subscriptions', colorValue: 0xFF00BCD4, iconCodePoint: Icons.subscriptions.codePoint),
      Category(id: 'social', name: 'Social & Gifts', colorValue: 0xFFFFC107, iconCodePoint: Icons.card_giftcard.codePoint),
      Category(id: 'savings', name: 'Savings & Investments', colorValue: 0xFF4CAF50, iconCodePoint: Icons.savings.codePoint),
      Category(id: 'travel', name: 'Travel', colorValue: 0xFFFF9800, iconCodePoint: Icons.flight.codePoint),
      Category(id: 'kids', name: 'Kids & Family', colorValue: 0xFF8BC34A, iconCodePoint: Icons.child_care.codePoint),
      Category(id: 'pets', name: 'Pets', colorValue: 0xFF009688, iconCodePoint: Icons.pets.codePoint),
      Category(id: 'other', name: 'Other / Misc', colorValue: 0xFF9E9E9E, iconCodePoint: Icons.category.codePoint),
    ];
  }
}
