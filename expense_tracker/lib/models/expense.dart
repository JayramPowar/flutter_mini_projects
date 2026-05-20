import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

final formatter = DateFormat.yMd();

final uuid = const Uuid();

enum Category {
  food,
  leisure,
  work,
  education,
  health,
  travel,
  other,
  entertainment,
}

const categoryIcons = {
  Category.food: Icons.lunch_dining,
  Category.leisure: Icons.single_bed_sharp,
  Category.work: Icons.work,
  Category.education: Icons.school,
  Category.health: Icons.health_and_safety,
  Category.travel: Icons.flight_takeoff,
  Category.other: Icons.miscellaneous_services,
  Category.entertainment: Icons.theater_comedy,
};

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  String get formattedDate {
    return formatter.format(date);
  }
}

class ExpenseBucket {
  const ExpenseBucket({required this.category, required this.expenses});

  ExpenseBucket.forCategory(
    List<Expense> allExpenses,
    this.category,) : expenses = allExpenses.where((expense) =>expense.category == category).toList();

  

  final Category category;
  final List<Expense> expenses;

  double get totalExpenses {
    double sum = 0;

    for (final expense in expenses) {
      sum += expense.amount;
    }

    return sum;
  }
}
