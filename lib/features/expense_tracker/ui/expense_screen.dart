import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/expense_provider.dart';
import '../model/expense.dart';

class ExpenseScreen extends ConsumerWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseListProvider);
    final todayTotal = ref.watch(expenseListProvider.notifier).getTodayTotal();
    final monthlyTotal = ref.watch(expenseListProvider.notifier).getMonthlyTotal();

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Today's Total: ₹${todayTotal.toStringAsFixed(2)}"),
                Text("This Month: ₹${monthlyTotal.toStringAsFixed(2)}"),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: expenses.isEmpty
                ? const Center(child: Text("No expenses logged yet."))
                : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final e = expenses[index];
                return ListTile(
                  title: Text("${e.category} - ₹${e.amount.toStringAsFixed(2)}"),
                  subtitle: Text(e.note ?? ""),
                  trailing: Text(
                    "${e.date.year}-${e.date.month.toString().padLeft(2, '0')}-${e.date.day.toString().padLeft(2, '0')}",
                    style: const TextStyle(fontSize: 12),
                  ),
                  onLongPress: () => ref.read(expenseListProvider.notifier).deleteExpense(e),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExpenseDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddExpenseDialog(BuildContext context, WidgetRef ref) {
    final amountController = TextEditingController();
    final noteController = TextEditingController();
    String selectedCategory = 'Food';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add Expense"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: amountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "Amount (₹)"),
              ),
              DropdownButton<String>(
                value: selectedCategory,
                isExpanded: true,
                onChanged: (value) {
                  if (value != null) {
                    selectedCategory = value;
                  }
                },
                items: ['Food', 'Transport', 'Shopping', 'Bills', 'Other']
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
              ),
              TextField(
                controller: noteController,
                decoration: const InputDecoration(labelText: "Optional Note"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount != null && amount > 0) {
                final expense = Expense(
                  amount: amount,
                  category: selectedCategory,
                  note: noteController.text.trim().isEmpty ? null : noteController.text.trim(),
                  date: DateTime.now(),
                );
                ref.read(expenseListProvider.notifier).addExpense(expense);
                Navigator.pop(ctx);
              }
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }
}
