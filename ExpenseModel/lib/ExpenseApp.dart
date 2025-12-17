import 'package:flutter/material.dart';
import './data/Expense_data.dart';
import './ui/ExpenseSheet.dart';
import './model/Expense.dart';
import './ui/ExpenseStatistic.dart';
import './ui/ExpenseList.dart';

class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key});

  @override
  State<ExpenseApp> createState() => _ExpenseAppState();
}

class _ExpenseAppState extends State<ExpenseApp> {
  final List<Expense> expenses = List.from(initialExpenses);

  void _addExpense() async {
    final Expense? newExpense = await showModalBottomSheet<Expense>(
      isScrollControlled: true,
      context: context,
      builder: (_) => const ExpenseSheet(),
    );

    if (newExpense != null) {
      setState(() => expenses.add(newExpense));
    }
  }

  void _deleteExpense(int index, DismissDirection direction) {
    final removed = expenses[index];
    setState(() => expenses.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removed.title} has been removed.'),
        backgroundColor: Colors.white,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => expenses.insert(index, removed)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: const Text('Ronan the Best'),
        actions: [IconButton(onPressed: _addExpense, icon: const Icon(Icons.add))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ExpenseStatistic(allExpenses: expenses),
            Expanded(
              child: ExpenseList(expenses: expenses, removeExpense: _deleteExpense),
            ),
          ],
        ),
      ),
    );
  }
}