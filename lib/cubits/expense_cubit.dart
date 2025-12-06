import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/expense_model.dart';
import '../models/category_model.dart';
import 'expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  ExpenseCubit() : super(ExpenseInitial());

  Box<Expense>? _expenseBox;
  Box<Category>? _categoryBox;
  Box? _settingsBox;

  Future<void> loadExpenses() async {
    emit(ExpenseLoading());
    try {
      _expenseBox = await Hive.openBox<Expense>('expenses');
      _categoryBox = await Hive.openBox<Category>('categories');
      _settingsBox = await Hive.openBox('settings');

      // Initialize default categories if empty
      if (_categoryBox!.isEmpty) {
        for (var category in Category.defaultCategories) {
          await _categoryBox!.put(category.id, category);
        }
      }

      final expenses = _expenseBox!.values.toList();
      // Sort expenses by date descending
      expenses.sort((a, b) => b.date.compareTo(a.date));
      
      final categories = _categoryBox!.values.toList();


      final budget = _settingsBox!.get('budget', defaultValue: 0.0) as double;

      emit(ExpenseLoaded(
        expenses: expenses,
        categories: categories,
        budget: budget,
      ));
    } catch (e) {
      emit(ExpenseError("Failed to load data: $e"));
    }
  }

  Future<void> addExpense(double amount, String categoryId, DateTime date, String note) async {
    if (_expenseBox == null) return;
    
    final newExpense = Expense(
      id: const Uuid().v4(),
      amount: amount,
      categoryId: categoryId,
      date: date,
      note: note,
    );

    await _expenseBox!.put(newExpense.id, newExpense);
    loadExpenses(); // Reload to update state
  }

  Future<void> updateExpense(String id, double amount, String categoryId, DateTime date, String note) async {
    if (_expenseBox == null) return;
    
    final updatedExpense = Expense(
      id: id,
      amount: amount,
      categoryId: categoryId,
      date: date,
      note: note,
    );

    await _expenseBox!.put(id, updatedExpense);
    loadExpenses();
  }

  Future<void> deleteExpense(String id) async {
    if (_expenseBox == null) return;
    await _expenseBox!.delete(id);
    loadExpenses();
  }

  Future<void> addCategory(String name, int colorValue, int iconCodePoint) async {
    if (_categoryBox == null) return;

    final newCategory = Category(
      id: const Uuid().v4(),
      name: name,
      colorValue: colorValue,
      iconCodePoint: iconCodePoint,
      isCustom: true,
    );

    await _categoryBox!.put(newCategory.id, newCategory);
    loadExpenses();
  }
  Future<void> setBudget(double newBudget) async {
    if (_settingsBox == null) return;
    await _settingsBox!.put('budget', newBudget);
    loadExpenses();
  }
}
