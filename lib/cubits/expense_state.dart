import 'package:equatable/equatable.dart';
import '../models/expense_model.dart';
import '../models/category_model.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();

  @override
  List<Object> get props => [];
}

class ExpenseInitial extends ExpenseState {}

class ExpenseLoading extends ExpenseState {}

class ExpenseLoaded extends ExpenseState {
  final List<Expense> expenses;
  final List<Category> categories;
  final double budget;

  const ExpenseLoaded({
    required this.expenses,
    required this.categories,
    this.budget = 0.0,
  });

  @override
  List<Object> get props => [expenses, categories, budget];
}

class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError(this.message);

  @override
  List<Object> get props => [message];
}
