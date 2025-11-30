import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/screens/edit_task/edit_task.dart';
import 'package:untitled/screens/home/components/task_ticket.dart';

import '../../../common/text_styles.dart';
import '../../create_task/add_task.dart';

class TasksPage extends StatefulWidget {
  TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = [
    Task(
      title: 'Сделать домашнее задание',
      status: 'Низкий',
      description: 'Пройти Flutter курс до конца недели.',
      date: '30.11.2025',
    ),
    Task(
      title: 'Подготовка отчета',
      status: 'Высокий',
      description: 'Собрать все данные и отправить руководителю.',
      date: '01.12.2025',
    ),
    Task(
      title: 'Встреча с командой',
      status: 'Средний',
      description: 'Обсудить план проекта на следующую неделю.',
      date: '02.12.2025',
    ),
  ];

  List<Task> filteredTasks = [];

  String searchQuery = '';

  void _filterTasks(String query) {
    setState(() {
      searchQuery = query;
      filteredTasks = tasks
          .where((task) =>
          task.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList('tasks');
    if (jsonList != null) {
      tasks = jsonList.map((e) => Task.fromJson(e)).toList();
      filteredTasks = tasks;
      setState(() {});
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList = tasks.map((e) => e.toJson()).toList();
    await prefs.setStringList('tasks', jsonList);
  }

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(width: 20),
            Text('Задачи', style: CustomTextStyles.pageTitleBlack),
            IconButton(icon: Icon(Icons.add), onPressed: () {
              Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddTaskScreen(onSave: (t) => { _loadTasks() } )),
            ); })
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey.shade100,
      body: Container(
        child: Column(
          children: [
            SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: TextField(
              onChanged: _filterTasks,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none
                ),
                hintText: 'Поиск задач...',
                hintStyle: TextStyle(color: Colors.grey),

              ),
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredTasks.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EditTaskScreen(task: filteredTasks[index], index: index, onUpdate: (Task p1) { _loadTasks(); } )),
                        );
                      },
                      child: TaskCard(task: filteredTasks[index])
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
