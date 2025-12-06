import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/expense_cubit.dart';
import '../cubits/expense_state.dart';
import '../models/category_model.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
      ),
      body: BlocBuilder<ExpenseCubit, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoaded) {
            if (state.expenses.isEmpty) {
              return const Center(child: Text("No data to show"));
            }
            return _buildChart(state.expenses, state.categories);
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildChart(List expenses, List<Category> categories) {
    // Calculate total per category
    Map<String, double> categoryTotals = {};
    double totalSpending = 0;

    for (var expense in expenses) {
      categoryTotals[expense.categoryId] = (categoryTotals[expense.categoryId] ?? 0) + expense.amount;
      totalSpending += expense.amount;
    }

    List<PieChartSectionData> sections = [];
    categoryTotals.forEach((catId, amount) {
      final category = categories.firstWhere((c) => c.id == catId, orElse: () => Category.defaultCategories.last);
      final percentage = (amount / totalSpending) * 100;
      
      sections.add(
        PieChartSectionData(
          color: category.color,
          value: amount,
          title: '${percentage.toStringAsFixed(0)}%',
          radius: 60,
          titleStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    });

    return Column(
      children: [
        const SizedBox(height: 24),
        SizedBox(
          height: 250,
          child: PieChart(
            PieChartData(
              sections: sections,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: categoryTotals.length,
            itemBuilder: (context, index) {
              final catId = categoryTotals.keys.elementAt(index);
              final amount = categoryTotals[catId]!;
              final category = categories.firstWhere((c) => c.id == catId, orElse: () => Category.defaultCategories.last);
              
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: category.color.withOpacity(0.1),
                  child: Icon(category.icon, color: category.color),
                ),
                title: Text(category.name),
                trailing: Text(
                  '\$${amount.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
