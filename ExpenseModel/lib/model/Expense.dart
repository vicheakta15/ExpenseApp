import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

enum ExpenseType {
  food(iconData: Icons.fastfood),
  travel(iconData: Icons.directions_bus),
  leisure(iconData: Icons.movie),
  work(iconData: Icons.work);

  const ExpenseType({required this.iconData});
  final IconData iconData;
}

class Expense {
  
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    ExpenseType? typeofExpense,
    String? id,
  })  : id = id ?? const Uuid().v4(),
        expenseType = typeofExpense ?? ExpenseType.leisure;

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType expenseType;
}