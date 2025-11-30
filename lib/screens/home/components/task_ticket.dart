import 'package:flutter/material.dart';
import 'dart:convert';

class TaskCard extends StatelessWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: task.statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                task.status,
                style: TextStyle(
                  fontSize: 14,
                  color: task.statusColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              task.description,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              'Дата: ${task.date}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Task {
  final String title;
  final String status;
  final String description;
  final String date;

  Task({
    required this.title,
    required this.status,
    required this.description,
    required this.date,
  });

  // Преобразование в Map для хранения
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'status': status,
      'description': description,
      'date': date,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'],
      status: map['status'],
      description: map['description'],
      date: map['date'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));

  // Цвет статуса для UI
  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'низкий':
        return Colors.green;
      case 'средний':
        return Colors.orange;
      case 'высокий':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}