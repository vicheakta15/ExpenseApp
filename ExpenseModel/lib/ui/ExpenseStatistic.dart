import 'package:flutter/material.dart';
import '../model/Expense.dart';

class ExpenseStatistic extends StatelessWidget {
  const ExpenseStatistic({super.key, required this.allExpenses});
  final List<Expense> allExpenses;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildCard(ExpenseType.food),
            _buildCard(ExpenseType.leisure),
            _buildCard(ExpenseType.work),
            _buildCard(ExpenseType.travel),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(ExpenseType type) {
    final total = allExpenses.where((e) => e.expenseType == type).fold(0.0, (sum, e) => sum + e.amount);
    final name = type.name[0].toUpperCase() + type.name.substring(1);

    return Column(
      children: [
        Text("\$${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Icon(type.iconData, size: 32),
        Text(name, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}