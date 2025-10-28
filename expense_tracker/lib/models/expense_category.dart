import 'package:flutter/material.dart';

class ExpenseCategory {
  final String name;
  final IconData icon;
  final Color color;

  const ExpenseCategory({
    required this.name,
    required this.icon,
    required this.color,
  });

  static const List<ExpenseCategory> categories = [
    ExpenseCategory(
      name: 'Food',
      icon: Icons.restaurant,
      color: Colors.orange,
    ),
    ExpenseCategory(
      name: 'Transport',
      icon: Icons.directions_car,
      color: Colors.blue,
    ),
    ExpenseCategory(
      name: 'Shopping',
      icon: Icons.shopping_bag,
      color: Colors.purple,
    ),
    ExpenseCategory(
      name: 'Entertainment',
      icon: Icons.movie,
      color: Colors.red,
    ),
    ExpenseCategory(
      name: 'Health',
      icon: Icons.medical_services,
      color: Colors.green,
    ),
    ExpenseCategory(
      name: 'Education',
      icon: Icons.school,
      color: Colors.indigo,
    ),
    ExpenseCategory(
      name: 'Bills',
      icon: Icons.receipt,
      color: Colors.amber,
    ),
    ExpenseCategory(
      name: 'Other',
      icon: Icons.category,
      color: Colors.grey,
    ),
  ];

  static ExpenseCategory getCategoryByName(String name) {
    return categories.firstWhere(
      (category) => category.name == name,
      orElse: () => categories.last, // Default to 'Other'
    );
  }
}
