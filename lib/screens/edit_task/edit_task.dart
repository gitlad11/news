import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/common/text_styles.dart';
import '../home/components/task_ticket.dart';

class EditTaskScreen extends StatefulWidget {
  final Task task;
  final int index; // индекс задачи в SharedPreferences
  final Function(Task) onUpdate; // коллбек ds

  const EditTaskScreen({
    super.key,
    required this.task,
    required this.index,
    required this.onUpdate,
  });

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late String _status;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController =
        TextEditingController(text: widget.task.description);
    _status = widget.task.status;
    final parts = widget.task.date.split('.');
    _selectedDate = DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _saveTask() async {
    if (_formKey.currentState!.validate()) {
      final updatedTask = Task(
        title: _titleController.text.trim(),
        status: _status,
        description: _descriptionController.text.trim(),
        date:
        '${_selectedDate.day.toString().padLeft(2, '0')}.${_selectedDate.month.toString().padLeft(2, '0')}.${_selectedDate.year}',
      );
      final prefs = await SharedPreferences.getInstance();
      final taskList = prefs.getStringList('tasks') ?? [];
      taskList[widget.index] = updatedTask.toJson();
      await prefs.setStringList('tasks', taskList);
      widget.onUpdate(updatedTask);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text('Задача', style: CustomTextStyles.pageTitleBlack),
            SizedBox()
          ],
        ),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 12),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    DropdownButtonFormField<String>(
                      value: _status,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        isDense: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none
                        ),
                        labelText: 'Статус',
                        labelStyle: TextStyle(color: Colors.grey),

                      ),
                      items: const [
                        DropdownMenuItem(value: 'Низкий', child: Text('Низкий')),
                        DropdownMenuItem(value: 'Средний', child: Text('Средний')),
                        DropdownMenuItem(value: 'Высокий', child: Text('Высокий')),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _status = value);
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Divider(),
                    ),
                    SizedBox(height: 8),
                    TextFormField(

                      controller: _titleController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        isDense: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none
                        ),
                        labelText: 'Название',
                        labelStyle: TextStyle(color: Colors.grey),
                      ),
                      validator: (value) =>
                      value == null || value.isEmpty ? 'Введите название' : null,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Divider(),
                    ),
                    SizedBox(height:8),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        isDense: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none
                        ),
                        labelText: 'Содержание',
                        labelStyle: TextStyle(color: Colors.grey),

                      ),
                      validator: (value) =>
                      value == null || value.length < 100 ? 'Значение должно иметь больше 100 символов!' : null,
                    ),
                    SizedBox(height: 8),
                    InkWell(
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          labelText: 'Дата',
                          filled: true,
                          isDense: true,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none
                          ),
                        ),
                        child: Text(
                          '${_selectedDate.day.toString().padLeft(2, '0')}.${_selectedDate.month.toString().padLeft(2, '0')}.${_selectedDate.year}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _saveTask,
                  child: const Text('Сохранить',
                    style: TextStyle(fontSize: 18, color: Colors.white),),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
