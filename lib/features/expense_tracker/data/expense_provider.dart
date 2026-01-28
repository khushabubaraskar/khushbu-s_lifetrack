import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../model/expense.dart';

final expenseBoxProvider = Provider<Box<Expense>>((ref) {
  return Hive.box<Expense>('expenses');
});

final expenseListProvider = StateNotifierProvider<ExpenseListNotifier, List<Expense>>((ref) {
  final box = ref.watch(expenseBoxProvider);
  return ExpenseListNotifier(box);
});

class ExpenseListNotifier extends StateNotifier<List<Expense>> {
  final Box<Expense> box;

  ExpenseListNotifier(this.box) : super(box.values.toList());

  void addExpense(Expense expense) {
    box.add(expense);
    state = box.values.toList();
  }

  void deleteExpense(Expense expense) {
    expense.delete();
    state = box.values.toList();
  }

  double getTodayTotal() {
    final today = DateTime.now();
    return state
        .where((e) =>
    e.date.year == today.year &&
        e.date.month == today.month &&
        e.date.day == today.day)
        .fold(0, (sum, e) => sum + e.amount);
  }

  double getMonthlyTotal() {
    final now = DateTime.now();
    return state
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .fold(0, (sum, e) => sum + e.amount);
  }
}
