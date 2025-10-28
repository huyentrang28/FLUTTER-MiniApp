import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense.dart';

class ExpenseService {
  static const String _expenseBoxName = 'expenses';
  static Box<Expense>? _expenseBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ExpenseAdapter());
    _expenseBox = await Hive.openBox<Expense>(_expenseBoxName);
  }

  static Box<Expense> get expenseBox {
    if (_expenseBox == null) {
      throw Exception('ExpenseService not initialized. Call init() first.');
    }
    return _expenseBox!;
  }

  // Add expense
  static Future<void> addExpense(Expense expense) async {
    await expenseBox.put(expense.id, expense);
  }

  // Get all expenses
  static List<Expense> getAllExpenses() {
    return expenseBox.values.toList();
  }

  // Get expenses by date range
  static List<Expense> getExpensesByDateRange(DateTime startDate, DateTime endDate) {
    return expenseBox.values
        .where((expense) =>
            expense.date.isAfter(startDate.subtract(const Duration(days: 1))) &&
            expense.date.isBefore(endDate.add(const Duration(days: 1))))
        .toList();
  }

  // Get expenses by category
  static List<Expense> getExpensesByCategory(String category) {
    return expenseBox.values
        .where((expense) => expense.category == category)
        .toList();
  }

  // Get expenses for current month
  static List<Expense> getCurrentMonthExpenses() {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);
    return getExpensesByDateRange(startOfMonth, endOfMonth);
  }

  // Get expenses for current week
  static List<Expense> getCurrentWeekExpenses() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    return getExpensesByDateRange(startOfWeek, endOfWeek);
  }

  // Get expenses for today
  static List<Expense> getTodayExpenses() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    return getExpensesByDateRange(startOfDay, endOfDay);
  }

  // Update expense
  static Future<void> updateExpense(Expense expense) async {
    await expenseBox.put(expense.id, expense);
  }

  // Delete expense
  static Future<void> deleteExpense(String expenseId) async {
    await expenseBox.delete(expenseId);
  }

  // Get total amount for expenses
  static double getTotalAmount(List<Expense> expenses) {
    return expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Get expenses grouped by category
  static Map<String, List<Expense>> getExpensesByCategoryGroup(List<Expense> expenses) {
    final Map<String, List<Expense>> grouped = {};
    for (final expense in expenses) {
      if (grouped.containsKey(expense.category)) {
        grouped[expense.category]!.add(expense);
      } else {
        grouped[expense.category] = [expense];
      }
    }
    return grouped;
  }

  // Get category totals
  static Map<String, double> getCategoryTotals(List<Expense> expenses) {
    final Map<String, double> totals = {};
    for (final expense in expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  // Get expenses by date (for charts)
  static Map<DateTime, double> getExpensesByDate(List<Expense> expenses) {
    final Map<DateTime, double> dailyTotals = {};
    for (final expense in expenses) {
      final date = DateTime(expense.date.year, expense.date.month, expense.date.day);
      dailyTotals[date] = (dailyTotals[date] ?? 0) + expense.amount;
    }
    return dailyTotals;
  }

  // Close the box
  static Future<void> close() async {
    await expenseBox.close();
  }
}
